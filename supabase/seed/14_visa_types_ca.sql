-- ============================================================================
-- try-visa-info — Seed data: Canada visa types (14_visa_types_ca.sql)
-- Visa types from canada.ca / IRCC
-- Re-runnable: ON CONFLICT (destination_id, code) DO UPDATE SET
-- FK lookup via (select id from countries where iso_code = 'CA')
-- ============================================================================

INSERT INTO public.visa_types (
  destination_id, code, name, description, icon,
  stay_days_max, processing_days_min, processing_days_max,
  default_mandatory_docs, default_supporting_docs, default_steps,
  fee_amount, fee_currency, apply_url, embassy_url, source_url, last_verified
)
SELECT
  (SELECT id FROM public.countries WHERE iso_code = 'CA'),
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
  ('TRV',
   '{"en":"Visitor Visa (TRV)","fr":"Visa de visiteur (TRV)","es":"Visa de visitante (TRV)","ar":"تأشيرة زائر (TRV)"}',
   '{"en":"Temporary resident visitor visa for tourism, business, family visit.","fr":"Visa de résident temporaire visiteur pour tourisme, affaires, visite familiale.","es":"Visa de residente temporal visitante para turismo, negocios, visita familiar.","ar":"تأشيرة زائر مقيم مؤقت للسياحة والأعمال وزيارة العائلة."}',
   '📄', 180, 42, 56,
   '{"en":["Valid passport","Completed IRCC online application","Digital photo meeting IRCC specs","Proof of financial support","Purpose of travel letter","Proof of ties to home country"]}',
   '{"en":["Invitation letter from Canadian host","Travel history","Travel insurance"]}',
   '{"en":["Create IRCC secure account and complete application","Pay visa and biometrics fees online","Give biometrics at VFS centre","Wait for processing (2-8 weeks)","Submit passport when requested","Collect passport with visa"]}',
   100.00, 'CAD', 'https://www.canada.ca/en/immigration-refugees-citizenship/services/visit-canada/apply-visitor-visa.html', NULL, 'https://ircc.canada.ca/visit-visiter/en/final-steps-visa-online', '2026-11-25'),

  ('SUPER_VISA',
   '{"en":"Super Visa","fr":"Visa super","es":"Visa super","ar":"تأشيرة سوبر"}',
   '{"en":"Parent/grandparent super visa for extended stays up to 5 years per entry.","fr":"Visa super pour parents/grands-parents pour séjours prolongés jusqu’à 5 ans par entrée.","es":"Visa super para padres/abuelos para estancias prolongadas hasta 5 años por entrada.","ar":"تأشيرة سوبر للأبناء/الأجداد لإقامة ممتدة تصل إلى 5 سنوات لكل دخول."}',
   '📄', 1825, 56, 112,
   '{"en":["Valid passport","Completed IRCC online application","Digital photo meeting IRCC specs","Proof of relationship to child/grandchild in Canada","Child/grandchild proof of status in Canada","Proof of private medical insurance (minimum 1 year)","Proof of financial support from child/grandchild"]}',
   '{"en":["Invitation letter from child/grandchild","Medical examination results"]}',
   '{"en":["Get invitation letter and proof of child/grandchild status","Purchase private medical insurance","Create IRCC account and complete application","Pay visa and biometrics fees","Give biometrics at VFS centre","Wait for processing (5-8 weeks)","Submit passport when requested"]}',
   100.00, 'CAD', 'https://www.canada.ca/en/immigration-refugees-citizenship/services/visit-canada/apply-super-visa.html', NULL, 'https://ircc.canada.ca/visit-visiter/en/super-visa', NULL),

  ('STUDY_PERMIT',
   '{"en":"Study Permit","fr":"Permis d’études","es":"Permiso de estudio","ar":"تصريح دراسة"}',
   '{"en":"Study permit for academic programs longer than 6 months.","fr":"Permis d’études pour programmes académiques de plus de 6 mois.","es":"Permiso de estudio para programas académicos de más de 6 meses.","ar":"تصريح دراسة للبرامج الأكاديمية التي تزيد عن 6 أشهر."}',
   '📄', NULL, 42, 112,
   '{"en":["Valid passport","Letter of acceptance from designated learning institution","Proof of financial support","Proof of English/French language proficiency","Provincial attestation letter (PAL)","Medical exam results"]}',
   '{"en":["Statement of purpose","Academic transcripts","Proof of accommodation"]}',
   '{"en":["Get letter of acceptance from DLI","Obtain provincial attestation letter","Create IRCC account and apply online","Pay study permit fee ($150)","Pay biometrics fee ($85)","Give biometrics at VFS centre","Wait for processing","Submit passport if required"]}',
   150.00, 'CAD', 'https://www.canada.ca/en/immigration-refugees-citizenship/services/study-canada/study-permit.html', NULL, 'https://ircc.canada.ca/study-studier/en', NULL),

  ('WORK_PERMIT',
   '{"en":"Work Permit","fr":"Permis de travail","es":"Permiso de trabajo","ar":"تصريح عمل"}',
   '{"en":"Work permit for temporary employment in Canada.","fr":"Permis de travail pour emploi temporaire au Canada.","es":"Permiso de trabajo para empleo temporal en Canadá.","ar":"تصريح عمل للعمل المؤقت في كندا."}',
   '💼', NULL, 42, 112,
   '{"en":["Valid passport","Job offer letter from Canadian employer","Labour Market Impact Assessment (LMIA) if required","Proof of qualifications","Proof of financial support","Medical exam results"]}',
   '{"en":["Employment contract","Professional licenses","Previous employment letters"]}',
   '{"en":["Get job offer and LMIA if required","Create IRCC account and apply online","Pay work permit fee ($155)","Pay biometrics fee ($85)","Give biometrics at VFS centre","Wait for processing","Submit passport if required"]}',
   155.00, 'CAD', 'https://www.canada.ca/en/immigration-refugees-citizenship/services/work-canada.html', NULL, 'https://ircc.canada.ca/work-travailler/en', NULL),

  ('ETA',
   '{"en":"Electronic Travel Authorization (eTA)","fr":"Autorisation de voyage électronique (AVE)","es":"Autorización electrónica de viaje (eTA)","ar":"تفويض السفر الإلكتروني (eTA)"}',
   '{"en":"eTA for visa-exempt foreign nationals flying to Canada.","fr":"AVE pour ressortissants étrangers exemptés de visa voyageant vers le Canada par avion.","es":"eTA para nacionales extranjeros exentos de visa que vuelen a Canadá.","ar":"تفويض السفر الإلكتروني للمواطنين الأجانب المعفيين من التأشيرة الذين يسافرون إلى كندا جواً."}',
   '📄', 180, 1, 3,
   '{"en":["Valid passport","Email address","Credit/debit card for fee"]}',
   '{"en":[]}',
   '{"en":["Complete online application on canada.ca","Pay eTA fee ($7 CAD)","Receive eTA approval by email (usually minutes)","Travel with same passport used to apply"]}',
   7.00, 'CAD', 'https://www.canada.ca/en/immigration-refugees-citizenship/services/visit-canada/eta.html', NULL, 'https://www.canada.ca/en/immigration-refugees-citizenship/services/visit-canada/eta.html', '2026-11-25'),

  ('IEC',
   '{"en":"International Experience Canada (IEC)","fr":"Expérience internationale Canada (EIC)","es":"Experiencia Internacional Canadá (EIC)","ar":"تجربة كندا الدولية (IEC)"}',
   '{"en":"IEC for youth from participating countries to work and travel in Canada.","fr":"EIC pour jeunes de pays participants pour travailler et voyager au Canada.","es":"EIC para jóvenes de países participantes para trabajar y viajar a Canadá.","ar":"برنامج تجربة كندا الدولية للشباب من البلدان المشاركة للعمل والسفر في كندا."}',
   '📄', NULL, 42, 84,
   '{"en":["Valid passport","Proof of citizenship from participating country","Proof of funds","Medical exam results","Police certificate","Resume/CV"]}',
   '{"en":["Job offer (for Young Professionals category)","Travel itinerary","Proof of accommodation"]}',
   '{"en":["Create IEC profile and enter pool","Receive invitation to apply","Submit complete application within 10 days","Pay participation fee ($172)","Pay open work permit fee ($100)","Give biometrics if required","Wait for decision"]}',
   172.00, 'CAD', 'https://www.canada.ca/en/immigration-refugees-citizenship/services/work-canada/iec.html', NULL, 'https://ircc.canada.ca/iec-eic/en', NULL)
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
-- Display order + primary template for CA (migration 003).
-- Re-runnable: clear then assign so the partial unique index holds.
UPDATE public.visa_types SET is_primary = false, sort_order = 0
WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CA');
UPDATE public.visa_types SET sort_order = 10, is_primary = true WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CA') AND code = 'TRV';
UPDATE public.visa_types SET sort_order = 20, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CA') AND code = 'STUDY_PERMIT';
UPDATE public.visa_types SET sort_order = 30, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CA') AND code = 'WORK_PERMIT';
UPDATE public.visa_types SET sort_order = 40, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CA') AND code = 'SUPER_VISA';
UPDATE public.visa_types SET sort_order = 50, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CA') AND code = 'ETA';
UPDATE public.visa_types SET sort_order = 60, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CA') AND code = 'IEC';
