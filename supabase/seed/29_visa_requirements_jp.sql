-- ============================================================================
-- try-visa-info — Seed data: JP visa requirements (29_visa_requirements_jp.sql)
-- Baseline origin -> JP status for every origin in scope.
-- Rows use type_code = NULL (the general origin->destination rule). Detailed
-- type-specific overrides, if any, would carry a type_code.
-- data_source = 'manual': status checked against JP's official list.
-- Re-runnable: deletes this destination's rows, then inserts.
-- Requires migrations 001, 002, 003 and seed 00, 01, 28_visa_types_jp.sql.
-- ============================================================================

BEGIN;

DELETE FROM public.visa_requirements
WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'JP');

INSERT INTO public.visa_requirements
  (origin_id, destination_id, type_code, status, visa_free_days, max_stay_days, fee_amount,
   fee_currency, fee_total_min, fee_total_max, fees, apply_url, source_url, last_verified,
   data_source, detailed, visa_type, steps)
SELECT o.id, d.id, NULL, v.status, v.vfd::int, v.maxstay::int, v.fee::numeric, v.cur::char(3),
       v.ftmin::numeric, v.ftmax::numeric, v.fees::jsonb, v.apply, v.src, v.lv::date,
       v.dsrc, v.detailed::boolean, v.vtype::jsonb, v.steps::jsonb
FROM (VALUES
  ('NG', 'JP', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('GH', 'JP', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('KE', 'JP', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('UG', 'JP', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('TZ', 'JP', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('ET', 'JP', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('ZA', 'JP', 'e-visa', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('EG', 'JP', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('IN', 'JP', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', NULL, 'manual', FALSE, NULL, NULL),
  ('PK', 'JP', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('BD', 'JP', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('PH', 'JP', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CM', 'JP', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('SN', 'JP', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('MA', 'JP', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('MX', 'JP', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CO', 'JP', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('PE', 'JP', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('EC', 'JP', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('VE', 'JP', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('BO', 'JP', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('US', 'JP', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('GB', 'JP', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CA', 'JP', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('DE', 'JP', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('FR', 'JP', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CH', 'JP', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('PL', 'JP', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('AE', 'JP', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('SA', 'JP', 'e-visa', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CN', 'JP', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/short/Novisa.html', NULL, 'manual', FALSE, NULL, NULL)
) AS v(o_iso, d_iso, status, vfd, maxstay, fee, cur, ftmin, ftmax, fees, apply, src, lv, dsrc, detailed, vtype, steps)
JOIN public.countries o ON o.iso_code = v.o_iso
JOIN public.countries d ON d.iso_code = v.d_iso;

COMMIT;
