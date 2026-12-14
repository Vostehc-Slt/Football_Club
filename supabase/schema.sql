-- Apex FC membership registration table
-- Run this script in the Supabase SQL Editor for the project configured in script.js.

create table if not exists public.memberships (
    id uuid primary key default gen_random_uuid(),
    full_name text not null check (char_length(trim(full_name)) between 2 and 120),
    email text not null check (char_length(trim(email)) <= 254),
    membership_type text not null
        check (membership_type in ('Bronze Fan', 'Silver Member', 'Gold Legend')),
    created_at timestamptz not null default now()
);

alter table public.memberships enable row level security;

-- Public visitors may submit an application, but cannot read or modify registrations.
drop policy if exists "Anyone can submit a membership application" on public.memberships;
create policy "Anyone can submit a membership application"
    on public.memberships
    for insert
    to anon, authenticated
    with check (
        char_length(trim(full_name)) between 2 and 120
        and char_length(trim(email)) between 3 and 254
        and membership_type in ('Bronze Fan', 'Silver Member', 'Gold Legend')
    );

-- No SELECT/UPDATE/DELETE policy is intentionally provided to public visitors.
