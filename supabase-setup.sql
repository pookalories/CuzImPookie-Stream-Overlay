-- CuzImPookie Stream Overlay: Live settings table
-- Run this in the SQL Editor of a NEW, separate Supabase project.

create table if not exists public.overlay_settings (
  room text primary key,
  settings jsonb not null default '{}'::jsonb,
  owner_user_id uuid not null references auth.users(id) on delete cascade,
  updated_at timestamptz not null default now()
);

alter table public.overlay_settings enable row level security;

drop policy if exists "Overlay settings are readable by viewers" on public.overlay_settings;
create policy "Overlay settings are readable by viewers"
  on public.overlay_settings for select
  to anon, authenticated
  using (true);

drop policy if exists "Owner can create overlay settings" on public.overlay_settings;
create policy "Owner can create overlay settings"
  on public.overlay_settings for insert
  to authenticated
  with check (auth.uid() = owner_user_id);

drop policy if exists "Owner can update overlay settings" on public.overlay_settings;
create policy "Owner can update overlay settings"
  on public.overlay_settings for update
  to authenticated
  using (auth.uid() = owner_user_id)
  with check (auth.uid() = owner_user_id);

drop policy if exists "Owner can delete overlay settings" on public.overlay_settings;
create policy "Owner can delete overlay settings"
  on public.overlay_settings for delete
  to authenticated
  using (auth.uid() = owner_user_id);

do $$
begin
  if not exists (
    select 1 from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'overlay_settings'
  ) then
    alter publication supabase_realtime add table public.overlay_settings;
  end if;
end $$;
