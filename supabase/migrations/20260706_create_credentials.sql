-- =============================================================================
-- Migration: 20260706_create_credentials
-- Description: Creates the `credentials` table. This table is only an INDEX of
--              credentials — IPFS is the authoritative store of credential data.
--              Deliberately has NO `fields` column for that reason.
--
-- Backfills schema drift: the live table was created via the Supabase dashboard
-- and never captured in a migration. IF NOT EXISTS makes this a safe no-op on
-- the live DB while reproducing the schema on a fresh DB.
-- =============================================================================

create table if not exists credentials (
  id            uuid primary key default gen_random_uuid(),
  ref_id        text not null unique,
  title         text not null,
  holder_wallet text not null,
  issuer_wallet text not null,
  issued_at     timestamptz default now(),
  expires_at    timestamptz,
  ipfs_cid      text,
  tx_hash       text,
  status        text default 'active',
  data_hash     text,
  metadata_cid  text,
  template_id   uuid references templates (id),
  type          text
);
