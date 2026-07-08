-- =============================================================================
-- Migration: 20260706_create_external_system_connections
-- Description: Creates the `external_system_connections` table. Backfills schema
--              drift — the live table was created via the Supabase dashboard and
--              never captured in a migration. IF NOT EXISTS makes this a safe
--              no-op on the live DB while reproducing the schema on a fresh DB.
-- =============================================================================

create table if not exists external_system_connections (
  id            uuid primary key default gen_random_uuid(),
  issuer_wallet text not null,
  system_name   text not null default 'Student Information System',
  endpoint_url  text not null,
  api_key       text not null,
  status        text not null default 'connected',
  connected_at  timestamptz default now(),
  updated_at    timestamptz default now()
);
