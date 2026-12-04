-- Run this once in the Supabase SQL Editor for the JARVIS project.
-- Each signed-in account can access only the row whose user_id matches auth.uid().

create table if not exists public.jarvis_user_data (
  user_id uuid primary key references auth.users (id) on delete cascade,
  payload jsonb not null default '{"transactions": [], "recurring": [], "accounts": [], "cards": []}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.jarvis_user_data enable row level security;

revoke all on table public.jarvis_user_data from anon, authenticated;
grant select, insert, update, delete on table public.jarvis_user_data to authenticated;

drop policy if exists "Users read their own JARVIS data" on public.jarvis_user_data;
create policy "Users read their own JARVIS data"
  on public.jarvis_user_data for select
  to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "Users create their own JARVIS data" on public.jarvis_user_data;
create policy "Users create their own JARVIS data"
  on public.jarvis_user_data for insert
  to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users update their own JARVIS data" on public.jarvis_user_data;
create policy "Users update their own JARVIS data"
  on public.jarvis_user_data for update
  to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users delete their own JARVIS data" on public.jarvis_user_data;
create policy "Users delete their own JARVIS data"
  on public.jarvis_user_data for delete
  to authenticated
  using ((select auth.uid()) = user_id);
