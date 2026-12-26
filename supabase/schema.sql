-- TripAdvisor Rewards: independent community rewards project.
-- Run this file once in the Supabase SQL Editor for your project.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text not null,
  full_name text,
  role text not null default 'member' check (role in ('member','admin')),
  created_at timestamptz not null default now()
);

create table if not exists public.points_ledger (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  delta integer not null check (delta <> 0),
  reason text not null check (char_length(trim(reason)) between 3 and 240),
  created_by uuid references public.profiles(id),
  created_at timestamptz not null default now()
);

create index if not exists points_ledger_user_created_idx
  on public.points_ledger(user_id, created_at desc);

create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id, email, full_name, role)
  values (
    new.id,
    lower(new.email),
    coalesce(new.raw_user_meta_data ->> 'full_name', split_part(new.email, '@', 1)),
    case when lower(new.email) = 'qt96691@gmail.com' then 'admin' else 'member' end
  )
  on conflict (id) do update
    set email = excluded.email,
        full_name = excluded.full_name;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.profiles p
    where p.id = (select auth.uid()) and p.role = 'admin'
  );
$$;

alter table public.profiles enable row level security;
alter table public.points_ledger enable row level security;

drop policy if exists "Members can read their own profile" on public.profiles;
create policy "Members can read their own profile"
  on public.profiles for select to authenticated
  using (id = (select auth.uid()) or public.is_admin());

drop policy if exists "Admins can update profiles" on public.profiles;
create policy "Admins can update profiles"
  on public.profiles for update to authenticated
  using (public.is_admin()) with check (public.is_admin());

drop policy if exists "Members can read their own ledger" on public.points_ledger;
create policy "Members can read their own ledger"
  on public.points_ledger for select to authenticated
  using (user_id = (select auth.uid()) or public.is_admin());

-- No direct client inserts/updates/deletes are permitted on the points ledger.
revoke insert, update, delete on public.points_ledger from anon, authenticated;
revoke insert, delete on public.profiles from anon, authenticated;

create or replace function public.admin_adjust_points(
  p_user_id uuid,
  p_delta integer,
  p_reason text
)
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  current_balance bigint;
  entry_id uuid;
begin
  if not public.is_admin() then
    raise exception 'Administrator access required' using errcode = '42501';
  end if;
  if p_delta is null or p_delta = 0 or abs(p_delta) > 100000 then
    raise exception 'Points change must be between -100000 and 100000 and not zero';
  end if;
  if p_reason is null or char_length(trim(p_reason)) < 3 or char_length(trim(p_reason)) > 240 then
    raise exception 'Please provide a reason between 3 and 240 characters';
  end if;
  if not exists (select 1 from public.profiles where id = p_user_id) then
    raise exception 'Member account not found';
  end if;

  select coalesce(sum(delta), 0) into current_balance
  from public.points_ledger where user_id = p_user_id;
  if current_balance + p_delta < 0 then
    raise exception 'This adjustment would make the member balance negative';
  end if;

  insert into public.points_ledger(user_id, delta, reason, created_by)
  values (p_user_id, p_delta, trim(p_reason), auth.uid())
  returning id into entry_id;
  return entry_id;
end;
$$;

revoke all on function public.admin_adjust_points(uuid, integer, text) from public;
grant execute on function public.admin_adjust_points(uuid, integer, text) to authenticated;
grant execute on function public.is_admin() to authenticated;

-- Safe aggregate view: members see only their own totals through RLS-backed queries.
