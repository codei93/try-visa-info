-- ============================================================================
-- try-visa-info — Seed data: CH visa requirements (21_visa_requirements_ch.sql)
-- Baseline origin -> CH status for every origin in scope.
-- Rows use type_code = NULL (the general origin->destination rule). Detailed
-- type-specific overrides, if any, would carry a type_code.
-- data_source = 'manual': status checked against CH's official list.
-- Re-runnable: deletes this destination's rows, then inserts.
-- Requires migrations 001, 002, 003 and seed 00, 01, 20_visa_types_ch.sql.
-- ============================================================================

BEGIN;

DELETE FROM public.visa_requirements
WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CH');

INSERT INTO public.visa_requirements
  (origin_id, destination_id, type_code, status, visa_free_days, max_stay_days, fee_amount,
   fee_currency, fee_total_min, fee_total_max, fees, apply_url, source_url, last_verified,
   data_source, detailed, visa_type, steps)
SELECT o.id, d.id, NULL, v.status, v.vfd::int, v.maxstay::int, v.fee::numeric, v.cur::char(3),
       v.ftmin::numeric, v.ftmax::numeric, v.fees::jsonb, v.apply, v.src, v.lv::date,
       v.dsrc, v.detailed::boolean, v.vtype::jsonb, v.steps::jsonb
FROM (VALUES
  ('NG', 'CH', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('GH', 'CH', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('KE', 'CH', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('UG', 'CH', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('TZ', 'CH', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('ET', 'CH', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('ZA', 'CH', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('EG', 'CH', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('IN', 'CH', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('PK', 'CH', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('BD', 'CH', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('PH', 'CH', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('CM', 'CH', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('SN', 'CH', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('MA', 'CH', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('MX', 'CH', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CO', 'CH', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('PE', 'CH', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('EC', 'CH', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('VE', 'CH', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('BO', 'CH', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('US', 'CH', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('GB', 'CH', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CA', 'CH', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('AE', 'CH', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('SA', 'CH', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL),
  ('JP', 'CH', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CN', 'CH', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', TRUE, NULL, NULL)
) AS v(o_iso, d_iso, status, vfd, maxstay, fee, cur, ftmin, ftmax, fees, apply, src, lv, dsrc, detailed, vtype, steps)
JOIN public.countries o ON o.iso_code = v.o_iso
JOIN public.countries d ON d.iso_code = v.d_iso;

COMMIT;
