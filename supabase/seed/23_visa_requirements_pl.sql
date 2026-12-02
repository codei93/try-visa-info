-- ============================================================================
-- try-visa-info — Seed data: PL visa requirements (23_visa_requirements_pl.sql)
-- Baseline origin -> PL status for every origin in scope.
-- Rows use type_code = NULL (the general origin->destination rule). Detailed
-- type-specific overrides, if any, would carry a type_code.
-- data_source = 'manual': status checked against PL's official list.
-- Re-runnable: deletes this destination's rows, then inserts.
-- Requires migrations 001, 002, 003 and seed 00, 01, 22_visa_types_pl.sql.
-- ============================================================================

BEGIN;

DELETE FROM public.visa_requirements
WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'PL');

INSERT INTO public.visa_requirements
  (origin_id, destination_id, type_code, status, visa_free_days, max_stay_days, fee_amount,
   fee_currency, fee_total_min, fee_total_max, fees, apply_url, source_url, last_verified,
   data_source, detailed, visa_type, steps)
SELECT o.id, d.id, NULL, v.status, v.vfd::int, v.maxstay::int, v.fee::numeric, v.cur::char(3),
       v.ftmin::numeric, v.ftmax::numeric, v.fees::jsonb, v.apply, v.src, v.lv::date,
       v.dsrc, v.detailed::boolean, v.vtype::jsonb, v.steps::jsonb
FROM (VALUES
  ('NG', 'PL', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('GH', 'PL', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('KE', 'PL', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('UG', 'PL', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('TZ', 'PL', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('ET', 'PL', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('ZA', 'PL', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('EG', 'PL', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('IN', 'PL', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('PK', 'PL', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('BD', 'PL', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('PH', 'PL', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CM', 'PL', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('SN', 'PL', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('MA', 'PL', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('MX', 'PL', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CO', 'PL', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('PE', 'PL', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('EC', 'PL', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('VE', 'PL', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('BO', 'PL', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('US', 'PL', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('GB', 'PL', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CA', 'PL', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('AE', 'PL', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('SA', 'PL', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('JP', 'PL', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CN', 'PL', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL)
) AS v(o_iso, d_iso, status, vfd, maxstay, fee, cur, ftmin, ftmax, fees, apply, src, lv, dsrc, detailed, vtype, steps)
JOIN public.countries o ON o.iso_code = v.o_iso
JOIN public.countries d ON d.iso_code = v.d_iso;

COMMIT;
