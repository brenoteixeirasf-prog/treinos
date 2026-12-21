-- Rode só isto se as tabelas logs e routines já existem.
create table if not exists public.settings (
  user_id    uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data       jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.settings enable row level security;
drop policy if exists "ajustes do proprio usuario" on public.settings;
create policy "ajustes do proprio usuario" on public.settings
  for all to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
grant select, insert, update, delete on public.settings to authenticated;
revoke all on public.settings from anon;
