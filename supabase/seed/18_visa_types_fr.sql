-- ============================================================================
-- try-visa-info — Seed data: France visa types (18_visa_types_fr.sql)
-- Visa types from France-Visas / EUR-Lex Regulation 2018/1806
-- Re-runnable: ON CONFLICT (destination_id, code) DO UPDATE SET
-- FK lookup via (select id from countries where iso_code = 'FR')
-- ============================================================================

INSERT INTO public.visa_types (
  destination_id, code, name, description, icon,
  stay_days_max, processing_days_min, processing_days_max,
  default_mandatory_docs, default_supporting_docs, default_steps,
  fee_amount, fee_currency, apply_url, embassy_url, source_url, last_verified
)
SELECT
  (SELECT id FROM public.countries WHERE iso_code = 'FR'),
  d.code,
  d.name::jsonb,
  d.description::jsonb,
  d.icon,
  d.stay_days_max,
  d.processing_days_min,
  d.processing_days_max,
  d.default_mandatory_docs::jsonb,
  d.default_supporting_docs::jsonb,
  d.default_steps::jsonb,
  d.fee_amount,
  d.fee_currency,
  d.apply_url,
  d.embassy_url,
  d.source_url,
  d.last_verified::date
FROM (VALUES
  ('SCHENGEN_C',
   '{"en":"Schengen Short-Stay (Type C)","fr":"Séjour court Schengen (Type C)","es":"Estancia corta Schengen (Tipo C)","ar":"إقامة قصيرة شنغن (النوع ج)"}',
   '{"en":"Short-stay Schengen visa for up to 90 days in any 180-day period.","fr":"Visa Schengen de court séjour pour 90 jours maximum par période de 180 jours.","es":"Visa Schengen de corta estancia para 90 días máximo en cualquier período de 180 días.","ar":"تأشيرة شنغن قصيرة المدى لمدة تصل إلى 90 يومًا في أي فترة 180 يومًا."}',
   '📄', 90, 15, 45,
   '{"en":["Valid passport valid 3 months beyond departure","Completed and signed Schengen application form","Two biometric photos (35x45 mm)","Travel medical insurance (€30,000 minimum cover)","Round-trip flight reservation","Proof of accommodation","Bank statements for last 3 months"]}',
   '{"en":["Employer letter with approved leave","Invitation letter (if applicable)","Previous Schengen visas"]}',
   '{"en":["Complete application form on France-Visas","Book appointment at VFS Global or consulate","Attend appointment and give biometrics","Pay visa fee (€90) and service fees","Wait for processing (10-15 days)","Collect your passport"]}',
   90.00, 'EUR', 'https://france-visas.gouv.fr/', NULL, 'https://france-visas.gouv.fr/', NULL),

  ('NATIONAL_D',
   '{"en":"National Long-Stay (Type D)","fr":"Visa long séjour national (Type D)","es":"Visa nacional de larga estancia (Tipo D)","ar":"تأشيرة وطنية للإقامة الطويلة (النوع د)"}',
   '{"en":"Long-stay national visa for work, study, family reunion over 90 days.","fr":"Visa national de long séjour pour travail, études, regroupement familial de plus de 90 jours.","es":"Visa nacional de larga estancia para trabajo, estudios, reagrupación familiar de más de 90 días.","ar":"تأشيرة وطنية للإقامة الطويلة للعمل أو الدراسة أو لم شمل العائلة لأكثر من 90 يومًا."}',
   '💼', NULL, 30, 90,
   '{"en":["Valid passport","Completed national visa application form","Two biometric photos","Purpose-specific documents (work contract, university admission, family proof)","Proof of accommodation","Health insurance","Proof of financial means"]}',
   '{"en":["Employment contract","University admission letter","Marriage/birth certificate (family reunion)","French language proficiency certificate"]}',
   '{"en":["Complete national visa application form","Book appointment at French embassy/consulate","Submit documents in person","Pay visa fee (€99)","Wait for processing (4-12 weeks)","Collect passport with national visa"]}',
   99.00, 'EUR', 'https://france-visas.gouv.fr/', NULL, 'https://france-visas.gouv.fr/', NULL),

  ('AIRPORT_TRANSIT',
   '{"en":"Airport Transit Visa (Type A)","fr":"Visa de transit aéroportuaire (Type A)","es":"Visa de tránsito en aeropuerto (Tipo A)","ar":"تأشيرة العبور عبر المطار (النوع أ)"}',
   '{"en":"Airport transit visa for connecting flights through French airports.","fr":"Visa de transit aéroportuaire pour vols de correspondance via aéroports français.","es":"Visa de tránsito en aeropuerto para vuelos de conexión mediante aeropuertos franceses.","ar":"تأشيرة العبور عبر المطار للرحلات المتصلة عبر المطارات الفرنسية."}',
   '🚢', NULL, NULL, NULL,
   '{"en":["Valid passport","Visa for final destination country (if required)","Confirmed onward flight ticket","Airport transit visa application form","Passport-size photographs"]}',
   '{"en":["Travel itinerary","Previous visas"]}',
   '{"en":["Complete airport transit visa application form","Book appointment at French embassy/consulate","Submit documents","Pay visa fee (€80)","Wait for processing","Collect passport with transit visa"]}',
   80.00, 'EUR', 'https://france-visas.gouv.fr/', NULL, 'https://france-visas.gouv.fr/', NULL)
) AS d(code, name, description, icon, stay_days_max, processing_days_min, processing_days_max,
  default_mandatory_docs, default_supporting_docs, default_steps,
  fee_amount, fee_currency, apply_url, embassy_url, source_url, last_verified)
ON CONFLICT (destination_id, code) DO UPDATE SET
  name = EXCLUDED.name,
  description = EXCLUDED.description,
  icon = EXCLUDED.icon,
  stay_days_max = EXCLUDED.stay_days_max,
  processing_days_min = EXCLUDED.processing_days_min,
  processing_days_max = EXCLUDED.processing_days_max,
  default_mandatory_docs = EXCLUDED.default_mandatory_docs,
  default_supporting_docs = EXCLUDED.default_supporting_docs,
  default_steps = EXCLUDED.default_steps,
  fee_amount = EXCLUDED.fee_amount,
  fee_currency = EXCLUDED.fee_currency,
  apply_url = EXCLUDED.apply_url,
  embassy_url = EXCLUDED.embassy_url,
  source_url = EXCLUDED.source_url,
  last_verified = EXCLUDED.last_verified,
  updated_at = now();

-- ----------------------------------------------------------------------------
-- Display order + primary template for FR (migration 003).
-- Re-runnable: clear then assign so the partial unique index holds.
UPDATE public.visa_types SET is_primary = false, sort_order = 0
WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'FR');
UPDATE public.visa_types SET sort_order = 10, is_primary = true WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'FR') AND code = 'SCHENGEN_C';
UPDATE public.visa_types SET sort_order = 20, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'FR') AND code = 'NATIONAL_D';
UPDATE public.visa_types SET sort_order = 30, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'FR') AND code = 'AIRPORT_TRANSIT';
