-- WedPlan shared workspace schema foundation.
-- Cloud sync/authentication is not yet wired into this Phase 1 frontend.
create extension if not exists pgcrypto;
create table if not exists public.wedding_members(workspace_id uuid not null,user_id uuid not null references auth.users(id) on delete cascade,role text not null default 'partner',primary key(workspace_id,user_id));
create table if not exists public.wedding_settings(workspace_id uuid primary key,data jsonb not null default '{}'::jsonb,updated_at timestamptz not null default now());
create table if not exists public.savings_transactions(id uuid primary key,workspace_id uuid not null,data jsonb not null,updated_at timestamptz not null default now());
alter table public.wedding_members enable row level security;
alter table public.wedding_settings enable row level security;
alter table public.savings_transactions enable row level security;
create policy "members can read members" on public.wedding_members for select to authenticated using(exists(select 1 from public.wedding_members m where m.workspace_id=wedding_members.workspace_id and m.user_id=auth.uid()));
create policy "members manage settings" on public.wedding_settings for all to authenticated using(exists(select 1 from public.wedding_members m where m.workspace_id=wedding_settings.workspace_id and m.user_id=auth.uid())) with check(exists(select 1 from public.wedding_members m where m.workspace_id=wedding_settings.workspace_id and m.user_id=auth.uid()));
create policy "members manage transactions" on public.savings_transactions for all to authenticated using(exists(select 1 from public.wedding_members m where m.workspace_id=savings_transactions.workspace_id and m.user_id=auth.uid())) with check(exists(select 1 from public.wedding_members m where m.workspace_id=savings_transactions.workspace_id and m.user_id=auth.uid()));
