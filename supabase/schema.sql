-- App Treinos: tabelas para login e sincronização.
-- Cole tudo no Supabase: SQL Editor > New query > Run.

create table if not exists public.logs (
  user_id    uuid    not null default auth.uid() references auth.users(id) on delete cascade,
  id         bigint  not null,
  data       jsonb,
  deleted    boolean not null default false,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);

create table if not exists public.routines (
  user_id    uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data       jsonb not null,
  updated_at timestamptz not null default now()
);

-- Cada pessoa só vê e altera os próprios dados.
alter table public.logs     enable row level security;
alter table public.routines enable row level security;

drop policy if exists "logs do proprio usuario" on public.logs;
create policy "logs do proprio usuario" on public.logs
  for all to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));

drop policy if exists "rotinas do proprio usuario" on public.routines;
create policy "rotinas do proprio usuario" on public.routines
  for all to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));

grant select, insert, update, delete on public.logs, public.routines to authenticated;
revoke all on public.logs, public.routines from anon;

-- Ajustes (nomes dos treinos e treino em destaque), um registro por conta.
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
