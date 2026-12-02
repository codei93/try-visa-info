-- ============================================================================
-- try-visa-info — Seed data: China visa types (30_visa_types_cn.sql)
-- Visa types from China NIA / MFA (coa.gov.cn, en.nia.gov.cn)
-- Re-runnable: ON CONFLICT (destination_id, code) DO UPDATE SET
-- FK lookup via (select id from countries where iso_code = 'CN')
-- ============================================================================

INSERT INTO public.visa_types (
  destination_id, code, name, description, icon,
  stay_days_max, processing_days_min, processing_days_max,
  default_mandatory_docs, default_supporting_docs, default_steps,
  fee_amount, fee_currency, apply_url, embassy_url, source_url, last_verified
)
SELECT
  (SELECT id FROM public.countries WHERE iso_code = 'CN'),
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
  ('L',
   '{"en":"L Tourist Visa","fr":"Visa touristique L","es":"Visa de turista L","ar":"تأشيرة سياحية L"}',
   '{"en":"L category tourist visa for tourism, visiting relatives/friends, or other personal activities.","fr":"Visa touristique catégorie L pour tourisme, visite de parents/amis ou autres activités personnelles.","es":"Visa de turista categoría L para turismo, visita de familiares/amigos u otras actividades personales.","ar":"تأشيرة سياحية من الفئة L للسياحة أو زيارة الأقارب/الأصدقاء أو أنشطة شخصية أخرى."}',
   '📄', NULL, 4, 4,
   '{"en":["Valid passport (minimum 6 months validity)","Completed Chinese visa application form","Recent passport-size photograph","Previous Chinese visas (if any)","Travel itinerary","Proof of accommodation","Round-trip flight reservation"]}',
   '{"en":["Invitation letter (if visiting family or friends)","Hotel bookings","Previous travel history"]}',
   '{"en":["Check if visa-free entry applies (50 countries until Dec 31, 2026)","Complete Chinese visa application form online (coa.gov.cn)","Gather required documents","Submit application at Chinese embassy/consulate or CVASC","Pay visa fee (varies by nationality)","Wait for processing (4 business days)","Collect passport with visa"]}',
   NULL, NULL, 'https://visaforchina.cn/', NULL, 'https://www.coa.gov.cn/', NULL),

  ('M',
   '{"en":"M Business (Trade) Visa","fr":"Visa affaires (commerce) M","es":"Visa de negocios (comercio) M","ar":"تأشيرة أعمال (تجارة) M"}',
   '{"en":"M category business/trade visa for commercial and trade activities.","fr":"Visa affaires/commerce catégorie M pour activités commerciales et commerciales.","es":"Visa de negocios/comercio categoría M para actividades comerciales y comerciales.","ar":"تأشيرة أعمال/تجارة من الفئة M للأنشطة التجارية والتجارية."}',
   '💼', NULL, 4, 4,
   '{"en":["Valid passport (minimum 6 months validity)","Completed Chinese visa application form","Recent passport-size photograph","Invitation letter from Chinese trade partner","Business license of inviting company","Trade contract or agreement","Round-trip flight reservation","Proof of accommodation"]}',
   '{"en":["Business registration documents","Bank statements","Previous Chinese visas"]}',
   '{"en":["Check if visa-free entry applies (50 countries until Dec 31, 2026)","Complete Chinese visa application form online","Gather required documents including invitation letter","Submit application at Chinese embassy/consulate or CVASC","Pay visa fee (varies by nationality)","Wait for processing (4 business days)","Collect passport with visa"]}',
   NULL, NULL, 'https://visaforchina.cn/', NULL, 'https://www.coa.gov.cn/', NULL),

  ('F',
   '{"en":"F Exchange/Visit Visa","fr":"Visa visite/échange F","es":"Visa de visita/intercambio F","ar":"تأشيرة زيارة/تبادل F"}',
   '{"en":"F category visit/exchange visa for visits, exchanges, or other non-commercial activities.","fr":"Visa visite/échange catégorie F pour visites, échanges ou autres activités non commerciales.","es":"Visa de visita/intercambio categoría F para visitas, intercambios u otras actividades no comerciales.","ar":"تأشيرة زيارة/تبادل من الفئة F للزيارات أو التبادلات أو الأنشطة غير التجارية الأخرى."}',
   '📄', NULL, 4, 4,
   '{"en":["Valid passport (minimum 6 months validity)","Completed Chinese visa application form","Recent passport-size photograph","Invitation letter from Chinese organization","Proof of purpose of visit","Round-trip flight reservation","Proof of accommodation"]}',
   '{"en":["Previous Chinese visas","Travel itinerary","Proof of financial means"]}',
   '{"en":["Check if visa-free entry applies","Complete Chinese visa application form online","Gather required documents including invitation letter","Submit application at Chinese embassy/consulate or CVASC","Pay visa fee (varies by nationality)","Wait for processing (4 business days)","Collect passport with visa"]}',
   NULL, NULL, 'https://visaforchina.cn/', NULL, 'https://www.coa.gov.cn/', NULL),

  ('Z',
   '{"en":"Z Work Visa","fr":"Visa de travail Z","es":"Visa de trabajo Z","ar":"تأشيرة عمل Z"}',
   '{"en":"Z category work visa for employment in China.","fr":"Visa de travail catégorie Z pour emploi en Chine.","es":"Visa de trabajo categoría Z para empleo en China.","ar":"تأشيرة عمل من الفئة Z للعمل في الصين."}',
   '💼', NULL, 4, 4,
   '{"en":["Valid passport (minimum 6 months validity)","Completed Chinese visa application form","Recent passport-size photograph","Work permit notification letter from Chinese employer","Employment contract","Health examination report","Police clearance certificate","Round-trip flight reservation"]}',
   '{"en":["Educational/professional certificates","Previous Chinese visas","Resume/CV"]}',
   '{"en":["Chinese employer obtains work permit notification","Complete Chinese visa application form online","Gather required documents","Submit application at Chinese embassy/consulate or CVASC","Pay visa fee (varies by nationality)","Wait for processing (4 business days)","Collect passport with visa"]}',
   NULL, NULL, 'https://visaforchina.cn/', NULL, 'https://www.coa.gov.cn/', NULL),

  ('X1',
   '{"en":"X1 Long-Term Student Visa","fr":"Visa étudiant long terme X1","es":"Visa de estudiante a largo plazo X1","ar":"تأشيرة طالب طويل الأمد X1"}',
   '{"en":"X1 category student visa for study in China longer than 180 days.","fr":"Visa étudiant catégorie X1 pour études en Chine de plus de 180 jours.","es":"Visa de estudiante categoría X1 para estudiar en China por más de 180 días.","ar":"تأشيرة طالب من الفئة X1 للدراسة في الصين لأكثر من 180 يومًا."}',
   '📄', NULL, 4, 4,
   '{"en":["Valid passport (minimum 6 months validity)","Completed Chinese visa application form","Recent passport-size photograph","Admission notice from Chinese university","JW201 or JW202 form","Physical examination record for foreigner","Proof of financial support","Round-trip flight reservation"]}',
   '{"en":["Academic transcripts","Proof of language proficiency","Previous Chinese visas"]}',
   '{"en":["Get admission from Chinese university","University issues JW201/JW202 form","Complete Chinese visa application form online","Gather required documents","Submit application at Chinese embassy/consulate or CVASC","Pay visa fee (varies by nationality)","Wait for processing (4 business days)","Collect passport with visa"]}',
   NULL, NULL, 'https://visaforchina.cn/', NULL, 'https://www.coa.gov.cn/', NULL),

  ('X2',
   '{"en":"X2 Short-Term Student Visa","fr":"Visa étudiant court terme X2","es":"Visa de estudiante a corto plazo X2","ar":"تأشيرة طالب قصير الأمد X2"}',
   '{"en":"X2 category student visa for study in China up to 180 days.","fr":"Visa étudiant catégorie X2 pour études en Chine jusqu’à 180 jours.","es":"Visa de estudiante categoría X2 para estudiar en China hasta 180 días.","ar":"تأشيرة طالب من الفئة X2 للدراسة في الصين لمدة تصل إلى 180 يومًا."}',
   '📄', NULL, 4, 4,
   '{"en":["Valid passport (minimum 6 months validity)","Completed Chinese visa application form","Recent passport-size photograph","Admission notice from Chinese school","Proof of purpose of study","Round-trip flight reservation","Proof of accommodation"]}',
   '{"en":["Proof of financial support","Previous Chinese visas"]}',
   '{"en":["Get admission from Chinese school","Complete Chinese visa application form online","Gather required documents","Submit application at Chinese embassy/consulate or CVASC","Pay visa fee (varies by nationality)","Wait for processing (4 business days)","Collect passport with visa"]}',
   NULL, NULL, 'https://visaforchina.cn/', NULL, 'https://www.coa.gov.cn/', NULL),

  ('Q1',
   '{"en":"Q1 Long-Term Family Reunion Visa","fr":"Visa réunion familiale long terme Q1","es":"Visa de reunión familiar a largo plazo Q1","ar":"تأشيرة لم شمل العائلة طويل الأمد Q1"}',
   '{"en":"Q1 category family reunion visa for family members of Chinese citizens/foreigners with permanent residence, stay over 180 days.","fr":"Visa de réunion familiale catégorie Q1 pour membres de famille de citoyens chinois/étrangers ayant résidence permanente, séjour de plus de 180 jours.","es":"Visa de reunión familiar categoría Q1 para familiares de ciudadanos chinos/extraños con residencia permanente, estancia de más de 180 días.","ar":"تأشيرة لم شمل العائلة من الفئة Q1 لأفراد أسرة مواطن صيني/أجنبي لديه إقامة دائمة، إقامة لأكثر من 180 يومًا."}',
   '👨‍👩‍👧', NULL, 4, 4,
   '{"en":["Valid passport (minimum 6 months validity)","Completed Chinese visa application form","Recent passport-size photograph","Invitation letter from Chinese relative","Proof of family relationship (marriage/birth certificate)","Copy of relative’s Chinese ID or permanent residence permit","Round-trip flight reservation","Proof of accommodation"]}',
   '{"en":["Previous Chinese visas","Travel itinerary","Proof of financial means"]}',
   '{"en":["Chinese relative issues invitation letter","Complete Chinese visa application form online","Gather required documents","Submit application at Chinese embassy/consulate or CVASC","Pay visa fee (varies by nationality)","Wait for processing (4 business days)","Collect passport with visa"]}',
   NULL, NULL, 'https://visaforchina.cn/', NULL, 'https://www.coa.gov.cn/', NULL),

  ('Q2',
   '{"en":"Q2 Short-Term Family Reunion Visa","fr":"Visa réunion familiale court terme Q2","es":"Visa de reunión familiar a corto plazo Q2","ar":"تأشيرة لم شمل العائلة قصير الأمد Q2"}',
   '{"en":"Q2 category family reunion visa for family members of Chinese citizens/foreigners with permanent residence, stay up to 180 days.","fr":"Visa de réunion familiale catégorie Q2 pour membres de famille de citoyens chinois/étrangers ayant résidence permanente, séjour jusqu’à 180 jours.","es":"Visa de reunión familiar categoría Q2 para familiares de ciudadanos chinos/extraños con residencia permanente, estancia hasta 180 días.","ar":"تأشيرة لم شمل العائلة من الفئة Q2 لأفراد أسرة مواطن صيني/أجنبي لديه إقامة دائمة، إقامة لمدة تصل إلى 180 يومًا."}',
   '👨‍👩‍👧', NULL, 4, 4,
   '{"en":["Valid passport (minimum 6 months validity)","Completed Chinese visa application form","Recent passport-size photograph","Invitation letter from Chinese relative","Proof of family relationship (marriage/birth certificate)","Copy of relative’s Chinese ID or permanent residence permit","Round-trip flight reservation","Proof of accommodation"]}',
   '{"en":["Previous Chinese visas","Travel itinerary","Proof of financial means"]}',
   '{"en":["Chinese relative issues invitation letter","Complete Chinese visa application form online","Gather required documents","Submit application at Chinese embassy/consulate or CVASC","Pay visa fee (varies by nationality)","Wait for processing (4 business days)","Collect passport with visa"]}',
   NULL, NULL, 'https://visaforchina.cn/', NULL, 'https://www.coa.gov.cn/', NULL),

  ('S1',
   '{"en":"S1 Long-Term Private Visit Visa","fr":"Visa visite privée long terme S1","es":"Visa de visita privada a largo plazo S1","ar":"تأشيرة زيارة خاصة طويل الأمد S1"}',
   '{"en":"S1 category private visit visa for persons going to China to visit foreigners working/studying in China or for other private matters, stay over 180 days.","fr":"Visa de visite privée catégorie S1 pour personnes se rendant en Chine pour rendre visite à étrangers travaillant/étudiant en Chine ou pour autres questions privées, séjour de plus de 180 jours.","es":"Visa de visita privada categoría S1 para personas que van a China a visitar extranjeros que trabajan/estudian en China o para otros asuntos privados, estancia de más de 180 días.","ar":"تأشيرة زيارة خاصة من الفئة S1 للأشخاص الذين Goes إلى الصين لزيارة أجانب يعملون/يدرسون في الصين أو لأسباب شخصية أخرى، إقامة لأكثر من 180 يومًا."}',
   '📄', NULL, 4, 4,
   '{"en":["Valid passport (minimum 6 months validity)","Completed Chinese visa application form","Recent passport-size photograph","Invitation letter from foreigner working/studying in China","Proof of relationship to inviter","Copy of inviter’s Chinese work/residence permit","Round-trip flight reservation","Proof of accommodation"]}',
   '{"en":["Previous Chinese visas","Travel itinerary","Proof of financial means"]}',
   '{"en":["Foreigner in China issues invitation letter","Complete Chinese visa application form online","Gather required documents","Submit application at Chinese embassy/consulate or CVASC","Pay visa fee (varies by nationality)","Wait for processing (4 business days)","Collect passport with visa"]}',
   NULL, NULL, 'https://visaforchina.cn/', NULL, 'https://www.coa.gov.cn/', NULL),

  ('S2',
   '{"en":"S2 Short-Term Private Visit Visa","fr":"Visa visite privée court terme S2","es":"Visa de visita privada a corto plazo S2","ar":"تأشيرة زيارة خاصة قصير الأمد S2"}',
   '{"en":"S2 category private visit visa for persons going to China to visit foreigners working/studying in China or for other private matters, stay up to 180 days.","fr":"Visa de visite privée catégorie S2 pour personnes se rendant en Chine pour rendre visite à étrangers travaillant/étudiant en Chine ou pour autres questions privées, séjour jusqu’à 180 jours.","es":"Visa de visita privada categoría S2 para personas que van a China a visitar extranjeros que trabajan/estudian en China o para otros asuntos privados, estancia hasta 180 días.","ar":"تأشيرة زيارة خاصة من الفئة S2 للأشخاص الذين يذهبون إلى الصين لزيارة أجانب يعملون/يدرسون في الصين أو لأسباب شخصية أخرى، إقامة لمدة تصل إلى 180 يومًا."}',
   '📄', NULL, 4, 4,
   '{"en":["Valid passport (minimum 6 months validity)","Completed Chinese visa application form","Recent passport-size photograph","Invitation letter from foreigner working/studying in China","Proof of relationship to inviter","Copy of inviter’s Chinese work/residence permit","Round-trip flight reservation","Proof of accommodation"]}',
   '{"en":["Previous Chinese visas","Travel itinerary","Proof of financial means"]}',
   '{"en":["Foreigner in China issues invitation letter","Complete Chinese visa application form online","Gather required documents","Submit application at Chinese embassy/consulate or CVASC","Pay visa fee (varies by nationality)","Wait for processing (4 business days)","Collect passport with visa"]}',
   NULL, NULL, 'https://visaforchina.cn/', NULL, 'https://www.coa.gov.cn/', NULL),

  ('G',
   '{"en":"G Transit Visa","fr":"Visa de transit G","es":"Visa de tránsito G","ar":"تأشيرة عبور G"}',
   '{"en":"G category transit visa for transit through China.","fr":"Visa de transit catégorie G pour transit via la Chine.","es":"Visa de tránsito categoría G para tránsito por China.","ar":"تأشيرة عبور من الفئة G للعبور عبر الصين."}',
   '🚢', NULL, 4, 4,
   '{"en":["Valid passport (minimum 6 months validity)","Completed Chinese visa application form","Recent passport-size photograph","Confirmed onward flight ticket to third country/region","Visa for final destination (if required)"]}',
   '{"en":["Previous Chinese visas","Travel itinerary"]}',
   '{"en":["Complete Chinese visa application form online","Gather required documents","Submit application at Chinese embassy/consulate or CVASC","Pay visa fee (varies by nationality)","Wait for processing (4 business days)","Collect passport with visa"]}',
   NULL, NULL, 'https://visaforchina.cn/', NULL, 'https://www.coa.gov.cn/', NULL),

  ('C',
   '{"en":"C Crew Visa","fr":"Visa d’équipage C","es":"Visa de tripulación C","ar":"تأشيرة طاقمcrew C"}',
   '{"en":"C category crew visa for crew members on international trains, aircraft, ships, or motor vehicles.","fr":"Visa d’équipage catégorie C pour membres d’équipage sur trains, avions, navires ou véhicules à moteur internationaux.","es":"Visa de tripulación categoría C para miembros de tripulación en trenes, aviones, barcos o vehículos de motor internacionales.","ar":"تأشيرة طاقم من الفئة C لأفراد طاقم القطارات والطائرات والسفن أو المركبات الآلية الدولية."}',
   '🚢', NULL, 4, 4,
   '{"en":["Valid passport (minimum 6 months validity)","Completed Chinese visa application form","Recent passport-size photograph","Letter from transport company","Crew member ID or license","Proof of itinerary","Round-trip flight/reservation"]}',
   '{"en":["Previous Chinese visas","Travel itinerary"]}',
   '{"en":["Transport company issues invitation/letter","Complete Chinese visa application form online","Gather required documents","Submit application at Chinese embassy/consulate or CVASC","Pay visa fee (varies by nationality)","Wait for processing (4 business days)","Collect passport with visa"]}',
   NULL, NULL, 'https://visaforchina.cn/', NULL, 'https://www.coa.gov.cn/', NULL),

  ('D',
   '{"en":"D Permanent Residence Visa","fr":"Visa de résidence permanente D","es":"Visa de residencia permanente D","ar":"تأشيرة إقامة دائمة D"}',
   '{"en":"D category permanent residence visa for persons approved to settle in China permanently.","fr":"Visa de résidence permanente catégorie D pour personnes autorisées à s’installer en Chine de façon permanente.","es":"Visa de residencia permanente categoría D para personas autorizadas a establecerse en China de forma permanente.","ar":"تأشيرة إقامة دائمة من الفئة D للأشخاص الذين تم approvalهم للإقامة الدائمة في الصين."}',
   '📄', NULL, 4, 4,
   '{"en":["Valid passport (minimum 6 months validity)","Completed Chinese visa application form","Recent passport-size photograph","Approval document for permanent residence from Chinese authorities","Medical examination report","Proof of qualification for permanent residence","Round-trip flight reservation"]}',
   '{"en":["Previous Chinese visas","Travel itinerary","Proof of financial means"]}',
   '{"en":["Obtain approval for permanent residence from Chinese authorities","Complete Chinese visa application form online","Gather required documents","Submit application at Chinese embassy/consulate or CVASC","Pay visa fee (varies by nationality)","Wait for processing (4 business days)","Collect passport with visa"]}',
   NULL, NULL, 'https://visaforchina.cn/', NULL, 'https://www.coa.gov.cn/', NULL)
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
-- Display order + primary template for CN (migration 003).
-- Re-runnable: clear then assign so the partial unique index holds.
UPDATE public.visa_types SET is_primary = false, sort_order = 0
WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CN');
UPDATE public.visa_types SET sort_order = 10, is_primary = true WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CN') AND code = 'L';
UPDATE public.visa_types SET sort_order = 20, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CN') AND code = 'M';
UPDATE public.visa_types SET sort_order = 30, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CN') AND code = 'F';
UPDATE public.visa_types SET sort_order = 40, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CN') AND code = 'Q1';
UPDATE public.visa_types SET sort_order = 50, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CN') AND code = 'Q2';
UPDATE public.visa_types SET sort_order = 60, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CN') AND code = 'S1';
UPDATE public.visa_types SET sort_order = 70, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CN') AND code = 'S2';
UPDATE public.visa_types SET sort_order = 80, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CN') AND code = 'Z';
UPDATE public.visa_types SET sort_order = 90, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CN') AND code = 'X1';
UPDATE public.visa_types SET sort_order = 100, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CN') AND code = 'X2';
UPDATE public.visa_types SET sort_order = 110, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CN') AND code = 'G';
UPDATE public.visa_types SET sort_order = 120, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CN') AND code = 'C';
UPDATE public.visa_types SET sort_order = 130, is_primary = false WHERE destination_id = (SELECT id FROM public.countries WHERE iso_code = 'CN') AND code = 'D';
