-- Replace BOTH copies of you@example.com with your login email (lowercase), then run once.
create table if not exists public.dashboards (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null,
  version bigint not null default 1,
  updated_at timestamptz not null default now()
);
alter table public.dashboards enable row level security;
revoke all on public.dashboards from anon, authenticated;
grant select, insert, update on public.dashboards to authenticated;
drop policy if exists "owner only" on public.dashboards;
create policy "owner only" on public.dashboards for all to authenticated
  using ((select auth.uid()) = user_id and (select auth.jwt() ->> 'email') = 'you@example.com')
  with check ((select auth.uid()) = user_id and (select auth.jwt() ->> 'email') = 'you@example.com');
