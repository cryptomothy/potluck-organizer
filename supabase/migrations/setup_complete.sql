-- =====================================================
-- Setup complet de la base de données Potluck App
-- =====================================================
-- Exécutez ce fichier dans l'ordre pour recréer toute la structure

-- =====================================================
-- 1. CREATE TABLE: participants
-- =====================================================

create table public.participants (
  id bigserial primary key,
  name text not null,
  dish text not null,
  type text not null check (type in ('Entrée', 'Plat principal', 'Dessert')),
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Enable Row Level Security
alter table public.participants enable row level security;

-- Create policy to allow all operations for everyone (public app)
create policy "Allow all operations on participants"
  on public.participants
  for all
  using (true)
  with check (true);

-- Enable realtime
alter publication supabase_realtime add table public.participants;

-- =====================================================
-- 2. CREATE TABLE: dietary_restrictions
-- =====================================================

create table public.dietary_restrictions (
  id bigserial primary key,
  participant_id bigint references public.participants(id) on delete cascade,
  restriction text not null,
  type text not null check (type in ('Allergie', 'Intolérance', 'Régime', 'Préférence')),
  details text default '',
  created_at timestamp with time zone default timezone('utc'::text, now()) not null
);

-- Enable Row Level Security
alter table public.dietary_restrictions enable row level security;

-- Create policy to allow all operations for everyone (public app)
create policy "Allow all operations on dietary_restrictions"
  on public.dietary_restrictions
  for all
  using (true)
  with check (true);

-- Enable realtime
alter publication supabase_realtime add table public.dietary_restrictions;

-- =====================================================
-- Setup terminé ! ✅
-- =====================================================

