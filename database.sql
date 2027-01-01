-- Run once in Supabase > SQL Editor
create table admins(user_id uuid primary key references auth.users on delete cascade);
create table clients(id uuid primary key references auth.users on delete cascade, name text not null, last_visit date, next_visit date);
create table devices(id bigint generated always as identity primary key, client_id uuid not null references clients on delete cascade, name text not null, specs text, next_maintenance date);
create table visits(id bigint generated always as identity primary key, client_id uuid not null references clients on delete cascade, visit_date date not null, summary text not null);
create table requests(id bigint generated always as identity primary key, client_id uuid not null default auth.uid() references clients on delete cascade, message text not null check (length(message)<=2000), preferred_date date, status text not null default 'new', created_at timestamptz not null default now());

create function is_admin() returns boolean language sql security definer stable set search_path=public as $$ select exists(select 1 from admins where user_id=auth.uid()) $$;

alter table admins enable row level security;
alter table clients enable row level security;
alter table devices enable row level security;
alter table visits enable row level security;
alter table requests enable row level security;

create policy admin_all on clients for all using (is_admin()) with check (is_admin());
create policy admin_all on devices for all using (is_admin()) with check (is_admin());
create policy admin_all on visits for all using (is_admin()) with check (is_admin());
create policy admin_all on requests for all using (is_admin()) with check (is_admin());
create policy own on clients for select using (id=auth.uid());
create policy own on devices for select using (client_id=auth.uid());
create policy own on visits for select using (client_id=auth.uid());
create policy own on requests for select using (client_id=auth.uid());
create policy send on requests for insert with check (client_id=auth.uid() and status='new');
