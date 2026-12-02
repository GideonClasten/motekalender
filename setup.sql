create table public.votes (
 id uuid primary key,
 name text not null check (char_length(name) between 1 and 60),
 dates text[] not null default '{}' check (cardinality(dates) <= 366)
);
alter table public.votes enable row level security;
grant select, insert, update on public.votes to anon;
create policy "Read shared poll" on public.votes for select to anon using (true);
create policy "Submit vote" on public.votes for insert to anon with check (true);
create policy "Edit vote" on public.votes for update to anon using (true) with check (true);
