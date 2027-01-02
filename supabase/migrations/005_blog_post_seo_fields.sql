-- ============================================================================
-- visaviewing — SEO fields for bot-published blog posts (005)
-- Posts pushed by the seo-bot carry keyword tracking, a meta description,
-- a TL;DR (used to derive the excerpt), and structured FAQs.
-- Language-specific SEO content lives on the locale row; keyword tracking
-- stays on the post row. Existing rows keep safe empty defaults.
-- Safe to run more than once.
-- ============================================================================

-- Post-level tracking shared across translations.
ALTER TABLE public.blog_posts
  ADD COLUMN IF NOT EXISTS keyword text,
  ADD COLUMN IF NOT EXISTS secondary_keywords text[] NOT NULL DEFAULT '{}';

-- Locale-specific SEO content (mirrors title/excerpt/content placement).
ALTER TABLE public.blog_post_translations
  ADD COLUMN IF NOT EXISTS meta_description text,
  ADD COLUMN IF NOT EXISTS tldr text,
  ADD COLUMN IF NOT EXISTS faqs jsonb NOT NULL DEFAULT '[]'::jsonb;

-- FAQ payloads are always a JSON array of {question, answer} objects.
ALTER TABLE public.blog_post_translations
  DROP CONSTRAINT IF EXISTS blog_post_translations_faqs_is_array;
ALTER TABLE public.blog_post_translations
  ADD CONSTRAINT blog_post_translations_faqs_is_array CHECK (jsonb_typeof(faqs) = 'array');

-- Ask PostgREST to pick up the new columns immediately.
NOTIFY pgrst, 'reload schema';
