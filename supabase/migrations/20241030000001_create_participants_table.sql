-- Create participants table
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

