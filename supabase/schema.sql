create table if not exists public.booking_requests (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  name text not null check (char_length(btrim(name)) between 1 and 120),
  phone text not null check (phone ~ '^\\+?[0-9]{10,15}$'),
  session_type text not null check (session_type in ('أونلاين فقط (Online)', 'Online Session Only')),
  platform text not null check (platform in ('Zoom', 'Google Meet', 'WhatsApp Video')),
  booking_date date not null,
  booking_time time not null,
  payment_method text not null check (payment_method in ('InstaPay', 'E-Wallet')),
  notes text check (notes is null or char_length(notes) <= 1000)
);

alter table public.booking_requests enable row level security;
revoke all on table public.booking_requests from anon, authenticated;
grant insert on table public.booking_requests to anon;

drop policy if exists "Allow public booking submissions" on public.booking_requests;
create policy "Allow public booking submissions"
  on public.booking_requests for insert to anon
  with check (true);
