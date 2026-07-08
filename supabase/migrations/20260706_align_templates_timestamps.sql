-- =============================================================================
-- Migration: 20260706_align_templates_timestamps
-- Description: Aligns the `templates` table with the live schema. The original
--              create migration declared created_at/updated_at as NOT NULL, but
--              the live DB has them nullable. Dropping NOT NULL is a safe,
--              non-destructive relaxation (both still default to now()).
-- =============================================================================

alter table templates alter column created_at drop not null;
alter table templates alter column updated_at drop not null;
