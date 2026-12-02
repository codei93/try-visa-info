-- ============================================================================
-- try-visa-info — Seed data: AE visa requirements (25_visa_requirements_ae.sql)
-- Baseline origin -> AE status for every origin in scope.
-- Rows use type_code = NULL (the general origin->destination rule). Detailed
-- type-specific overrides, if any, would carry a type_code.
-- data_source = 'manual': status checked against AE's official list.
-- Re-runnable: deletes this destination's rows, then inserts.
-- Requires migrations 001, 002, 003 and seed 00, 01, 24_visa_types_ae.sql.
-- ============================================================================

BEGIN;

DELETE FROM public.visa_requirements
WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'AE');

INSERT INTO public.visa_requirements
  (origin_id, destination_id, type_code, status, visa_free_days, max_stay_days, fee_amount,
   fee_currency, fee_total_min, fee_total_max, fees, apply_url, source_url, last_verified,
   data_source, detailed, visa_type, steps)
SELECT o.id, d.id, NULL, v.status, v.vfd::int, v.maxstay::int, v.fee::numeric, v.cur::char(3),
       v.ftmin::numeric, v.ftmax::numeric, v.fees::jsonb, v.apply, v.src, v.lv::date,
       v.dsrc, v.detailed::boolean, v.vtype::jsonb, v.steps::jsonb
FROM (VALUES
  ('NG', 'AE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', NULL, 'manual', FALSE, NULL, NULL),
  ('GH', 'AE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', NULL, 'manual', FALSE, NULL, NULL),
  ('KE', 'AE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', NULL, 'manual', FALSE, NULL, NULL),
  ('UG', 'AE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', NULL, 'manual', FALSE, NULL, NULL),
  ('TZ', 'AE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', NULL, 'manual', FALSE, NULL, NULL),
  ('ET', 'AE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', NULL, 'manual', FALSE, NULL, NULL),
  ('ZA', 'AE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', NULL, 'manual', FALSE, NULL, NULL),
  ('EG', 'AE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', NULL, 'manual', FALSE, NULL, NULL),
  ('IN', 'AE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', NULL, 'manual', FALSE, NULL, NULL),
  ('PK', 'AE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', NULL, 'manual', FALSE, NULL, NULL),
  ('BD', 'AE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', NULL, 'manual', FALSE, NULL, NULL),
  ('PH', 'AE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', NULL, 'manual', FALSE, NULL, NULL),
  ('CM', 'AE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', NULL, 'manual', FALSE, NULL, NULL),
  ('SN', 'AE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', NULL, 'manual', FALSE, NULL, NULL),
  ('MA', 'AE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', NULL, 'manual', FALSE, NULL, NULL),
  ('MX', 'AE', 'visa-free', 180, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CO', 'AE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('PE', 'AE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('EC', 'AE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('VE', 'AE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', NULL, 'manual', FALSE, NULL, NULL),
  ('BO', 'AE', 'visa-required', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', NULL, 'manual', FALSE, NULL, NULL),
  ('US', 'AE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('GB', 'AE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CA', 'AE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('DE', 'AE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('FR', 'AE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CH', 'AE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('PL', 'AE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('SA', 'AE', 'visa-free', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('JP', 'AE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', '2026-11-25', 'manual', FALSE, NULL, NULL),
  ('CN', 'AE', 'visa-free', 90, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id/do-you-need-an-entry-permit-or-a-visa-to-enter-the-uae', '2026-11-25', 'manual', FALSE, NULL, NULL)
) AS v(o_iso, d_iso, status, vfd, maxstay, fee, cur, ftmin, ftmax, fees, apply, src, lv, dsrc, detailed, vtype, steps)
JOIN public.countries o ON o.iso_code = v.o_iso
JOIN public.countries d ON d.iso_code = v.d_iso;

COMMIT;
