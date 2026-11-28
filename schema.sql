-- UMEED starter schema. Run only after creating a Supabase project.
-- Enable RLS on every table. Never expose service-role keys in the browser.
create extension if not exists pgcrypto;
create type public.app_role as enum ('donor','beneficiary','reviewer','admin');
create type public.application_status as enum ('submitted','under_review','approved','rejected','needs_information');
create type public.campaign_status as enum ('draft','pending_review','published','paused','completed');
create table public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 full_name text not null,
 phone text,
 role public.app_role not null default 'donor',
 created_at timestamptz not null default now()
);
create table public.campaigns (
 id uuid primary key default gen_random_uuid(),
 title text not null,
 cause_category text not null,
 summary text not null,
 goal_paise bigint not null check(goal_paise > 0),
 status public.campaign_status not null default 'draft',
 public_story text,
 created_by uuid references public.profiles(id),
 created_at timestamptz not null default now()
);
create table public.beneficiary_applications (
 id uuid primary key default gen_random_uuid(),
 applicant_id uuid not null references public.profiles(id),
 category text not null,
 description text not null,
 status public.application_status not null default 'submitted',
 reviewer_notes text,
 created_at timestamptz not null default now()
);
create table public.donations (
 id uuid primary key default gen_random_uuid(),
 donor_id uuid references public.profiles(id),
 campaign_id uuid references public.campaigns(id),
 amount_paise bigint not null check(amount_paise > 0),
 currency text not null default 'INR' check(currency='INR'),
 payment_provider text,
 provider_order_id text unique,
 provider_payment_id text unique,
 status text not null default 'created' check(status in ('created','pending','paid','failed','refunded')),
 created_at timestamptz not null default now()
);
create table public.expense_reports (
 id uuid primary key default gen_random_uuid(),
 campaign_id uuid not null references public.campaigns(id),
 title text not null,
 amount_paise bigint not null check(amount_paise > 0),
 description text not null,
 evidence_url text,
 approved_by uuid references public.profiles(id),
 created_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
alter table public.campaigns enable row level security;
alter table public.beneficiary_applications enable row level security;
alter table public.donations enable row level security;
alter table public.expense_reports enable row level security;
-- Public may read published campaigns and their published reports only.
create policy "published campaigns readable" on public.campaigns for select using(status='published');
create policy "published expense reports readable" on public.expense_reports for select using(exists(select 1 from public.campaigns c where c.id=campaign_id and c.status='published'));
-- Users may read/update their own basic profile. Role changes must be server/admin-only.
create policy "own profile read" on public.profiles for select using(auth.uid()=id);
create policy "own profile update" on public.profiles for update using(auth.uid()=id) with check(auth.uid()=id);
-- Beneficiary submissions and donation records must be written through trusted server functions.
-- Do not add broad client insert/update policies for donations, payment status, roles or reviewer decisions.
-- Add carefully scoped policies after implementing verified server-side role checks.
