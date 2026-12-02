-- ============================================================================
-- try-visa-info — Seed data: Japan visa types (28_visa_types_jp.sql)
-- Visa types from MOFA Japan (mofa.go.jp)
-- Re-runnable: ON CONFLICT (destination_id, code) DO UPDATE SET
-- FK lookup via (select id from countries where iso_code = 'JP')
-- ============================================================================

INSERT INTO public.visa_types (
  destination_id, code, name, description, icon,
  stay_days_max, processing_days_min, processing_days_max,
  default_mandatory_docs, default_supporting_docs, default_steps,
  fee_amount, fee_currency, apply_url, embassy_url, source_url, last_verified
)
SELECT
  (SELECT id FROM public.countries WHERE iso_code = 'JP'),
  d.code,
  d.name::jsonb,
  d.description::jsonb,
  d.icon,
  d.stay_days_max::int,
  d.processing_days_min::int,
  d.processing_days_max::int,
  d.default_mandatory_docs::jsonb,
  d.default_supporting_docs::jsonb,
  d.default_steps::jsonb,
  d.fee_amount::numeric,
  d.fee_currency,
  d.apply_url,
  d.embassy_url,
  d.source_url,
  d.last_verified::date
FROM (VALUES
  ('TEMPORARY_VISITOR',
   '{"en":"Temporary Visitor Visa","fr":"Visa visiteur temporaire","es":"Visa de visitante temporal","ar":"تأشيرة زائر مؤقت"}',
   '{"en":"Short-term stay visa for tourism, business, visiting friends/relatives up to 90 days.","fr":"Visa de court séjour pour tourisme, affaires, visite d’amis/famille jusqu’à 90 jours.","es":"Visa de estancia corta para turismo, negocios, visita a amigos/familiares hasta 90 días.","ar":"تأشيرة إقامة قصيرة للسياحة أو الأعمال أو زيارة الأصدقاء/الأقارب لمدة تصل إلى 90 يومًا."}',
   '📄', 90, 5, NULL,
   '{"en":["Valid passport","Completed visa application form","Recent passport-size photograph","Flight itinerary","Proof of accommodation","Proof of financial means"]}',
   '{"en":["Invitation letter (if visiting family or friends)","Travel itinerary","Previous Japanese visas"]}',
   '{"en":["Check if visa-exempt (74 countries/regions)","Prepare documents and application form","Submit to Japanese embassy or consulate","Pay visa fee (¥3,000 single entry / ¥6,000 multiple entry)","Wait for processing (minimum 5 days)","Collect your passport with visa"]}',
   NULL, 'JPY', NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/', '2026-11-25'),

  ('WORKING',
   '{"en":"Working Visa","fr":"Visa de travail","es":"Visa de trabajo","ar":"تأشيرة عمل"}',
   '{"en":"Working visa for employment in Japan (various categories).","fr":"Visa de travail pour emploi au Japon (diverses catégories).","es":"Visa de trabajo para empleo en Japón (varias categorías).","ar":"تأشيرة عمل للعمل في اليابان (فئات مختلفة)."}',
   '💼', NULL, NULL, NULL,
   '{"en":["Valid passport","Completed visa application form","Recent passport-size photograph","Certificate of Eligibility (COE) from Japanese immigration","Employment contract","Resume/CV","Educational/professional certificates"]}',
   '{"en":["Letter of guarantee from employer","Company registration documents","Previous Japanese visas"]}',
   '{"en":["Employer applies for Certificate of Eligibility at Japanese immigration","Receive COE","Submit visa application with COE at embassy/consulate","Pay visa fee","Wait for processing (5-10 working days)","Collect passport with visa"]}',
   NULL, 'JPY', NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/', NULL),

  ('STUDENT',
   '{"en":"Student Visa","fr":"Visa étudiant","es":"Visa de estudiante","ar":"تأشيرة طالب"}',
   '{"en":"Student visa for studying in Japan.","fr":"Visa d’étudiant pour étudier au Japon.","es":"Visa de estudiante para estudiar en Japón.","ar":"تأشيرة طالب للدراسة في اليابان."}',
   '📄', NULL, NULL, NULL,
   '{"en":["Valid passport","Completed visa application form","Recent passport-size photograph","Certificate of Eligibility (COE)","Letter of acceptance from Japanese school","Proof of financial support","Academic transcripts"]}',
   '{"en":["Proof of Japanese/English language proficiency","Letter of guarantee","Previous Japanese visas"]}',
   '{"en":["Get admission from Japanese school","School applies for COE at Japanese immigration","Receive COE","Submit visa application with COE at embassy","Pay visa fee","Wait for processing","Collect passport with visa"]}',
   NULL, 'JPY', NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/', NULL),

  ('SPOUSE_CHILD',
   '{"en":"Spouse/Child of Japanese National","fr":"Conjoint/enfant de ressortissant japonais","es":"Cónyuge/hijo de nacional japonés","ar":"زوج/طفل مواطن ياباني"}',
   '{"en":"Visa for spouse or child of Japanese national.","fr":"Visa pour conjoint ou enfant de ressortissant japonais.","es":"Visa para cónyuge o hijo de nacional japonés.","ar":"تأشيرة لزوج أو طفل مواطن ياباني."}',
   '👨‍👩‍👧', NULL, NULL, NULL,
   '{"en":["Valid passport","Completed visa application form","Recent passport-size photograph","Certificate of Eligibility (COE)","Marriage certificate (spouse) or birth certificate (child)","Japanese spouse/parent’s family register (koseki)","Copy of Japanese spouse/parent’s passport"]}',
   '{"en":["Photos together","Proof of relationship genuineness"]}',
   '{"en":["Japanese spouse/parent applies for COE at immigration","Receive COE","Submit visa application with COE at embassy/consulate","Pay visa fee","Wait for processing","Collect passport with visa"]}',
   NULL, 'JPY', NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/', NULL),

  ('LONG_TERM_RESIDENT',
   '{"en":"Long-Term Resident Visa","fr":"Visa résident de longue durée","es":"Visa de residente de larga duración","ar":"تأشيرة مقيم طويل الأمد"}',
   '{"en":"Long-term resident visa for specific cases (e.g., divorced spouse of Japanese national, children of former Japanese nationals).","fr":"Visa de résident de longue durée pour cas spécifiques (par exemple, conjoint divorcé de ressortissant japonais, enfants d’anciens ressortissants japonais).","es":"Visa de residente de larga duración para casos específicos (por ejemplo, cónyuge divorciado de nacional japonés, hijos de antiguos nacionales japoneses).","ar":"تأشيرة مقيم طويل الأمد للحالات المحددة (مثل الزوج المطلق من مواطن ياباني، أبناء مواطنين يابانيين سابقين)."}',
   '📄', NULL, NULL, NULL,
   '{"en":["Valid passport","Completed visa application form","Recent passport-size photograph","Certificate of Eligibility (COE)","Documents proving eligibility (divorce decree, birth certificate, etc.)","Copy of Japanese relative’s family register"]}',
   '{"en":["Proof of relationship","Previous Japanese visas"]}',
   '{"en":["Sponsor in Japan applies for COE at immigration","Receive COE","Submit visa application with COE at embassy/consulate","Pay visa fee","Wait for processing","Collect passport with visa"]}',
   NULL, 'JPY', NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/', NULL),

  ('SPECIFIED_SKILLED',
   '{"en":"Specified Skilled Worker Visa","fr":"Visa travailleur qualifié spécifié","es":"Visa de trabajador calificado especificado","ar":"تأشيرة عامل ماهر محدد"}',
   '{"en":"Specified Skilled Worker visa for work in designated industry sectors.","fr":"Visa de travailleur qualifié spécifié pour travailler dans des secteurs d’activité désignés.","es":"Visa de trabajador calificado especificado para trabajar en sectores de actividad designados.","ar":"تأشيرة عامل ماهر محدد للعمل في قطاعات صناعية محددة."}',
   '💼', NULL, NULL, NULL,
   '{"en":["Valid passport","Completed visa application form","Recent passport-size photograph","Certificate of Eligibility (COE)","Job offer from Japanese company in designated sector","Proof of skills examination passed","Proof of Japanese language proficiency"]}',
   '{"en":["Employment contract","Company registration documents","Residence certificate"]}',
   '{"en":["Japanese employer applies for COE at immigration","Receive COE","Submit visa application with COE at embassy/consulate","Pay visa fee","Wait for processing","Collect passport with visa"]}',
   NULL, 'JPY', NULL, NULL, 'https://www.mofa.go.jp/j_info/visit/visa/', NULL)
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
-- Display order + primary template for JP (migration 003).
-- Re-runnable: clear then assign so the partial unique index holds.
UPDATE public.visa_types SET is_primary = false, sort_order = 0
WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'JP');
UPDATE public.visa_types SET sort_order = 10, is_primary = true WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'JP') AND code = 'TEMPORARY_VISITOR';
UPDATE public.visa_types SET sort_order = 20, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'JP') AND code = 'STUDENT';
UPDATE public.visa_types SET sort_order = 30, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'JP') AND code = 'WORKING';
UPDATE public.visa_types SET sort_order = 40, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'JP') AND code = 'SPECIFIED_SKILLED';
UPDATE public.visa_types SET sort_order = 50, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'JP') AND code = 'SPOUSE_CHILD';
UPDATE public.visa_types SET sort_order = 60, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'JP') AND code = 'LONG_TERM_RESIDENT';
