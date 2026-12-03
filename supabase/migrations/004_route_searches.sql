-- ============================================================================
-- try-visa-info — route search tracking (re-runnable)
-- One row per completed origin -> destination search. The popular_routes view
-- aggregates these rows; no user identifiers or IP addresses are stored.
-- ============================================================================

-- ----------------------------------------------------------------------------
-- ROUTE SEARCHES — append-only event log
-- ----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS public.route_searches (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  origin_id uuid NOT NULL REFERENCES public.countries(id) ON DELETE CASCADE,
  destination_id uuid NOT NULL REFERENCES public.countries(id) ON DELETE CASCADE,
  created_at timestamptz NOT NULL DEFAULT now(),
  CONSTRAINT route_searches_origin_neq_dest CHECK (origin_id <> destination_id)
);

CREATE INDEX IF NOT EXISTS route_searches_pair_idx
  ON public.route_searches (origin_id, destination_id);

CREATE INDEX IF NOT EXISTS route_searches_created_at_idx
  ON public.route_searches (created_at DESC);

-- RLS: anyone may read the anonymous event log and add a search event.
-- There are no update or delete policies, so the log stays append-only.
ALTER TABLE public.route_searches ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Public read access on route_searches" ON public.route_searches;
CREATE POLICY "Public read access on route_searches"
  ON public.route_searches FOR SELECT TO anon, authenticated USING (true);

DROP POLICY IF EXISTS "Public insert access on route_searches" ON public.route_searches;
CREATE POLICY "Public insert access on route_searches"
  ON public.route_searches FOR INSERT TO anon, authenticated
  WITH CHECK (origin_id <> destination_id);

GRANT SELECT, INSERT ON public.route_searches TO anon, authenticated;

-- ----------------------------------------------------------------------------
-- RECORD ROUTE SEARCH — security invoker so RLS still applies.
-- Kept out of a security-definer function deliberately: the only write is an
-- insert into the append-only log, and the insert policy validates the pair.
-- ----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.record_route_search(
  p_origin_slug text,
  p_destination_slug text
)
RETURNS void
LANGUAGE sql
SECURITY INVOKER
SET search_path = public
AS $$
  INSERT INTO public.route_searches (origin_id, destination_id)
  SELECT o.id, d.id
  FROM public.countries o
  JOIN public.countries d ON d.slug = p_destination_slug
  WHERE o.slug = p_origin_slug
    AND o.id <> d.id;
$$;

REVOKE ALL ON FUNCTION public.record_route_search(text, text) FROM public;
GRANT EXECUTE ON FUNCTION public.record_route_search(text, text) TO anon, authenticated;

-- ----------------------------------------------------------------------------
-- POPULAR ROUTES — aggregated read model. security_invoker keeps the caller's
-- RLS policies in force; only routes with a real baseline requirement appear.
-- ----------------------------------------------------------------------------
DROP VIEW IF EXISTS public.popular_routes;

CREATE VIEW public.popular_routes
WITH (security_invoker = true)
AS
SELECT
  o.slug AS origin_slug,
  d.slug AS destination_slug,
  count(*)::int AS search_count,
  max(r.created_at) AS last_searched_at,
  req.status,
  req.visa_free_days,
  req.detailed,
  req.last_verified
FROM public.route_searches r
JOIN public.countries o ON o.id = r.origin_id
JOIN public.countries d ON d.id = r.destination_id
JOIN public.visa_requirements req
  ON req.origin_id = r.origin_id
 AND req.destination_id = r.destination_id
 AND req.type_code IS NULL
GROUP BY
  o.slug,
  d.slug,
  req.status,
  req.visa_free_days,
  req.detailed,
  req.last_verified;

GRANT SELECT ON public.popular_routes TO anon, authenticated;

-- Ask PostgREST to pick up the new table, view and function immediately.
NOTIFY pgrst, 'reload schema';
