-- Persist review moderation outcomes and point awards for admin reporting.
alter table public.place_reviews
  add column if not exists points_awarded integer not null default 0,
  add column if not exists reviewed_by uuid references public.profiles(id),
  add column if not exists reviewed_at timestamptz;

create index if not exists place_reviews_status_created_idx
  on public.place_reviews(status, created_at desc);

create or replace function public.admin_review_place_review(
  p_review_id uuid,
  p_decision text,
  p_points integer default 0
)
returns void
language plpgsql
security definer
set search_path = ''
as $function$
declare
  r public.place_reviews;
begin
  if not public.is_admin() then
    raise exception 'Administrator access required' using errcode = '42501';
  end if;
  if p_decision is null or p_decision not in ('approved', 'rejected') then
    raise exception 'Decision must be approved or rejected.';
  end if;
  if p_decision = 'approved' and (p_points is null or p_points < 1 or p_points > 100000) then
    raise exception 'Approved reviews require between 1 and 100000 points.';
  end if;
  if p_decision = 'rejected' then p_points := 0; end if;

  select * into r
  from public.place_reviews
  where id = p_review_id and status = 'pending'
  for update;
  if not found then
    raise exception 'Pending review not found or already moderated.';
  end if;

  update public.place_reviews
  set status = p_decision,
      points_awarded = p_points,
      reviewed_by = auth.uid(),
      reviewed_at = now(),
      updated_at = now()
  where id = p_review_id;

  if p_decision = 'approved' then
    insert into public.points_ledger(user_id, delta, reason, created_by)
    values (r.user_id, p_points, 'Approved place review: ' || r.place_name, auth.uid());
  end if;
end;
$function$;

revoke all on function public.admin_review_place_review(uuid, text, integer) from public, anon;
grant execute on function public.admin_review_place_review(uuid, text, integer) to authenticated;
