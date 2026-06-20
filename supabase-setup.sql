-- ╔══════════════════════════════════════════════════════════════╗
-- ║  방명록(guestbook) 테이블 세팅                                   ║
-- ║  Supabase 대시보드 → SQL Editor 에 붙여넣고 RUN 하세요.          ║
-- ╚══════════════════════════════════════════════════════════════╝

create table if not exists public.guestbook (
  id         bigint generated always as identity primary key,
  name       text not null default '익명' check (char_length(name) <= 20),
  message    text not null               check (char_length(message) between 1 and 200),
  created_at timestamptz not null default now()
);

-- RLS(행 수준 보안) 켜기
alter table public.guestbook enable row level security;

-- 누구나 읽기 가능
drop policy if exists "guestbook read for all" on public.guestbook;
create policy "guestbook read for all"
  on public.guestbook for select
  using (true);

-- 누구나 글 남기기 가능 (익명 anon 키로 insert 허용)
drop policy if exists "guestbook insert for all" on public.guestbook;
create policy "guestbook insert for all"
  on public.guestbook for insert
  with check (char_length(message) between 1 and 200);
