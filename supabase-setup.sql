-- Apnée à sec : tables et sécurité. À coller dans Supabase → SQL Editor → Run.
-- Chaque utilisateur ne peut lire et modifier que ses propres données.

create table if not exists public.sessions (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  id text not null,
  data jsonb not null default '{}'::jsonb,
  deleted boolean not null default false,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);
create index if not exists sessions_user_updated on public.sessions (user_id, updated_at);

create table if not exists public.settings (
  user_id uuid primary key default auth.uid() references auth.users on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

-- Date de mise à jour donnée par le serveur (sert à la synchronisation)
create or replace function public.touch_updated_at() returns trigger
language plpgsql set search_path = '' as $$
begin new.updated_at = now(); return new; end $$;

drop trigger if exists sessions_touch on public.sessions;
create trigger sessions_touch before insert or update on public.sessions
  for each row execute function public.touch_updated_at();
drop trigger if exists settings_touch on public.settings;
create trigger settings_touch before insert or update on public.settings
  for each row execute function public.touch_updated_at();

alter table public.sessions enable row level security;
alter table public.settings enable row level security;

drop policy if exists "mes seances" on public.sessions;
create policy "mes seances" on public.sessions for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);

drop policy if exists "mes reglages" on public.settings;
create policy "mes reglages" on public.settings for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);

-- Accès de l'API aux tables pour les utilisateurs connectés (les règles ci-dessus limitent à leurs propres lignes)
grant select, insert, update, delete on public.sessions to authenticated;
grant select, insert, update, delete on public.settings to authenticated;
