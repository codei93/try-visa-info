-- ============================================================================
-- try-visa-info — Seed data: UAE visa types (24_visa_types_ae.sql)
-- Visa types from UAE ICP / GDRFA
-- Re-runnable: ON CONFLICT (destination_id, code) DO UPDATE SET
-- FK lookup via (select id from countries where iso_code = 'AE')
-- ============================================================================

INSERT INTO public.visa_types (
  destination_id, code, name, description, icon,
  stay_days_max, processing_days_min, processing_days_max,
  default_mandatory_docs, default_supporting_docs, default_steps,
  fee_amount, fee_currency, apply_url, embassy_url, source_url, last_verified
)
SELECT
  (SELECT id FROM public.countries WHERE iso_code = 'AE'),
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
  ('TOURIST_30',
   '{"en":"Tourist Visa (30-day single entry)","fr":"Visa touristique (entrée unique 30 jours)","es":"Visa de turista (entrada única 30 días)","ar":"تأشيرة سياحية (دخول واحد 30 يومًا)"}',
   '{"en":"30-day single-entry tourist visa.","fr":"Visa touristique à entrée unique de 30 jours.","es":"Visa de turista de entrada única de 30 días.","ar":"تأشيرة سياحية لدخول واحد لمدة 30 يومًا."}',
   '📄', 30, 2, 2,
   '{"en":["Valid passport (minimum 6 months validity)","Completed visa application form","Recent passport-size photograph","Confirmed return flight ticket","Proof of accommodation (hotel booking)","Proof of sufficient funds"]}',
   '{"en":["Travel itinerary","Travel insurance","Previous travel history"]}',
   '{"en":["Check that you are not eligible for visa-free entry or visa on arrival","Apply through UAE-based airline, licensed travel agent or hotel, or online via ICP/Dubai GDRFA","Pay the fee (AED 200 plus 5% VAT)","Wait for processing (2 days)","Receive e-visa via email","Print visa and present on arrival"]}',
   200.00, 'AED', 'https://u.ae/en/information-and-services/visa-and-emirates-id/Types-of-visas/tourist-visa', NULL, 'https://gdrfad.gov.ae/en/node/13896', '2026-11-25'),

  ('TOURIST_90',
   '{"en":"Tourist Visa (90-day multiple entry)","fr":"Visa touristique (entrées multiples 90 jours)","es":"Visa de turista (entradas múltiples 90 días)","ar":"تأشيرة سياحية (دخول متعدد 90 يومًا)"}',
   '{"en":"90-day multiple-entry tourist visa.","fr":"Visa touristique à entrées multiples de 90 jours.","es":"Visa de turista de entradas múltiples de 90 días.","ar":"تأشيرة سياحية لدخول متعدد لمدة 90 يومًا."}',
   '📄', 90, 2, 2,
   '{"en":["Valid passport (minimum 6 months validity)","Completed visa application form","Recent passport-size photograph","Confirmed return flight ticket","Proof of accommodation","Proof of sufficient funds"]}',
   '{"en":["Travel itinerary","Travel insurance","Previous travel history"]}',
   '{"en":["Check eligibility on UAE ICP portal","Apply through UAE-based airline, travel agent or hotel, or online via ICP/Dubai GDRFA","Pay the visa fee","Wait for processing (2 days)","Receive e-visa via email","Print visa and present on arrival"]}',
   NULL, 'AED', 'https://u.ae/en/information-and-services/visa-and-emirates-id/Types-of-visas/tourist-visa', NULL, 'https://gdrfad.gov.ae/en/node/13896', NULL),

  ('VISIT',
   '{"en":"Visit Visa","fr":"Visa de visite","es":"Visa de visita","ar":"تأشيرة زيارة"}',
   '{"en":"Visit visa for family/friends visiting UAE residents.","fr":"Visa de visite pour famille/amis visitant résidents des Émirats.","es":"Visa de visita para familiares/amigos que visitan residentes de Emiratos.","ar":"تأشيرة زيارة للأصدقاء أو العائلة لزوار المقيمين في الإمارات."}',
   '📄', NULL, NULL, NULL,
   '{"en":["Valid passport","Completed visa application form","Recent passport-size photograph","Sponsor’s Emirates ID copy","Sponsor’s residence visa copy","Proof of relationship to sponsor"]}',
   '{"en":["Invitation letter from sponsor","Hotel booking if not staying with sponsor"]}',
   '{"en":["UAE sponsor applies online via ICP or GDRFA","Pay visa fee","Wait for processing","Receive e-visa via email","Print visa and present on arrival"]}',
   NULL, 'AED', 'https://u.ae/en/information-and-services/visa-and-emirates-id', NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id', NULL),

  ('EMPLOYMENT',
   '{"en":"Employment Visa","fr":"Visa de travail","es":"Visa de trabajo","ar":"تأشيرة عمل"}',
   '{"en":"Employment visa for working in UAE.","fr":"Visa de travail pour travailler aux Émirats.","es":"Visa de trabajo para trabajar en Emiratos.","ar":"تأشيرة عمل للعمل في الإمارات."}',
   '💼', NULL, NULL, NULL,
   '{"en":["Valid passport","Completed visa application form","Recent passport-size photograph","Employment contract from UAE employer","Trade license of employer","Medical fitness test results"," Emirates ID application"]}',
   '{"en":["Educational certificates","Professional qualifications"]}',
   '{"en":["UAE employer obtains quota approval from MOHRE","Employer applies for entry permit","Employee enters UAE on entry permit","Complete medical fitness test","Apply for Emirates ID","Apply for residence visa"]}',
   NULL, 'AED', 'https://u.ae/en/information-and-services/visa-and-emirates-id', NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id', NULL),

  ('RESIDENCE',
   '{"en":"Residence Visa","fr":"Visa de résidence","es":"Visa de residencia","ar":"تأشيرة إقامة"}',
   '{"en":"Residence visa for long-term stay in UAE.","fr":"Visa de résidence pour séjour de longue durée aux Émirats.","es":"Visa de residencia para estancia de larga duración en Emiratos.","ar":"تأشيرة إقامة للإقامة طويلة الأمد في الإمارات."}',
   '📄', NULL, NULL, NULL,
   '{"en":["Valid passport","Entry permit","Emirates ID application form","Medical fitness test results","Tenancy contract (Ejari)","Proof of salary"]}',
   '{"en":["Marriage certificate (if sponsoring family)","Birth certificates (children)"]}',
   '{"en":["Enter UAE on employment/residence entry permit","Complete medical fitness test","Apply for Emirates ID","Submit residence visa application through GDRFA","Pay residence visa fees","Receive residence visa stamped in passport"]}',
   NULL, 'AED', 'https://u.ae/en/information-and-services/visa-and-emirates-id', NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id', NULL),

  ('TRANSIT',
   '{"en":"Transit Visa","fr":"Visa de transit","es":"Visa de tránsito","ar":"تأشيرة عبور"}',
   '{"en":"Transit visa for short layover in UAE.","fr":"Visa de transit pour escale courte aux Émirats.","es":"Visa de tránsito para escala corta en Emiratos.","ar":"تأشيرة عبور لمدة توقف قصيرة في الإمارات."}',
   '🚢', NULL, NULL, NULL,
   '{"en":["Valid passport","Confirmed onward flight ticket","Completed transit visa application"]}',
   '{"en":["Hotel booking (if leaving airport)","Travel insurance"]}',
   '{"en":["Apply through airline during flight booking","Pay transit visa fee","Wait for processing","Receive transit visa","Present visa on arrival at UAE airport"]}',
   NULL, 'AED', 'https://u.ae/en/information-and-services/visa-and-emirates-id', NULL, 'https://u.ae/en/information-and-services/visa-and-emirates-id', NULL)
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
-- Display order + primary template for AE (migration 003).
-- Re-runnable: clear then assign so the partial unique index holds.
UPDATE public.visa_types SET is_primary = false, sort_order = 0
WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'AE');
UPDATE public.visa_types SET sort_order = 10, is_primary = true WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'AE') AND code = 'TOURIST_30';
UPDATE public.visa_types SET sort_order = 20, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'AE') AND code = 'TOURIST_90';
UPDATE public.visa_types SET sort_order = 30, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'AE') AND code = 'VISIT';
UPDATE public.visa_types SET sort_order = 40, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'AE') AND code = 'EMPLOYMENT';
UPDATE public.visa_types SET sort_order = 50, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'AE') AND code = 'RESIDENCE';
UPDATE public.visa_types SET sort_order = 60, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'AE') AND code = 'TRANSIT';
