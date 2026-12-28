-- ============================================================================
-- try-visa-info — SEO fields for bot-published blog posts (005)
-- Posts pushed by the seo-bot carry keyword tracking, a meta description and
-- TL;DR (used to derive the excerpt), and structured FAQs. Existing rows keep
-- safe empty defaults. Safe to run more than once.
-- ============================================================================

ALTER TABLE public.blog_posts
  ADD COLUMN IF NOT EXISTS meta_description text,
  ADD COLUMN IF NOT EXISTS tldr text,
  ADD COLUMN IF NOT EXISTS faqs jsonb NOT NULL DEFAULT '[]'::jsonb,
  ADD COLUMN IF NOT EXISTS keyword text,
  ADD COLUMN IF NOT EXISTS secondary_keywords text[] NOT NULL DEFAULT '{}';

-- FAQ payloads are always a JSON array of {question, answer} objects.
ALTER TABLE public.blog_posts
  DROP CONSTRAINT IF EXISTS blog_posts_faqs_is_array;
ALTER TABLE public.blog_posts
  ADD CONSTRAINT blog_posts_faqs_is_array CHECK (jsonb_typeof(faqs) = 'array');

-- Ask PostgREST to pick up the new columns immediately.
NOTIFY pgrst, 'reload schema';
