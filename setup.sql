-- Eggy's host waitlist: run once in Supabase > SQL Editor.
create table if not exists public.parties (
  id          text primary key,
  day         text   not null,            -- local date YYYY-MM-DD
  pos         integer,                    -- line position while waiting
  size        integer not null,
  name        text   default '',
  table_name  text   default '',          -- intended table
  tags        text[] default '{}',        -- note chips
  note        text   default '',
  quote_min   integer,                    -- quoted wait in minutes
  status      text   not null check (status in ('waiting','seated','left')),
  check_in_at bigint not null,            -- ms since epoch
  seated_at   bigint,
  left_at     bigint,
  created_at  bigint,
  updated_at  bigint not null,
  deleted     boolean default false
);
create index if not exists parties_day_idx on public.parties (day);

alter table public.parties enable row level security;
drop policy if exists "waitlist read"   on public.parties;
drop policy if exists "waitlist insert" on public.parties;
drop policy if exists "waitlist update" on public.parties;
create policy "waitlist read"   on public.parties for select to anon, authenticated using (true);
create policy "waitlist insert" on public.parties for insert to anon, authenticated with check (true);
create policy "waitlist update" on public.parties for update to anon, authenticated using (true) with check (true);
-- no delete policy: rows are soft-deleted with deleted = true

-- live updates between phones
do $$ begin
  alter publication supabase_realtime add table public.parties;
exception when duplicate_object then null; end $$;
