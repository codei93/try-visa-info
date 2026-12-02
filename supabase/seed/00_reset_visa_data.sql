-- ============================================================================
-- try-visa-info — Reset visa data (00_reset_visa_data.sql)
-- DESTRUCTIVE. Run this ONCE before re-seeding the refactored per-destination
-- visa type + requirement files.
--
-- Order matters: visa_requirements references visa_types(destination_id, code),
-- so requirements must be deleted first. Countries and blog data are untouched.
-- ============================================================================

BEGIN;

DELETE FROM public.visa_requirements;
DELETE FROM public.visa_types;

COMMIT;
