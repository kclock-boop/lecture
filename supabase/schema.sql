-- 새 실습 프로젝트의 SQL Editor에서 한 번 실행하세요.
begin;

create table public.quality_records (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  work_date date not null,
  line text not null check (char_length(btrim(line)) between 1 and 60),
  item text not null check (char_length(btrim(item)) between 1 and 100),
  produced integer not null check (produced between 0 and 999999999),
  defects integer not null check (defects between 0 and produced),
  defect_type text not null check (defect_type in ('치수불량', '외관불량', '조립불량', '기타')),
  notes text not null default '' check (char_length(notes) <= 500),
  created_at timestamptz not null default now()
);

create index quality_records_user_id_idx on public.quality_records(user_id);
alter table public.quality_records enable row level security;

grant usage on schema public to authenticated;
revoke all on public.quality_records from public, anon;
grant select, insert, update, delete on public.quality_records to authenticated;

create policy "Read own records" on public.quality_records
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "Insert own records" on public.quality_records
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "Update own records" on public.quality_records
  for update to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);
create policy "Delete own records" on public.quality_records
  for delete to authenticated using ((select auth.uid()) = user_id);

commit;
