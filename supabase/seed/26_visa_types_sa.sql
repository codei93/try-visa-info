-- ============================================================================
-- try-visa-info — Seed data: Saudi Arabia visa types (26_visa_types_sa.sql)
-- Visa types from visa.visitsaudi.com
-- Re-runnable: ON CONFLICT (destination_id, code) DO UPDATE SET
-- FK lookup via (select id from countries where iso_code = 'SA')
-- ============================================================================

INSERT INTO public.visa_types (
  destination_id, code, name, description, icon,
  stay_days_max, processing_days_min, processing_days_max,
  default_mandatory_docs, default_supporting_docs, default_steps,
  fee_amount, fee_currency, apply_url, embassy_url, source_url, last_verified
)
SELECT
  (SELECT id FROM public.countries WHERE iso_code = 'SA'),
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
  ('TOURIST_EVISA',
   '{"en":"Tourist eVisa","fr":"Visa touristique électronique","es":"Visa de turista electrónico","ar":"تأشيرة سياحية إلكترونية"}',
   '{"en":"Tourist electronic visa valid for 365 days, multiple entry, 90 days per visit.","fr":"Visa touristique électronique valable 365 jours, entrées multiples, 90 jours par visite.","es":"Visa de turista electrónico válido por 365 días, entradas múltiples, 90 días por visita.","ar":"تأشيرة سياحية إلكترونية صالحة لمدة 365 يومًا، دخول متعدد، 90 يومًا لكل زيارة."}',
   '📄', 90, 1, 3,
   '{"en":["Valid passport (minimum 6 months validity)","Completed online application on Visit Saudi portal","Recent passport-size photograph","Travel medical insurance","Proof of accommodation","Proof of sufficient funds"]}',
   '{"en":["Travel itinerary","Invitation letter (if visiting family)","Previous visas"]}',
   '{"en":["Apply online on the Visit Saudi portal","Pay the visa fee","Wait for processing (1–3 days)","Receive e-visa via email","Print visa and present on arrival"]}',
   395.00, 'SAR', 'https://visa.visitsaudi.com/', NULL, 'https://visa.visitsaudi.com/', '2026-11-25'),

  ('BUSINESS',
   '{"en":"Business Visa","fr":"Visa d’affaires","es":"Visa de negocios","ar":"تأشيرة عمل"}',
   '{"en":"Business visa for commercial activities in Saudi Arabia.","fr":"Visa d’affaires pour activités commerciales en Arabie saoudite.","es":"Visa de negocios para actividades comerciales en Arabia Saudita.","ar":"تأشيرة عمل للأنشطة التجارية في المملكة العربية السعودية."}',
   '💼', NULL, NULL, NULL,
   '{"en":["Valid passport","Completed visa application form","Recent passport-size photograph","Invitation letter from Saudi company","Commercial registration of inviting company","Proof of accommodation","Travel medical insurance"]}',
   '{"en":["Business registration documents","Bank statements","Previous visas"]}',
   '{"en":["Get invitation letter from Saudi company","Apply online or through Saudi embassy","Pay visa fee","Submit documents","Wait for processing","Receive visa and travel to Saudi Arabia"]}',
   NULL, 'SAR', 'https://visa.visitsaudi.com/', NULL, 'https://visa.visitsaudi.com/', NULL),

  ('WORK',
   '{"en":"Work Visa","fr":"Visa de travail","es":"Visa de trabajo","ar":"تأشيرة عمل"}',
   '{"en":"Work visa for employment in Saudi Arabia.","fr":"Visa de travail pour emploi en Arabie saoudite.","es":"Visa de trabajo para empleo en Arabia Saudita.","ar":"تأشيرة عمل للعمل في المملكة العربية السعودية."}',
   '💼', NULL, NULL, NULL,
   '{"en":["Valid passport","Completed visa application form","Recent passport-size photograph","Employment offer from Saudi employer","Block visa number from Ministry of Labor","Medical fitness test results","Police clearance certificate"]}',
   '{"en":["Educational certificates","Professional qualifications"]}',
   '{"en":["Saudi employer obtains block visa number","Apply for work visa through Saudi embassy","Submit required documents","Pay visa fee","Wait for processing","Receive visa and travel"]}',
   NULL, 'SAR', 'https://visa.visitsaudi.com/', NULL, 'https://visa.visitsaudi.com/', NULL),

  ('FAMILY_VISIT',
   '{"en":"Family Visit Visa","fr":"Visa visite famille","es":"Visa visita familiar","ar":"تأشيرة زيارة عائلية"}',
   '{"en":"Family visit visa for visiting relatives in Saudi Arabia.","fr":"Visa visite famille pour rendre visite à des proches en Arabie saoudite.","es":"Visa de visita familiar para visitar familiares en Arabia Saudita.","ar":"تأشيرة زيارة عائلية لزيارة الأقارب في المملكة العربية السعودية."}',
   '📄', NULL, NULL, NULL,
   '{"en":["Valid passport","Completed visa application form","Recent passport-size photograph","Invitation letter from Saudi family member","Proof of relationship","Copy of sponsor’s Saudi ID (Iqama)"]}',
   '{"en":["Hotel booking","Previous travel history"]}',
   '{"en":["Saudi family member issues invitation through Absar/Abher portal","Apply online or through Saudi embassy","Pay visa fee","Submit documents","Wait for processing","Receive visa and travel"]}',
   NULL, 'SAR', 'https://visa.visitsaudi.com/', NULL, 'https://visa.visitsaudi.com/', NULL),

  ('UMRAH',
   '{"en":"Umrah Visa","fr":"Visa omra","es":"Visa de umrah","ar":"تأشيرة عمرة"}',
   '{"en":"Umrah visa for Islamic pilgrimage to Mecca and Medina.","fr":"Visa omra pour pèlerinage islamique à La Mecque et Médine.","es":"Visa de umrah para peregrinación islámica a La Meca y Medina.","ar":"تأشيرة عمرة للحج إلى مكة والمدينة."}',
   '🕌', NULL, NULL, NULL,
   '{"en":["Valid passport","Completed Umrah visa application","Recent passport-size photograph","Confirmed round-trip flight ticket","Proof of accommodation in Saudi Arabia","Meningitis vaccination certificate"]}',
   '{"en":["Travel itinerary","Proof of relationship (if traveling with family)"]}',
   '{"en":["Apply through approved Umrah travel agent","Submit required documents","Pay visa fee","Wait for processing","Receive Umrah visa","Travel to Saudi Arabia for Umrah"]}',
   NULL, 'SAR', 'https://visa.visitsaudi.com/', NULL, 'https://visa.visitsaudi.com/', NULL),

  ('HAJJ',
   '{"en":"Hajj Visa","fr":"Visa hajj","es":"Visa de hach","ar":"تأشيرة حج"}',
   '{"en":"Hajj visa for Islamic pilgrimage during Hajj season.","fr":"Visa hajj pour pèlerinage islamique durant la saison du hajj.","es":"Visa de hach para peregrinación islámica durante la temporada del hach.","ar":"تأشيرة حج للموسم."}',
   '🕌', NULL, NULL, NULL,
   '{"en":["Valid passport","Completed Hajj visa application","Recent passport-size photograph","Proof of vaccination (meningitis, COVID-19)","Proof of financial means","Hajj package booking through approved agent"]}',
   '{"en":["Travel itinerary","Health certificate"]}',
   '{"en":["Apply through approved Hajj travel agent during Hajj season","Submit required documents with vaccinations","Pay visa fee","Wait for processing","Receive Hajj visa","Travel to Saudi Arabia for Hajj"]}',
   NULL, 'SAR', 'https://visa.visitsaudi.com/', NULL, 'https://visa.visitsaudi.com/', NULL),

  ('TRANSIT',
   '{"en":"Transit Visa","fr":"Visa de transit","es":"Visa de tránsito","ar":"تأشيرة عبور"}',
   '{"en":"Transit visa for short layover in Saudi Arabia.","fr":"Visa de transit pour escale courte en Arabie saoudite.","es":"Visa de tránsito para escala corta en Arabia Saudita.","ar":"تأشيرة عبور لمدة توقف قصيرة في المملكة العربية السعودية."}',
   '🚢', NULL, NULL, NULL,
   '{"en":["Valid passport","Confirmed onward flight ticket","Completed transit visa application"]}',
   '{"en":["Hotel booking (if leaving airport)","Travel insurance"]}',
   '{"en":["Apply through airline during flight booking or Saudi embassy","Pay transit visa fee","Wait for processing","Receive transit visa","Present visa on arrival at Saudi airport"]}',
   NULL, 'SAR', 'https://visa.visitsaudi.com/', NULL, 'https://visa.visitsaudi.com/', NULL)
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
-- Display order + primary template for SA (migration 003).
-- Re-runnable: clear then assign so the partial unique index holds.
UPDATE public.visa_types SET is_primary = false, sort_order = 0
WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'SA');
UPDATE public.visa_types SET sort_order = 10, is_primary = true WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'SA') AND code = 'TOURIST_EVISA';
UPDATE public.visa_types SET sort_order = 20, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'SA') AND code = 'UMRAH';
UPDATE public.visa_types SET sort_order = 30, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'SA') AND code = 'HAJJ';
UPDATE public.visa_types SET sort_order = 40, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'SA') AND code = 'BUSINESS';
UPDATE public.visa_types SET sort_order = 50, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'SA') AND code = 'FAMILY_VISIT';
UPDATE public.visa_types SET sort_order = 60, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'SA') AND code = 'WORK';
UPDATE public.visa_types SET sort_order = 70, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'SA') AND code = 'TRANSIT';
