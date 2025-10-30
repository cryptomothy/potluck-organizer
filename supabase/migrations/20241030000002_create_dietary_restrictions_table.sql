-- Create dietary_restrictions table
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

