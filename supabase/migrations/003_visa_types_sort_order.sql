-- ============================================================================
-- try-visa-info — Visa type display order + primary template (003)
-- A destination now exposes many visa types, so the app can no longer rely on
-- alphabetical code order to pick the "default" template for a baseline
-- (type_code IS NULL) visa_requirements row.
--   sort_order  — controls list order on the destination page.
--   is_primary  — the one template used as the baseline fallback.
-- Safe to run more than once.
-- ============================================================================

ALTER TABLE public.visa_types
  ADD COLUMN IF NOT EXISTS sort_order int NOT NULL DEFAULT 0,
  ADD COLUMN IF NOT EXISTS is_primary boolean NOT NULL DEFAULT false;

CREATE INDEX IF NOT EXISTS idx_visa_types_destination_sort
  ON public.visa_types (destination_id, sort_order, code);

-- Migration 002 dropped NOT NULL on fee_amount but not fee_currency. When a
-- destination's fee is nationality-dependent or unverified, both must be NULL
-- (never invented), so drop NOT NULL here too.
ALTER TABLE public.visa_types
  ALTER COLUMN fee_currency DROP NOT NULL;

-- Exactly one primary template per destination. A partial unique index keeps
-- this true while still allowing the default false for unconfigured rows.
DROP INDEX IF EXISTS idx_visa_types_one_primary_per_destination;
CREATE UNIQUE INDEX idx_visa_types_one_primary_per_destination
  ON public.visa_types (destination_id)
  WHERE is_primary;
