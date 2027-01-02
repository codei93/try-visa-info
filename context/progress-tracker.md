# Progress Tracker

Update this file after every completed feature. Any AI agent reading this should immediately know what is done, what is in progress, and what is next.

---

## Current Status

**Phase:** Migration from Vite/TanStack Start to Next.js 16 — **complete**

**Workstream:** Supabase integration + route restructure + seed data + template + override — **complete**

**Last completed:** server-paginated `/blog` (DutyPricing pattern). Added `POSTS_PER_PAGE = 6`, list-only `BLOG_LIST_SELECT`, and `getBlogPostsPage(locale, page)` in `src/lib/data.ts` using PostgREST `.range(from, to)` + `{ count: "exact" }`, ordered by `blog_posts.date` via `referencedTable`, wrapped in `unstable_cache` (tag `"blog"`, revalidate 3600). Handles PostgREST `PGRST103` (offset past end) as an empty page with a head-count fallback. Added the TanStack Query layer (`src/lib/query/get-query-client.ts`, `src/lib/query/keys.ts`, `src/lib/queries/fetchers.ts`, `src/lib/queries/hooks.ts`), `GET /api/posts?locale=&page=`, updated `QueryProvider` to use `getQueryClient()`, and rewired `src/app/[locale]/blog/page.tsx` to `prefetchQuery` + `HydrationBoundary`. `BlogListPageContent` now reads `usePublishedPostsPage(locale, page)` with loading/error/empty states and a URL-driven numbered pager (ellipsis, `rel=prev/next`, `aria-current`, page-1 canonical URL). Added `blog.loading/loadError/empty/pageOf` in en/fr/es/ar. `POST /api/blog-posts` also calls `revalidateTag("blog", {})`. Verified `tsc --noEmit`, targeted eslint, and curl of `/api/posts` (page 1, out-of-range page 2, bad locale/page fallback) and `/en/blog` (card + empty states).

**Previous (blog Markdown rendering):** `BlogPostPageContent` now renders each content block with `react-markdown` + `remark-gfm` instead of only special-casing `## ` headings. Quick Answer blockquotes become styled callouts, inline links become anchors (external links open in a new tab), and bullet/ordered lists, bold/italic, code, tables and horizontal rules render properly with semantic tokens. Headings are excluded from the mid-article ad counter. Verified with `tsc --noEmit`, eslint, and curl of the Nigeria→USA guide (no raw Markdown markers in the rendered HTML).

**Previous (seo-bot publish endpoint + SEO blog fields):** seo-bot publish endpoint + SEO blog fields. Added migration `005_blog_post_seo_fields.sql` (`keyword`, `secondary_keywords` on `blog_posts`; locale-specific `meta_description`, `tldr`, `faqs` jsonb array with array check on `blog_post_translations`), applied it to the linked `visaviewing` project, and verified the resulting columns and constraints. `src/lib/supabase/admin.ts` provides the server-only service_role client; `POST /api/blog-posts` (`src/app/api/blog-posts/route.ts`) handles zod validation, fail-closed 503 when `VISAVIEWING_API_TOKEN`/service key is missing, timing-safe bearer compare, 409 duplicate English slug, origin/destination slug → country lookup, post + English translation insert with rollback, cover fallback, and blog path revalidation. `src/types/database.ts` updated with `BlogFaq` and the split row fields. `npx tsc --noEmit` and targeted eslint pass.

**Previous (popular routes):** Home-page "Popular routes" is now driven by real searches. `SearchWidget` records complete origin→destination searches through a server action; the anon-safe `record_route_search` invoker RPC appends to `route_searches`, and the `popular_routes` view aggregates counts after an inner join to baseline requirements. `getPopularRoutes()` returns the top 12 with `search_count >= 3`, ordered by count then recency, and the home section is hidden entirely until at least one route qualifies. Tracking failures never block navigation. Home cards and the result page now share `VISA_STATUS_TONE` from `src/lib/visa-status.ts`. Migration `004_route_searches.sql` applied live.

**Previous (mobile hardening):** Mobile hardening for the result page: the visa-type rail is taller, the active chip is a filled `bg-primary` pill with a shadow, and Embla auto-scrolls it fully into view (`inViewThreshold: 1`). Fixed horizontal overflow with `min-w-0` grid children, wrapping tables/copy, a full-width mobile CTA, desktop-only sidebar ads, and a navbar whose logo scales down and hides the locale code below `sm`. The rail still uses the shadcn Embla `Carousel` nested inside `TabsList` (native drag/swipe, no scrollbar, RTL-aware). The Apply/Embassy actions are now taller (`min-h-12`) full-width mobile CTAs with circular icon discs, wrapping localized labels, and a subtle `active:scale` press effect. Selecting a type swaps the overview/checklist/steps/fees/apply content via `mergeVisaType()` in `src/lib/hydrate.ts`. Removed the duplicate "All {country} visa types" grid, put a `result-types` AdBanner in its place, and added a "Visa types: {country} →" outline button linking to `/visa-types/[country]`. `tsc`, eslint and `npm run build` pass.

**Previous (seed refactor):** Refactored the seed layer into one pair of files per destination (`NN_visa_types_XX.sql` + `NN_visa_requirements_XX.sql`) plus `00_reset_visa_data.sql`. Added migration `003_visa_types_sort_order.sql` (`sort_order`, `is_primary`, unique primary per destination) and updated `src/lib/data.ts` to order types by `sort_order` and prefer the primary template for baseline (`type_code IS NULL`) rows instead of alphabetical code. Expanded US templates to the requested nonimmigrant + immigrant categories (B1/B2, F-1, H-1B, H-2A, H-2B, J-1, C-1/D, IR, F, EB-1..3, DV) and corrected H/L/O/R fees to $205 and TN-era $160→$185 (TN now removed from the US set). Split the 329-row requirement matrix verbatim into 11 destination files (28–31 rows each). Fixed China's hardcoded `'CNY'` to use `d.fee_currency`. Applied migration 003 and all seed files to the linked Supabase project (`visaviewing`): verified 71 visa_types and 329 visa_requirements, exactly one primary per destination, and US fees (B1/B2 185, H-1B 205, DV 330).

**Previous:** Integrated Supabase as the dynamic data layer with multilingual support (en/fr/es/ar), structured values, template + override model. Migration `supabase/migrations/001_initial_schema.sql` rewritten. Seed files created: `01_countries.sql` (32), `02_visa_types.sql` (12), `03_visa_requirements.sql` (329 baseline + 48 detailed). Build passes (39 static pages). Route changed from `/[origin]/[destination]` to `/[origin]-to-[destination]` and back to `/[origin]/[destination]`.

---

## Feature Plan

| # | Feature | Phase | Status |
|---|---------|-------|--------|
| 1 | Project setup (Next.js 16, Tailwind v4, shadcn/ui, TanStack Query) | Phase 1 | done |
| 2 | Remove Vite/TanStack Start/Lovable dependencies | Phase 1 | done |
| 3 | Create App Router pages (all 9 routes) | Phase 1 | done |
| 4 | Replace `@tanstack/react-router` with `next/link` | Phase 1 | done |
| 5 | Add `'use client'` directives where needed | Phase 1 | done |
| 6 | Update `SITE_URL` to `NEXT_PUBLIC_SITE_URL` env var | Phase 1 | done |
| 7 | Context files rewrite (AGENTS.md + 9 context files) | Phase 2 | done |
| 8 | Supabase integration — `@supabase/supabase-js` + `@supabase/ssr`, server client, migration SQL, RLS | Phase 3 | done |
| 9 | Multilingual schema — locale-keyed jsonb, blog_post_translations, structured values | Phase 3 | done |
| 10 | Data layer migration — `src/lib/data.ts` hardcoded arrays → async Supabase functions + hydration helpers | Phase 3 | done |
| 11 | Route restructure — `/[origin]/[destination]` → `/[origin]-to-[destination]` → `/[origin]/[destination]` (catch-all `[...slug]` failed with hyphenated slugs) | Phase 3 | done |
| 12 | Update all pages (homepage, visa-types, blog, sitemap) for async data + localized helpers | Phase 3 | done |
| 13 | Seed data — `supabase/seed/01_countries.sql` (32), `02_visa_types.sql` (12), `03_visa_requirements.sql` (329) | Phase 3 | done |
| 14 | Visa type templates — default docs/steps/fees for all 12 visa types in 4 languages | Phase 3 | done |
| 15 | Pair-specific overrides — China nationality fees, Saudi eVisa, Mexico→USA (48 detailed rows) | Phase 3 | done |
| 16 | Data layer override fallback — `getRequirement` resolves NULL columns to visa_types defaults | Phase 3 | done |
| 17 | Refactor: Move `_client.tsx` files to `src/components/` — HomePageContent, VisaTypesPageContent, ContactFormContent, VisaResultPageContent created | Phase 3 | done |
| 17 | Lint pass — fix errors in source files | Phase 3 | pending (pre-existing only) |
| 18 | UI tokens verification against `src/styles.css` | Phase 4 | pending |
| 19 | Component registry updates | Phase 4 | pending |
| 20 | Final build/dev verification | Phase 5 | done |
| 21 | Seed refactor — one `visa_types_XX.sql` + `visa_requirements_XX.sql` pair per destination + `00_reset_visa_data.sql` | Phase 3 | done |
| 22 | Migration `003_visa_types_sort_order.sql` + `data.ts` ordering/primary fallback | Phase 3 | done |
| 23 | US templates expanded to nonimmigrant + immigrant categories; H/L/O/R fee $205; China currency fix | Phase 3 | done |
| 24 | Split 329 baseline requirement rows into 11 per-destination files (28–31 each) | Phase 3 | done |
| 25 | Result page — unified horizontal `Tabs` visa-type rail driving requirement content via `mergeVisaType()`; removed duplicate type grid | Phase 3 | done |
| 26 | Result page — "Visa types: {country} →" outline button + `result-types` AdBanner in the removed grid's place | Phase 3 | done |
| 27 | Result page — visa-type rail moved to Embla `Carousel` inside `TabsList`: native drag/swipe, no scrollbar, RTL-aware, active chip auto-scrolled into view | Phase 3 | done |
| 28 | Result page — mobile hardening: taller/filled-primary active chip (no clipping), full active-chip reveal, `min-w-0` grid, wrapping tables/copy, full-width mobile CTA, desktop-only sidebar ads, responsive navbar logo/language switch | Phase 3 | done |
| 29 | Result page — mobile CTA buttons: `min-h-12`, icon discs, wrapping labels, full-width stack, tactile press feedback | Phase 3 | done |
| 30 | Home page — search-driven popular routes: append-only `route_searches` log, `popular_routes` aggregate view, `>= 3` threshold, top 12, hidden until data qualifies | Phase 3 | done |
| 31 | Search tracking — `SearchWidget` → server action → invoker RPC, locale home revalidation, shared `VISA_STATUS_TONE` | Phase 3 | done |
| 32 | Navbar — locale-aware active state for Home/Blog/About/Contact with `aria-current`, nested Blog routes, mobile active styling | Phase 3 | done |
| 33 | seo-bot publish endpoint — migration `005_blog_post_seo_fields.sql` applied, server-only admin client, `POST /api/blog-posts` with bearer auth/zod/409 duplicate/rollback | Phase 3 | done |
| 34 | Blog Markdown rendering — `react-markdown` + `remark-gfm`, Quick Answer callout, links/lists/code/tables, ad counter excludes headings | Phase 3 | done |
| 35 | Server-paginated `/blog` — Postgres `.range` + exact count, `unstable_cache` tag `blog`, `GET /api/posts`, TanStack Query prefetch/HydrationBoundary, `usePublishedPostsPage`, numbered URL pager, `revalidateTag("blog")` on publish | Phase 3 | done |

---

## Context Rewrite Status

| File | Source in AGENTS.md | Status |
|---|---|---|
| `AGENTS.md` | Master instructions + skill list | done |
| `context/project-overview.md` | Project overview, stack, structure, pages, flows | done |
| `context/architecture.md` | App Router structure, data flow, server/client boundaries | done |
| `context/ui-tokens.md` | Design tokens from `src/styles.css` | done |
| `context/ui-rules.md` | UI build rules, layout, navbar, cards, typography, buttons, forms | done |
| `context/ui-registry.md` | Component inventory, page route map, shared components | done |
| `context/code-standards.md` | Code comment rules, TypeScript rules, styling rules, approved packages | done |
| `context/library-docs.md` | Per-library patterns (Next.js, Tailwind v4, shadcn, TanStack Query, i18n, lucide, sonner, env vars) | done |
| `context/build-plan.md` | Build phases, feature plan | done |
| `context/progress-tracker.md` | This file | done |

---

## Verification

```bash
npm run build
npm run lint
npm run dev      # verify on http://localhost:3000
```

All pages must build without errors. `next.config.ts` does **not** silence TypeScript or ESLint — fix issues at the source, do not flip `ignoreBuildErrors`.
