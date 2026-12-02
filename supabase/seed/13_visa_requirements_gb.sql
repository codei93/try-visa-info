-- ============================================================================
-- try-visa-info — Seed data: GB visa requirements (13_visa_requirements_gb.sql)
-- Baseline origin -> GB status for every origin in scope.
-- Rows use type_code = NULL (the general origin->destination rule). Detailed
-- type-specific overrides, if any, would carry a type_code.
-- data_source = 'manual': status checked against GB's official list.
-- Re-runnable: deletes this destination's rows, then inserts.
-- Requires migrations 001, 002, 003 and seed 00, 01, 12_visa_types_gb.sql.
-- ============================================================================

BEGIN;

DELETE FROM public.visa_requirements
WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'GB');

INSERT INTO public.visa_requirements
  (origin_id, destination_id, type_code, status, visa_free_days, max_stay_days, fee_amount,
   fee_currency, fee_total_min, fee_total_max, fees, apply_url, source_url, last_verified,
   data_source, detailed, visa_type, steps)
SELECT o.id, d.id, NULL, v.status, v.vfd::int, v.maxstay::int, v.fee::numeric, v.cur::char(3),
       v.ftmin::numeric, v.ftmax::numeric, v.fees::jsonb, v.apply, v.src, v.lv::date,
       v.dsrc, v.detailed::boolean, v.vtype::jsonb, v.steps::jsonb
FROM (VALUES
  ('NG', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('GH', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('KE', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('UG', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('TZ', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('ET', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('ZA', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('EG', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('IN', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('PK', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('BD', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('PH', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('CM', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('SN', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('MA', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('MX', 'GB', 'eta', NULL, 180, 16, 'GBP', NULL, NULL, NULL, 'https://www.gov.uk/eta', 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-eta-national-list', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CO', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('PE', 'GB', 'eta', NULL, 180, 16, 'GBP', NULL, NULL, NULL, 'https://www.gov.uk/eta', 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-eta-national-list', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('EC', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('VE', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('BO', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('US', 'GB', 'eta', NULL, 180, 16, 'GBP', NULL, NULL, NULL, 'https://www.gov.uk/eta', 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-eta-national-list', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CA', 'GB', 'eta', NULL, 180, 16, 'GBP', NULL, NULL, NULL, 'https://www.gov.uk/eta', 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-eta-national-list', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('DE', 'GB', 'eta', NULL, 180, 16, 'GBP', NULL, NULL, NULL, 'https://www.gov.uk/eta', 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-eta-national-list', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('FR', 'GB', 'eta', NULL, 180, 16, 'GBP', NULL, NULL, NULL, 'https://www.gov.uk/eta', 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-eta-national-list', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CH', 'GB', 'eta', NULL, 180, 16, 'GBP', NULL, NULL, NULL, 'https://www.gov.uk/eta', 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-eta-national-list', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('PL', 'GB', 'eta', NULL, 180, 16, 'GBP', NULL, NULL, NULL, 'https://www.gov.uk/eta', 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-eta-national-list', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('AE', 'GB', 'eta', NULL, 180, 16, 'GBP', NULL, NULL, NULL, 'https://www.gov.uk/eta', 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-eta-national-list', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('SA', 'GB', 'eta', NULL, 180, 16, 'GBP', NULL, NULL, NULL, 'https://www.gov.uk/eta', 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-eta-national-list', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('JP', 'GB', 'eta', NULL, 180, 16, 'GBP', NULL, NULL, NULL, 'https://www.gov.uk/eta', 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-eta-national-list', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CN', 'GB', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.gov.uk/guidance/immigration-rules/immigration-rules-appendix-visitor-visa-national-list', '2026-11-25', 'manual', TRUE, NULL, NULL)
) AS v(o_iso, d_iso, status, vfd, maxstay, fee, cur, ftmin, ftmax, fees, apply, src, lv, dsrc, detailed, vtype, steps)
JOIN public.countries o ON o.iso_code = v.o_iso
JOIN public.countries d ON d.iso_code = v.d_iso;

COMMIT;
