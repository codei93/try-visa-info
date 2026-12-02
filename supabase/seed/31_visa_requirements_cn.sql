-- ============================================================================
-- try-visa-info — Seed data: CN visa requirements (31_visa_requirements_cn.sql)
-- Baseline origin -> CN status for every origin in scope.
-- Rows use type_code = NULL (the general origin->destination rule). Detailed
-- type-specific overrides, if any, would carry a type_code.
-- data_source = 'manual': status checked against CN's official list.
-- Re-runnable: deletes this destination's rows, then inserts.
-- Requires migrations 001, 002, 003 and seed 00, 01, 30_visa_types_cn.sql.
-- ============================================================================

BEGIN;

DELETE FROM public.visa_requirements
WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CN');

INSERT INTO public.visa_requirements
  (origin_id, destination_id, type_code, status, visa_free_days, max_stay_days, fee_amount,
   fee_currency, fee_total_min, fee_total_max, fees, apply_url, source_url, last_verified,
   data_source, detailed, visa_type, steps)
SELECT o.id, d.id, NULL, v.status, v.vfd::int, v.maxstay::int, v.fee::numeric, v.cur::char(3),
       v.ftmin::numeric, v.ftmax::numeric, v.fees::jsonb, v.apply, v.src, v.lv::date,
       v.dsrc, v.detailed::boolean, v.vtype::jsonb, v.steps::jsonb
FROM (VALUES
  ('NG', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('GH', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('KE', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('UG', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('TZ', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('ET', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('ZA', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('EG', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('IN', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('PK', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('BD', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('PH', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CM', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('SN', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('MA', 'CN', 'visa-free', 30, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('MX', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CO', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('PE', 'CN', 'visa-free', 30, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('EC', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', NULL, 'manual', FALSE, NULL, NULL),
  ('VE', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('BO', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('US', 'CN', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('GB', 'CN', 'visa-free', 30, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CA', 'CN', 'visa-free', 30, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('DE', 'CN', 'visa-free', 30, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('FR', 'CN', 'visa-free', 30, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CH', 'CN', 'visa-free', 30, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('PL', 'CN', 'visa-free', 30, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('AE', 'CN', 'visa-free', 30, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('SA', 'CN', 'visa-free', 30, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('JP', 'CN', 'visa-free', 30, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://en.nia.gov.cn/n147418/n147463/c183390/content.html', '2026-11-25', 'manual', FALSE, NULL, NULL)
) AS v(o_iso, d_iso, status, vfd, maxstay, fee, cur, ftmin, ftmax, fees, apply, src, lv, dsrc, detailed, vtype, steps)
JOIN public.countries o ON o.iso_code = v.o_iso
JOIN public.countries d ON d.iso_code = v.d_iso;

COMMIT;
