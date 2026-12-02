-- ============================================================================
-- try-visa-info — Seed data: FR visa requirements (19_visa_requirements_fr.sql)
-- Baseline origin -> FR status for every origin in scope.
-- Rows use type_code = NULL (the general origin->destination rule). Detailed
-- type-specific overrides, if any, would carry a type_code.
-- data_source = 'manual': status checked against FR's official list.
-- Re-runnable: deletes this destination's rows, then inserts.
-- Requires migrations 001, 002, 003 and seed 00, 01, 18_visa_types_fr.sql.
-- ============================================================================

BEGIN;

DELETE FROM public.visa_requirements
WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'FR');

INSERT INTO public.visa_requirements
  (origin_id, destination_id, type_code, status, visa_free_days, max_stay_days, fee_amount,
   fee_currency, fee_total_min, fee_total_max, fees, apply_url, source_url, last_verified,
   data_source, detailed, visa_type, steps)
SELECT o.id, d.id, NULL, v.status, v.vfd::int, v.maxstay::int, v.fee::numeric, v.cur::char(3),
       v.ftmin::numeric, v.ftmax::numeric, v.fees::jsonb, v.apply, v.src, v.lv::date,
       v.dsrc, v.detailed::boolean, v.vtype::jsonb, v.steps::jsonb
FROM (VALUES
  ('NG', 'FR', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('GH', 'FR', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('KE', 'FR', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('UG', 'FR', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('TZ', 'FR', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('ET', 'FR', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('ZA', 'FR', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('EG', 'FR', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('IN', 'FR', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('PK', 'FR', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('BD', 'FR', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('PH', 'FR', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CM', 'FR', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('SN', 'FR', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('MA', 'FR', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('MX', 'FR', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CO', 'FR', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('PE', 'FR', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('EC', 'FR', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('VE', 'FR', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('BO', 'FR', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('US', 'FR', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('GB', 'FR', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CA', 'FR', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('AE', 'FR', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('SA', 'FR', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('JP', 'FR', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CN', 'FR', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://eur-lex.europa.eu/eli/reg/2018/1806/oj', '2026-11-25', 'manual', FALSE, NULL, NULL)
) AS v(o_iso, d_iso, status, vfd, maxstay, fee, cur, ftmin, ftmax, fees, apply, src, lv, dsrc, detailed, vtype, steps)
JOIN public.countries o ON o.iso_code = v.o_iso
JOIN public.countries d ON d.iso_code = v.d_iso;

COMMIT;
