-- 독서 모임 책장 (공용 실시간 저장소 설정 SQL)
-- Supabase 대시보드 > SQL Editor > New query 에 그대로 붙여넣고 Run 누르면 끝!

create table if not exists public.bookclub_kv (
  key text primary key,
  value text not null,
  updated_at timestamptz not null default now()
);

-- RLS 켜고, 이 모임 웹앱에서 읽고 쓸 수 있게 허용 (개인 비밀 정보 저장 금지)
alter table public.bookclub_kv enable row level security;

drop policy if exists "bookclub_read" on public.bookclub_kv;
create policy "bookclub_read" on public.bookclub_kv
  for select using (true);

drop policy if exists "bookclub_write" on public.bookclub_kv;
create policy "bookclub_write" on public.bookclub_kv
  for insert with check (true);

drop policy if exists "bookclub_update" on public.bookclub_kv;
create policy "bookclub_update" on public.bookclub_kv
  for update using (true) with check (true);

drop policy if exists "bookclub_delete" on public.bookclub_kv;
create policy "bookclub_delete" on public.bookclub_kv
  for delete using (true);

-- 실시간 반영 켜기 (오류 나도 대시보드 Database > Replication 에서 체크 가능)
alter publication supabase_realtime add table public.bookclub_kv;
