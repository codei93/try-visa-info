-- ============================================================================
-- try-visa-info — Seed data: US visa requirements (11_visa_requirements_us.sql)
-- Baseline origin -> US status for every origin in scope.
-- Rows use type_code = NULL (the general origin->destination rule). Detailed
-- type-specific overrides, if any, would carry a type_code.
-- data_source = 'manual': status checked against US's official list.
-- Re-runnable: deletes this destination's rows, then inserts.
-- Requires migrations 001, 002, 003 and seed 00, 01, 10_visa_types_us.sql.
-- ============================================================================

BEGIN;

DELETE FROM public.visa_requirements
WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'US');

INSERT INTO public.visa_requirements
  (origin_id, destination_id, type_code, status, visa_free_days, max_stay_days, fee_amount,
   fee_currency, fee_total_min, fee_total_max, fees, apply_url, source_url, last_verified,
   data_source, detailed, visa_type, steps)
SELECT o.id, d.id, NULL, v.status, v.vfd::int, v.maxstay::int, v.fee::numeric, v.cur::char(3),
       v.ftmin::numeric, v.ftmax::numeric, v.fees::jsonb, v.apply, v.src, v.lv::date,
       v.dsrc, v.detailed::boolean, v.vtype::jsonb, v.steps::jsonb
FROM (VALUES
  ('NG', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('GH', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('KE', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('UG', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('TZ', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('ET', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('ZA', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('EG', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('IN', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('PK', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('BD', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('PH', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('CM', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('SN', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('MA', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('MX', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('CO', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('PE', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('EC', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('VE', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('BO', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('GB', 'US', 'eta', NULL, 90, NULL, NULL, NULL, NULL, NULL, 'https://esta.cbp.dhs.gov/', 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CA', 'US', 'visa-free', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('DE', 'US', 'eta', NULL, 90, NULL, NULL, NULL, NULL, NULL, 'https://esta.cbp.dhs.gov/', 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('FR', 'US', 'eta', NULL, 90, NULL, NULL, NULL, NULL, NULL, 'https://esta.cbp.dhs.gov/', 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CH', 'US', 'eta', NULL, 90, NULL, NULL, NULL, NULL, NULL, 'https://esta.cbp.dhs.gov/', 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('PL', 'US', 'eta', NULL, 90, NULL, NULL, NULL, NULL, NULL, 'https://esta.cbp.dhs.gov/', 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('AE', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('SA', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('JP', 'US', 'eta', NULL, 90, NULL, NULL, NULL, NULL, NULL, 'https://esta.cbp.dhs.gov/', 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CN', 'US', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://travel.state.gov/content/travel/en/us-visas/tourism-visit/visa-waiver-program.html', '2026-11-25', 'manual', TRUE, NULL, NULL)
) AS v(o_iso, d_iso, status, vfd, maxstay, fee, cur, ftmin, ftmax, fees, apply, src, lv, dsrc, detailed, vtype, steps)
JOIN public.countries o ON o.iso_code = v.o_iso
JOIN public.countries d ON d.iso_code = v.d_iso;

COMMIT;
