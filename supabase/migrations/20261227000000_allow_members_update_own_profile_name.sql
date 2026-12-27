grant update (full_name) on table public.profiles to authenticated;

drop policy if exists "Members update own profile" on public.profiles;
create policy "Members update own profile"
on public.profiles
for update
to authenticated
using (id = (select auth.uid()))
with check (id = (select auth.uid()));
