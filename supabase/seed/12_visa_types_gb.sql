-- ============================================================================
-- try-visa-info — Seed data: UK visa types (12_visa_types_gb.sql)
-- Visa types from gov.uk
-- Re-runnable: ON CONFLICT (destination_id, code) DO UPDATE SET
-- FK lookup via (select id from countries where iso_code = 'GB')
-- ============================================================================

INSERT INTO public.visa_types (
  destination_id, code, name, description, icon,
  stay_days_max, processing_days_min, processing_days_max,
  default_mandatory_docs, default_supporting_docs, default_steps,
  fee_amount, fee_currency, apply_url, embassy_url, source_url, last_verified
)
SELECT
  (SELECT id FROM public.countries WHERE iso_code = 'GB'),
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
  ('STANDARD_VISITOR',
   '{"en":"Standard Visitor","fr":"Visiteur standard","es":"Visitante estándar","ar":"زائر عادي"}',
   '{"en":"Standard visitor visa for tourism, business, short study up to 6 months.","fr":"Visa visiteur standard pour tourisme, affaires, courtes études jusqu’à 6 mois.","es":"Visa de visitante estándar para turismo, negocios, estudios cortos hasta 6 meses.","ar":"تأشيرة زائر عادي للسياحة والأعمال والدراسة القصيرة لمدة تصل إلى 6 أشهر."}',
   '📄', 180, 3, 21,
   '{"en":["Valid passport","Completed online application on GOV.UK","Bank statements (last 6 months)","Proof of employment or business","Travel itinerary","Tuberculosis test certificate (if staying over 6 months)"]}',
   '{"en":["Invitation letter from UK host","Previous travel history","Property or tax documents showing ties to home country"]}',
   '{"en":["Apply online on GOV.UK and pay visa fee","Book appointment at visa application centre","Upload supporting documents","Attend appointment for fingerprints and photo","Wait for decision (about 3 weeks)","Collect passport with vignette"]}',
   135.00, 'GBP', 'https://visas-immigration.service.gov.uk/apply-visa-type/visit', 'https://www.gov.uk/find-a-visa-application-centre', 'https://www.gov.uk/standard-visitor/apply-standard-visitor-visa', '2026-11-25'),

  ('MARRIAGE_VISITOR',
   '{"en":"Marriage Visitor","fr":"Visiteur mariage","es":"Visitante matrimonio","ar":"زائر زفاف"}',
   '{"en":"Visitor visa to marry or form civil partnership in the UK.","fr":"Visa visiteur pour se marier ou former un partenariat civil au Royaume-Uni.","es":"Visa de visitante para casarse o formar unión civil en el Reino Unido.","ar":"تأشيرة زائر للزواج أو تشكيل شراكة مدنية في المملكة المتحدة."}',
   '📄', 180, 3, 21,
   '{"en":["Valid passport","Completed online application on GOV.UK","Bank statements","Proof of intention to marry/civil partnership","Evidence relationship is genuine","Details of ceremony venue"]}',
   '{"en":["Invitation letter","Previous travel history","Tuberculosis test certificate (if applicable)"]}',
   '{"en":["Apply online on GOV.UK and pay visa fee","Book appointment at visa application centre","Upload supporting documents","Attend appointment for fingerprints and photo","Wait for decision","Collect passport with vignette"]}',
   135.00, 'GBP', 'https://visas-immigration.service.gov.uk/apply-visa-type/marriage-visitor', 'https://www.gov.uk/find-a-visa-application-centre', 'https://www.gov.uk/marriage-visitor-visa', NULL),

  ('SKILLED_WORKER',
   '{"en":"Skilled Worker","fr":"Travailleur qualifié","es":"Trabajador calificado","ar":"عامل ماهر"}',
   '{"en":"Work visa for skilled job with UK employer sponsorship.","fr":"Visa de travail pour emploi qualifié avec parrainage employeur britannique.","es":"Visa de trabajo para empleo calificado con patrocinio de empleador británico.","ar":"تأشيرة عمل لوظيفة ماهرة مع رعاية صاحب عمل بريطاني."}',
   '💼', NULL, NULL, NULL,
   '{"en":["Valid passport","Certificate of Sponsorship from UK employer","Proof of English language proficiency","Bank statements","Proof of savings","Criminal record certificate"]}',
   '{"en":["Job offer letter","Salary details","Professional qualifications"]}',
   '{"en":["Get Certificate of Sponsorship from employer","Apply online on GOV.UK","Pay visa fee and immigration health surcharge","Book appointment at visa centre","Upload documents","Attend appointment for biometrics","Wait for decision"]}',
   NULL, 'GBP', 'https://visas-immigration.service.gov.uk/apply-visa-type/skilled-worker', 'https://www.gov.uk/find-a-visa-application-centre', 'https://www.gov.uk/skilled-worker-visa', NULL),

  ('STUDENT',
   '{"en":"Student Visa","fr":"Visa étudiant","es":"Visa de estudiante","ar":"تأشيرة طالب"}',
   '{"en":"Student visa for course longer than 6 months.","fr":"Visa étudiant pour cours de plus de 6 mois.","es":"Visa de estudiante para curso de más de 6 meses.","ar":"تأشيرة طالب لدورة تزيد عن 6 أشهر."}',
   '📄', NULL, 3, 21,
   '{"en":["Valid passport","Confirmation of Acceptance for Studies (CAS)","Proof of English language","Proof of financial support","Tuberculosis test certificate"]}',
   '{"en":["Academic transcripts","Admission letter","Proof of accommodation"]}',
   '{"en":["Get CAS from educational institution","Apply online on GOV.UK","Pay visa fee and immigration health surcharge","Book appointment at visa centre","Upload documents","Attend appointment for biometrics","Wait for decision","Collect passport with vignette"]}',
   NULL, 'GBP', 'https://visas-immigration.service.gov.uk/apply-visa-type/student-visa', 'https://www.gov.uk/find-a-visa-application-centre', 'https://www.gov.uk/student-visa', NULL),

  ('FAMILY_VISA',
   '{"en":"Family Visa","fr":"Visa famille","es":"Visa familiar","ar":"تأشيرة عائلة"}',
   '{"en":"Visa to join family member in the UK.","fr":"Visa pour rejoindre un membre de famille au Royaume-Uni.","es":"Visa para unirse a un familiar en el Reino Unido.","ar":"تأشيرة للانضمام إلى فرد من الأسرة في المملكة المتحدة."}',
   '📄', NULL, 12, 24,
   '{"en":["Valid passport","Proof of relationship","Sponsor’s proof of UK settlement/citizenship","Proof of accommodation","Proof of financial requirement","English language proof"]}',
   '{"en":["Marriage/birth certificate","Sponsor’s employment details","Accommodation inspection report"]}',
   '{"en":["Apply online on GOV.UK","Pay visa fee and immigration health surcharge","Book appointment at visa centre","Upload relationship documents","Attend appointment for biometrics","Wait for decision"]}',
   NULL, 'GBP', 'https://visas-immigration.service.gov.uk/apply-visa-type/family', 'https://www.gov.uk/find-a-visa-application-centre', 'https://www.gov.uk/uk-family-visa', NULL),

  ('SPOUSE_PARTNER',
   '{"en":"Spouse/Partner Visa","fr":"Visa conjoint/partenaire","es":"Visa de cónyuge/pareja","ar":"تأشيرة زوج/شريك"}',
   '{"en":"Visa to join spouse or partner in the UK.","fr":"Visa pour rejoindre conjoint ou partenaire au Royaume-Uni.","es":"Visa para unirse a cónyuge o pareja en el Reino Unido.","ar":"تأشيرة للانضمام إلى الزوج أو الشريك في المملكة المتحدة."}',
   '📄', NULL, 12, 24,
   '{"en":["Valid passport","Marriage/civil partnership certificate","Sponsor’s proof of UK settlement/citizenship","Proof of relationship genuineness","Proof of financial requirement","English language proof"]}',
   '{"en":["Joint bank statements","Photos together","Correspondence history"]}',
   '{"en":["Apply online on GOV.UK","Pay visa fee and immigration health surcharge","Book appointment at visa centre","Upload relationship documents","Attend appointment for biometrics","Wait for decision"]}',
   NULL, 'GBP', 'https://visas-immigration.service.gov.uk/apply-visa-type/partner', 'https://www.gov.uk/find-a-visa-application-centre', 'https://www.gov.uk/uk-family-visa/join-partner', NULL),

  ('ANCESTRY',
   '{"en":"Ancestry Visa","fr":"Visa ascendance","es":"Visa de ascendencia","ar":"تأشيرة نسب"}',
   '{"en":"Visa for Commonwealth citizens with UK-born grandparent.","fr":"Visa pour citoyens du Commonwealth ayant un grand-parent né au Royaume-Uni.","es":"Visa para ciudadanos de la Commonwealth con abuelo nacido en el Reino Unido.","ar":"تأشيرة لمواطني الكومنولث لديهم جد وُلد في المملكة المتحدة."}',
   '📄', NULL, 3, 21,
   '{"en":["Valid passport","Birth certificate showing grandparent born in UK","Grandparent’s birth certificate","Proof of Commonwealth citizenship","Bank statements","Proof of intention to work"]}',
   '{"en":["Marriage certificates (if applicable)","Adoption papers (if applicable)"]}',
   '{"en":["Apply online on GOV.UK","Pay visa fee and immigration health surcharge","Book appointment at visa centre","Upload ancestry documents","Attend appointment for biometrics","Wait for decision"]}',
   NULL, 'GBP', 'https://visas-immigration.service.gov.uk/apply-visa-type/ancestry', 'https://www.gov.uk/find-a-visa-application-centre', 'https://www.gov.uk/ancestry-visa', NULL),

  ('YOUTH_MOBILITY',
   '{"en":"Youth Mobility Scheme Visa","fr":"Visa programme mobilité jeunesse","es":"Visa programa movilidad juvenil","ar":"تأشيرة برنامج تنقل الشباب"}',
   '{"en":"Visa for young people from participating countries to live/work in UK up to 2 years.","fr":"Visa pour jeunes de pays participants pour vivre/travailler au Royaume-Uni jusqu’à 2 ans.","es":"Visa para jóvenes de países participantes para vivir/trabajar en el Reino Unido hasta 2 años.","ar":"تأشيرة للشباب من البلدان المشاركة للعيش والعمل في المملكة المتحدة لمدة تصل إلى عامين."}',
   '📄', 730, 3, 21,
   '{"en":["Valid passport","Proof of age (18-30)","Proof of participating country citizenship","Bank statements (savings £2,530)","Tuberculosis test certificate"]}',
   '{"en":["Return flight ticket","Proof of accommodation plans"]}',
   '{"en":["Apply online on GOV.UK","Pay visa fee and immigration health surcharge","Book appointment at visa centre","Upload documents","Attend appointment for biometrics","Wait for decision"]}',
   NULL, 'GBP', 'https://visas-immigration.service.gov.uk/apply-visa-type/youth-mobility', 'https://www.gov.uk/find-a-visa-application-centre', 'https://www.gov.uk/youth-mobility-visa', NULL)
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
-- Display order + primary template for GB (migration 003).
-- Re-runnable: clear then assign so the partial unique index holds.
UPDATE public.visa_types SET is_primary = false, sort_order = 0
WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'GB');
UPDATE public.visa_types SET sort_order = 10, is_primary = true WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'GB') AND code = 'STANDARD_VISITOR';
UPDATE public.visa_types SET sort_order = 20, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'GB') AND code = 'STUDENT';
UPDATE public.visa_types SET sort_order = 30, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'GB') AND code = 'SKILLED_WORKER';
UPDATE public.visa_types SET sort_order = 40, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'GB') AND code = 'YOUTH_MOBILITY';
UPDATE public.visa_types SET sort_order = 50, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'GB') AND code = 'MARRIAGE_VISITOR';
UPDATE public.visa_types SET sort_order = 60, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'GB') AND code = 'SPOUSE_PARTNER';
UPDATE public.visa_types SET sort_order = 70, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'GB') AND code = 'FAMILY_VISA';
UPDATE public.visa_types SET sort_order = 80, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'GB') AND code = 'ANCESTRY';
