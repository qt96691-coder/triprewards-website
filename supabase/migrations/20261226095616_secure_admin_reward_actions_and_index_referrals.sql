-- Fix admin reward RPCs: they must write to protected ledger tables.
-- Both functions verify the signed-in JWT's admin role before any write.
-- The function owner executes the writes; anon/public callers are denied.

create or replace function public.admin_adjust_points(
  p_user_id uuid,
  p_delta integer,
  p_reason text
)
returns uuid
language plpgsql
security definer
set search_path = ''
as $function$
declare
  current_balance bigint;
  entry_id uuid;
begin
  if not public.is_admin() then
    raise exception 'Administrator access required' using errcode = '42501';
  end if;
  if p_delta is null or p_delta = 0 or p_delta < -100000 or p_delta > 100000 then
    raise exception 'Points change must be between -100000 and 100000 and not zero';
  end if;
  if p_reason is null or char_length(trim(p_reason)) < 3 or char_length(trim(p_reason)) > 240 then
    raise exception 'Please provide a reason between 3 and 240 characters';
  end if;
  if not exists (select 1 from public.profiles where id = p_user_id) then
    raise exception 'Member account not found';
  end if;
  perform pg_catalog.pg_advisory_xact_lock(pg_catalog.hashtextextended(p_user_id::text, 0));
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
$function$;

create or replace function public.admin_review_referral(
  p_referral_id uuid,
  p_decision text,
  p_points integer,
  p_reason text
)
returns uuid
language plpgsql
security definer
set search_path = ''
as $function$
declare
  r public.referral_reviews;
  entry_id uuid;
begin
  if not public.is_admin() then
    raise exception 'Administrator access required' using errcode = '42501';
  end if;
  if p_decision is null or p_decision not in ('approve', 'reject') then
    raise exception 'Invalid decision';
  end if;
  if p_decision = 'approve' and (p_points is null or p_points < 1 or p_points > 100000) then
    raise exception 'Invalid points amount';
  end if;
  select * into r
  from public.referral_reviews
  where id = p_referral_id
  for update;
  if not found then
    raise exception 'Referral not found';
  end if;
  if r.status <> 'pending' then
    raise exception 'This referral has already been reviewed';
  end if;
  update public.referral_reviews
  set status = case when p_decision = 'approve' then 'approved' else 'rejected' end,
      points_awarded = case when p_decision = 'approve' then p_points else 0 end,
      reviewed_by = auth.uid(),
      reviewed_at = now()
  where id = p_referral_id;
  if p_decision = 'approve' then
    insert into public.points_ledger(user_id, delta, reason, created_by)
    values (
      r.referrer_id,
      p_points,
      left(coalesce(nullif(trim(p_reason), ''), 'Approved referral reward'), 240),
      auth.uid()
    )
    returning id into entry_id;
  end if;
  return coalesce(entry_id, p_referral_id);
end;
$function$;

revoke all on function public.admin_adjust_points(uuid, integer, text) from public, anon;
grant execute on function public.admin_adjust_points(uuid, integer, text) to authenticated;
revoke all on function public.admin_review_referral(uuid, text, integer, text) from public, anon;
grant execute on function public.admin_review_referral(uuid, text, integer, text) to authenticated;

create index if not exists referral_reviews_referrer_id_idx
  on public.referral_reviews(referrer_id);
create index if not exists referral_reviews_reviewed_by_idx
  on public.referral_reviews(reviewed_by);
