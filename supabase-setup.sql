-- 在 Supabase 後台 → SQL Editor 貼上並執行
create table public.diary_vault (
  user_id uuid primary key references auth.users(id) on delete cascade,
  meta jsonb not null,
  data jsonb not null,
  rev integer not null default 1,
  updated_at timestamptz not null default now()
);

alter table public.diary_vault enable row level security;

-- 每位使用者只能讀寫自己的那一列
create policy "own vault" on public.diary_vault
  for all to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
