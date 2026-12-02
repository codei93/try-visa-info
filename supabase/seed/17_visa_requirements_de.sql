-- ============================================================================
-- try-visa-info — Seed data: DE visa requirements (17_visa_requirements_de.sql)
-- Baseline origin -> DE status for every origin in scope.
-- Rows use type_code = NULL (the general origin->destination rule). Detailed
-- type-specific overrides, if any, would carry a type_code.
-- data_source = 'manual': status checked against DE's official list.
-- Re-runnable: deletes this destination's rows, then inserts.
-- Requires migrations 001, 002, 003 and seed 00, 01, 16_visa_types_de.sql.
-- ============================================================================

BEGIN;

DELETE FROM public.visa_requirements
WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'DE');

INSERT INTO public.visa_requirements
  (origin_id, destination_id, type_code, status, visa_free_days, max_stay_days, fee_amount,
   fee_currency, fee_total_min, fee_total_max, fees, apply_url, source_url, last_verified,
   data_source, detailed, visa_type, steps)
SELECT o.id, d.id, NULL, v.status, v.vfd::int, v.maxstay::int, v.fee::numeric, v.cur::char(3),
       v.ftmin::numeric, v.ftmax::numeric, v.fees::jsonb, v.apply, v.src, v.lv::date,
       v.dsrc, v.detailed::boolean, v.vtype::jsonb, v.steps::jsonb
FROM (VALUES
  ('NG', 'DE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('GH', 'DE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('KE', 'DE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('UG', 'DE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('TZ', 'DE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('ET', 'DE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('ZA', 'DE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('EG', 'DE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('IN', 'DE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('PK', 'DE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('BD', 'DE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('PH', 'DE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('CM', 'DE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('SN', 'DE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('MA', 'DE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('MX', 'DE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CO', 'DE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('PE', 'DE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('EC', 'DE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('VE', 'DE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('BO', 'DE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('US', 'DE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('GB', 'DE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CA', 'DE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('AE', 'DE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('SA', 'DE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('JP', 'DE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CN', 'DE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL)
) AS v(o_iso, d_iso, status, vfd, maxstay, fee, cur, ftmin, ftmax, fees, apply, src, lv, dsrc, detailed, vtype, steps)
JOIN public.countries o ON o.iso_code = v.o_iso
JOIN public.countries d ON d.iso_code = v.d_iso;

COMMIT;
