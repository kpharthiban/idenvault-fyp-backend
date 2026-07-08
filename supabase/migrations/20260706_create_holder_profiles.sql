-- =============================================================================
-- Migration: 20260706_create_holder_profiles
-- Description: Creates the `holder_profiles` table. Backfills schema drift — the
--              live table was created via the Supabase dashboard and never
--              captured in a migration. IF NOT EXISTS makes this a safe no-op on
--              the live DB while reproducing the schema on a fresh DB.
-- =============================================================================

create table if not exists holder_profiles (
  wallet_address text primary key,
  name           text,
  student_id     text,
  institution    text,
  programme      text,
  updated_at     timestamptz default now()
);
