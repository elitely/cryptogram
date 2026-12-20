-- Cryptogram Puzzle Generator V16
-- Run once in Supabase Dashboard > SQL Editor.
-- Private, authenticated, per-account workspace. NOT a public quote table.
begin;

create table if not exists public.cryptogram_workspaces (
  owner_id uuid primary key references auth.users(id) on delete cascade,
  revision bigint not null default 1 check (revision >= 1),
  data jsonb not null check (jsonb_typeof(data) = 'object')
);

alter table public.cryptogram_workspaces enable row level security;

-- Explicit least-privilege Data API access (works with projects that don't grant by default).
revoke all on table public.cryptogram_workspaces from public, anon, authenticated;
grant usage on schema public to authenticated;
grant select, insert, update on table public.cryptogram_workspaces to authenticated;

drop policy if exists "Cryptogram read own workspace" on public.cryptogram_workspaces;
create policy "Cryptogram read own workspace" on public.cryptogram_workspaces
  for select to authenticated using ((select auth.uid()) = owner_id);

drop policy if exists "Cryptogram insert own workspace" on public.cryptogram_workspaces;
create policy "Cryptogram insert own workspace" on public.cryptogram_workspaces
  for insert to authenticated with check ((select auth.uid()) = owner_id);

drop policy if exists "Cryptogram update own workspace" on public.cryptogram_workspaces;
create policy "Cryptogram update own workspace" on public.cryptogram_workspaces
  for update to authenticated
  using ((select auth.uid()) = owner_id)
  with check ((select auth.uid()) = owner_id);

commit;
