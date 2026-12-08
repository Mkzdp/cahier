-- Cahier : table des notes en ligne.
-- À coller une seule fois dans Supabase : menu « SQL Editor », puis bouton « Run ».
-- Chaque ligne est un dossier, une page ou les réglages d'un élève.

create table if not exists public.cahier_items (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  id text not null,
  data jsonb,
  updated_at timestamptz not null default clock_timestamp(),
  primary key (user_id, id)
);

create index if not exists cahier_items_user_updated on public.cahier_items (user_id, updated_at);

-- L'heure de modification est toujours celle du serveur.
create or replace function public.cahier_touch()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at := clock_timestamp();
  return new;
end;
$$;

drop trigger if exists cahier_touch on public.cahier_items;
create trigger cahier_touch
  before insert or update on public.cahier_items
  for each row execute function public.cahier_touch();

-- Sécurité : chaque élève ne voit et ne modifie que ses propres notes.
alter table public.cahier_items enable row level security;

drop policy if exists "Lire mes notes" on public.cahier_items;
create policy "Lire mes notes" on public.cahier_items
  for select to authenticated using ((select auth.uid()) = user_id);

drop policy if exists "Ajouter mes notes" on public.cahier_items;
create policy "Ajouter mes notes" on public.cahier_items
  for insert to authenticated with check ((select auth.uid()) = user_id);

drop policy if exists "Modifier mes notes" on public.cahier_items;
create policy "Modifier mes notes" on public.cahier_items
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);

drop policy if exists "Supprimer mes notes" on public.cahier_items;
create policy "Supprimer mes notes" on public.cahier_items
  for delete to authenticated using ((select auth.uid()) = user_id);

revoke all on public.cahier_items from anon;
grant select, insert, update, delete on public.cahier_items to authenticated;
