-- NOTICE: Partial historical schema snapshot only. This is NOT a complete
-- fresh-project bootstrap. The live Supabase database was provisioned through
-- migration history; do not run this file by itself on a new project.
-- TripAdvisor Rewards: independent community rewards project.
-- Applied to the connected Supabase project on 2026-12-26.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  email text not null,
  full_name text,
  role text not null default 'member' check (role in ('member','admin')),
  referral_code text unique,
  referred_by uuid references public.profiles(id) on delete set null,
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
create index if not exists points_ledger_user_created_idx on public.points_ledger(user_id, created_at desc);

create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = ''
as $$
declare assigned_role text;
begin
  assigned_role := case when lower(new.email) = 'qt96691@gmail.com' then 'admin' else 'member' end;
  insert into public.profiles(id,email,full_name,role)
  values(new.id,lower(new.email),coalesce(new.raw_user_meta_data ->> 'full_name',split_part(new.email,'@',1)),assigned_role)
  on conflict(id) do update set email=excluded.email,full_name=excluded.full_name,role=excluded.role;
  update auth.users
  set raw_app_meta_data = coalesce(raw_app_meta_data,'{}'::jsonb) || jsonb_build_object('role',assigned_role)
  where id = new.id;
  return new;
end;
$$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
for each row execute procedure public.handle_new_user();
revoke all on function public.handle_new_user() from public, anon, authenticated;

create or replace function public.is_admin()
returns boolean language sql stable security invoker set search_path = ''
as $$ select coalesce(((select auth.jwt()) -> 'app_metadata' ->> 'role') = 'admin', false); $$;

alter table public.profiles enable row level security;
alter table public.points_ledger enable row level security;
drop policy if exists "Members and admins read profiles" on public.profiles;
create policy "Members and admins read profiles" on public.profiles
for select to authenticated using (id = (select auth.uid()) or (select public.is_admin()));
drop policy if exists "Members and admins read points" on public.points_ledger;
create policy "Members and admins read points" on public.points_ledger
for select to authenticated using (user_id = (select auth.uid()) or (select public.is_admin()));

revoke all on public.profiles from anon, authenticated;
revoke all on public.points_ledger from anon, authenticated;
grant usage on schema public to authenticated;
grant select on public.profiles, public.points_ledger to authenticated;

create or replace function public.admin_adjust_points(p_user_id uuid,p_delta integer,p_reason text)
returns uuid language plpgsql security invoker set search_path = ''
as $$
declare current_balance bigint; entry_id uuid;
begin
  if not public.is_admin() then raise exception 'Administrator access required' using errcode='42501'; end if;
  if p_delta is null or p_delta = 0 or abs(p_delta) > 100000 then raise exception 'Invalid points change'; end if;
  if p_reason is null or char_length(trim(p_reason)) < 3 or char_length(trim(p_reason)) > 240 then raise exception 'Invalid reason'; end if;
  if not exists(select 1 from public.profiles where id=p_user_id) then raise exception 'Member account not found'; end if;
  perform pg_advisory_xact_lock(hashtextextended(p_user_id::text,0));
  select coalesce(sum(delta),0) into current_balance from public.points_ledger where user_id=p_user_id;
  if current_balance + p_delta < 0 then raise exception 'This adjustment would make the member balance negative'; end if;
  insert into public.points_ledger(user_id,delta,reason,created_by)
  values(p_user_id,p_delta,trim(p_reason),auth.uid()) returning id into entry_id;
  return entry_id;
end;
$$;
revoke all on function public.is_admin() from public, anon;
grant execute on function public.is_admin() to authenticated;
revoke all on function public.admin_adjust_points(uuid,integer,text) from public, anon;
grant execute on function public.admin_adjust_points(uuid,integer,text) to authenticated;

-- Admin-controlled referral approvals. No referral points are automatic.
create table if not exists public.referral_reviews (
 id uuid primary key default gen_random_uuid(),
 referrer_id uuid not null references public.profiles(id) on delete cascade,
 referred_user_id uuid not null unique references public.profiles(id) on delete cascade,
 status text not null default 'pending' check(status in ('pending','approved','rejected')),
 points_awarded integer not null default 0 check(points_awarded>=0),
 reviewed_by uuid references public.profiles(id), reviewed_at timestamptz, created_at timestamptz not null default now()
);
alter table public.referral_reviews enable row level security;
create policy "Admins manage referral reviews" on public.referral_reviews for all to authenticated using ((select public.is_admin())) with check ((select public.is_admin()));
create policy "Members view own referral reviews" on public.referral_reviews for select to authenticated using (referrer_id=(select auth.uid()));
