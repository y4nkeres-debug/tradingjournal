create table journals (
  user_id uuid primary key default auth.uid() references auth.users on delete cascade,
  data jsonb not null
);
create table images (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  id text not null,
  data text not null,
  primary key (user_id, id)
);
alter table journals enable row level security;
alter table images enable row level security;
create policy "own journal" on journals for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own images" on images for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
