-- Enkel avstemning for en betrodd vennegjeng. Offentlig lesing og skriving.
-- Ikke bruk til sensitive opplysninger. Alle med API-tilgang kan endre stemmer.
create table if not exists public.votes (
 id uuid primary key,
 name text not null check (char_length(name) between 1 and 60),
 dates date[] not null default '{}' check (cardinality(dates) <= 366)
);
alter table public.votes enable row level security;
grant select, insert, update on public.votes to anon;
create policy "Read votes" on public.votes for select to anon using (true);
create policy "Insert votes" on public.votes for insert to anon with check (true);
create policy "Update votes" on public.votes for update to anon using (true) with check (true);
