# UI Registry

Living document. Updated after every component is built. Read this before building any new component — match existing patterns exactly before inventing new ones.

---

## How to Use

Before building any component:

1. Check if a similar component already exists here
2. If yes — match its exact classes
3. If no — build it following `ui-rules.md` and `ui-tokens.md`, then add it here after building

After building any component — update this file with the component name, file path, and exact classes used.

---

## Design System Entry Points

| What | File |
|---|---|
| All tokens, `@theme`, custom utilities | `src/styles.css` |
| Token reference | `context/ui-tokens.md` |
| Usage rules | `context/ui-rules.md` |
| Layout wrapper | `src/components/site/Layout.tsx` |
| `cn()` helper | `src/lib/utils.ts` |

---

## shadcn UI Components

All public UI uses shadcn/ui components. Install via CLI:

```bash
npx shadcn@latest add <component>
```

| Component | File |
|---|---|
| `alert` | `src/components/ui/alert.tsx` |
| `alert-dialog` | `src/components/ui/alert-dialog.tsx` |
| `avatar` | `src/components/ui/avatar.tsx` |
| `badge` | `src/components/ui/badge.tsx` |
| `button` | `src/components/ui/button.tsx` |
| `card` | `src/components/ui/card.tsx` |
| `checkbox` | `src/components/ui/checkbox.tsx` |
| `collapsible` | `src/components/ui/collapsible.tsx` |
| `context-menu` | `src/components/ui/context-menu.tsx` |
| `dialog` | `src/components/ui/dialog.tsx` |
| `dropdown-menu` | `src/components/ui/dropdown-menu.tsx` |
| `empty` | `src/components/ui/empty.tsx` |
| `field` | `src/components/ui/field.tsx` |
| `hover-card` | `src/components/ui/hover-card.tsx` |
| `input` | `src/components/ui/input.tsx` |
| `input-otp` | `src/components/ui/input-otp.tsx` |
| `label` | `src/components/ui/label.tsx` |
| `menubar` | `src/components/ui/menubar.tsx` |
| `navigation-menu` | `src/components/ui/navigation-menu.tsx` |
| `pagination` | `src/components/ui/pagination.tsx` |
| `popover` | `src/components/ui/popover.tsx` |
| `progress` | `src/components/ui/progress.tsx` |
| `radio-group` | `src/components/ui/radio-group.tsx` |
| `scroll-area` | `src/components/ui/scroll-area.tsx` |
| `select` | `src/components/ui/select.tsx` |
| `separator` | `src/components/ui/separator.tsx` |
| `sheet` | `src/components/ui/sheet.tsx` |
| `skeleton` | `src/components/ui/skeleton.tsx` |
| `slider` | `src/components/ui/slider.tsx` |
| `switch` | `src/components/ui/switch.tsx` |
| `tabs` | `src/components/ui/tabs.tsx` |
| `textarea` | `src/components/ui/textarea.tsx` |
| `tooltip` | `src/components/ui/tooltip.tsx` |
| `toggle` | `src/components/ui/toggle.tsx` |
| `toggle-group` | `src/components/ui/toggle-group.tsx` |

**Import form:** `import { Button } from "@/components/ui/button"`

**Rules:**
- Always install via `npx shadcn@latest add` — never copy-paste component source.
- Check `src/components/ui/` before installing — don't re-add existing components.
- Pipe `printf 'n\n' |` into the CLI so overwrite prompts don't hang.
- Don't install components that pull a new dependency without approval (`chart`, `calendar`, `sonner`, `command`, `input-otp`).
- Use `cn()` for conditional/merged classes — never template literal ternaries in `className`.
- This project uses shadcn/ui with Radix primitives.

---

## Shared App Components

| Component | File | Notes |
|---|---|---|
| Layout | `src/components/site/Layout.tsx` | Canonical public wrapper: `Navbar` (sticky top), `<main>` content, `Footer`. Exports `Navbar`, `Footer`, `Disclaimer`, `Breadcrumbs`, `Logo`. |
| Navbar | `src/components/site/Layout.tsx` | Sticky dark navbar with logo, nav links, LanguageSwitcher, ThemeToggle, mobile hamburger. Active links use locale-aware `usePathname()` matching (`text-primary`, `aria-current="page"`; mobile adds `bg-muted`). Logo scales `120px → 160px → 200px`; the locale code collapses to a globe icon below `sm` so the bar never overflows on small phones. |
| Footer | `src/components/site/Layout.tsx` | Footer with logo, tagline, nav links, privacy link, disclaimer, copyright. |
| Disclaimer | `src/components/site/Layout.tsx` | Warning-style disclaimer card with AlertTriangle icon. |
| Breadcrumbs | `src/components/site/Layout.tsx` | Breadcrumb navigation with links and separators. |
| SearchWidget | `src/components/site/SearchWidget.tsx` | Origin/destination country search with Select dropdowns and navigation. |
| Ads | `src/components/site/Ads.tsx` | `AdBanner` (leaderboard/rectangle placeholders) and `AdSidebar`. AdSense placeholders, not live. |
| BlogCard | `src/components/site/BlogCard.tsx` | Blog post card with image, tags, title, excerpt, date, read time. |
| QueryProvider | `src/components/providers/query-provider.tsx` | TanStack Query `QueryClientProvider` wrapper. Mounted once in root layout. |
| HomePageContent | `src/components/home/HomePageContent.tsx` | Homepage client component: hero, SearchWidget, popular routes, why-us section. Popular routes are prop-driven from `getPopularRoutes()` (`PopularRoute[]`), show status/visa-free/verified details, and the section is hidden entirely when no route has at least 3 searches. |
| VisaTypesPageContent | `src/components/visa/VisaTypesPageContent.tsx` | Visa types page client component: displays visa types for a destination country with SearchWidget. |
| VisaResultPageContent | `src/components/visa/VisaResultPageContent.tsx` | Visa result page client component. Renders the destination's visa types as a shadcn `Carousel` (Embla) nested inside `TabsList` — swipe/drag on touch and mouse, keyboard via Tabs, no native scrollbar, RTL-aware (`direction`). The rail has a comfortable tap height and the active chip is a filled `bg-primary` pill with a shadow; Embla auto-scrolls any clipped active chip fully into view (`inViewThreshold: 1`). Selecting a tab swaps the overview/checklist/steps/fees/apply blocks via `mergeVisaType()`. Mobile details: grid children use `min-w-0`, long copy/tables wrap (`table-fixed`), the "Visa types: {country} →" button is full-width below `sm`, and sidebar ads are desktop-only (`hidden lg:block`). The Apply/Embassy CTAs are `min-h-12` tap targets stacked full-width on mobile, with circular icon discs, wrapping localized labels, and an `active:scale` press effect. Includes a `result-types` rectangle `AdBanner` where the old grid card was. |
| ContactFormContent | `src/components/contact/ContactFormContent.tsx` | Contact form client component: contact form with name, email, subject, message fields. |
| BlogPostPageContent | `src/components/blog/BlogPostPageContent.tsx` | Blog post client component: header/meta, Markdown body rendered with `react-markdown` + `remark-gfm` (styled headings, `blockquote` callout for Quick Answer, links, lists, code, tables using semantic tokens), mid-article ad after the 3rd non-heading block, disclaimer, related cards. |
| BlogListPageContent | `src/components/blog/BlogListPageContent.tsx` | Blog index client component: reads `usePublishedPostsPage(locale, page)` from the server-prefetched query cache, shows loading/error/empty states, 3-col `BlogCard` grid with middle ad, and a URL-driven numbered pager (`?page=N`, ellipsis via `pageWindow`, `rel=prev/next`, `aria-current`, page 1 canonical omits `?page`). |

---

## shadcn Rules

- Always install shadcn components via `npx shadcn@latest add <name>` — never copy-paste from docs.
- Use `cn()` for conditional/merged classes — never template literal ternaries in `className`.
- Use `gap-*` for spacing — never `space-x-*` / `space-y-*`.
- Use `size-*` when width and height are equal — never `w-10 h-10`.
- Use `truncate` shorthand — never `overflow-hidden text-ellipsis whitespace-nowrap`.
- Use semantic colors (`bg-primary`, `text-muted-foreground`) — never raw Tailwind colors.
- Use built-in variants first (`variant="outline"`, `size="sm"`) — never override component colors manually.

---

## Supabase Client Layer

| File | Purpose |
|------|---------|
| `src/lib/supabase/server.ts` | Server Supabase client using the `NEXT_PUBLIC_SUPABASE_ANON_KEY` and public RLS for SSR/build-time reads and the `record_route_search` invoker RPC. The service_role key is never used here. |
| `src/lib/supabase/client.ts` | Browser Supabase client factory using `NEXT_PUBLIC_SUPABASE_ANON_KEY` for future client-side interactivity. |
| `src/lib/supabase/admin.ts` | Server-only service_role client (`createAdminClient()`) used exclusively by `POST /api/blog-posts`; returns null when URL/key is missing so the endpoint fails closed. |
| `src/app/api/blog-posts/route.ts` | Bot publish endpoint: bearer auth (`VISAVIEWING_API_TOKEN`), zod payload validation, duplicate slug 409, inserts draft/published post + `en` translation, returns 201 `{url}`, revalidates blog paths and `blog` cache tag. |
| `src/app/api/posts/route.ts` | `GET /api/posts?locale=<locale>&page=<n>`: returns the paginated `{ posts, total, totalPages, page }` envelope for the blog index client. Permissive page parsing; invalid locale falls back to `en`. |
| `src/lib/query/get-query-client.ts` | TanStack Query client factory: fresh per request on server, browser singleton in client, `staleTime: 60s`, dehydrates pending queries. |
| `src/lib/query/keys.ts` | Centralised query keys (`postsKeys.page(locale, page)`) shared by server prefetch and client hooks. |
| `src/lib/queries/fetchers.ts` | Browser fetchers for `/api/*` route handlers (`fetchPublishedPostsPage`). |
| `src/lib/queries/hooks.ts` | Client `useQuery` hooks (`usePublishedPostsPage`) paired with `postsKeys`. |

## Supabase Seed Files

Two files per destination, plus a reset file. Destinations: US, GB, CA, DE, FR, CH, PL, AE, SA, JP, CN. Each `visa_types_XX.sql` upserts the destination's templates (including `sort_order`/`is_primary`); each `visa_requirements_XX.sql` deletes then re-inserts that destination's baseline origin→destination rows (`type_code = NULL`). Total baseline rows: 329 (31 for US/GB/CA/AE/SA/JP/CN, 28 for DE/FR/CH/PL).

| File | Rows | Purpose |
|------|------|---------|
| `supabase/seed/00_reset_visa_data.sql` | — | DESTRUCTIVE. Deletes all `visa_requirements` then `visa_types` before a full reseed. Run once before the numbered files. |
| `supabase/seed/01_countries.sql` | 32 | 21 origins + 11 destinations (all is_origin=true, 11 also is_destination=true). Upsert on `slug`. FK lookups via `iso_code`. |
| `supabase/seed/10_visa_types_us.sql` … `30_visa_types_cn.sql` | 13 (US) / 6–13 others | Per-destination visa templates in en/fr/es/ar. US covers the most-used temporary (B1/B2, F-1, H-1B, H-2A, H-2B, J-1, C-1/D) and immigrant (IR, F, EB-1..3, DV) categories. Each row sets `sort_order`; one row per destination has `is_primary = true`. Unknown values stay NULL (migration 002). |
| `supabase/seed/11_visa_requirements_us.sql` … `31_visa_requirements_cn.sql` | 28–31 each | Baseline status matrix per destination (`type_code = NULL`), derived from the verified Passport Index matrix. `data_source = 'manual'`, `source_url`/`last_verified` set. Schengen-internal pairs (DE/FR/CH/PL × each other) skipped. |

## Supabase Schema — Template + Override Model

| Table | Role |
|-------|------|
| `countries` | Unified origins + destinations. `iso_code` drives flag emoji in app. `name` is locale-keyed jsonb. |
| `visa_types` | Default template per destination + visa type. Holds default values (`default_mandatory_docs`, `default_supporting_docs`, `default_steps`, `fee_amount`, `apply_url`, etc.) that `visa_requirements` falls back to when its columns are NULL. `sort_order` controls list order; `is_primary` (unique per destination) marks the baseline template used when a requirement row has no `type_code`. |
| `visa_requirements` | One row per origin/destination pair (+ optional `type_code`). All detail columns are NULLABLE overrides — NULL means "use `visa_types` default". `status` replaces `visa_required` (`visa-free\|visa-required\|e-visa\|eta\|on-arrival\|not-admitted`). `data_source` (`passport-index\|manual`). `detailed` = hand-verified (drives sitemap/indexing). Baseline rows have `type_code IS NULL`. |
| `route_searches` | Append-only search event log (`origin_id`, `destination_id`, `created_at`). No user/IP identifiers. Public SELECT + INSERT (check `origin_id <> destination_id`); no update/delete policies. |
| `popular_routes` (view) | Aggregates `route_searches` into `origin_slug`, `destination_slug`, `search_count`, `last_searched_at`, plus baseline requirement status/details. `security_invoker = true`; inner-joins baseline requirements so cards never 404. |
| `blog_posts` | Post-level metadata (cover_url, tags, date, author, published) plus keyword tracking `keyword`, `secondary_keywords`. Translations in separate table. |
| `blog_post_translations` | Locale-keyed content and SEO (slug, title, excerpt, meta_description, tldr, faqs jsonb array, content). `UNIQUE (post_id, locale)` and `UNIQUE (locale, slug)`. RLS exposes only rows whose parent post is `published`. |

RLS: public read-only SELECT on the original 5 tables for `anon` + `authenticated`. `route_searches` additionally allows public INSERT so the app can record anonymous searches; `popular_routes` is a `security_invoker` view over those tables. No insert/update/delete policies on the content tables.

Migration `supabase/migrations/004_route_searches.sql` adds `route_searches`, the `record_route_search(origin_slug, destination_slug)` invoker RPC, and the `popular_routes` view. It also grants public SELECT/INSERT and notifies PostgREST to reload its schema cache.

## Data Layer — Override Resolution

`src/lib/data.ts` implements the template + override model:
- `getRequirement()` fetches a `visa_requirements` row, then falls back to `visa_types` defaults for any NULL column (override model).
- `getPopularRoutes(limit = 12)` reads the `popular_routes` view, keeps `search_count >= 3`, orders by count then recency, and returns `PopularRoute[]`; returns `[]` (hidden section) until enough searches accumulate.
- `getBlogPostsPage(locale, page)` fetches one `POSTS_PER_PAGE`-sized window of published posts via PostgREST `.range()` + `count: "exact"` (omits `content`), ordered by `blog_posts.date` desc, wrapped in `unstable_cache` keyed by `(locale, page)` with tag `blog` (revalidate 3600). Returns `BlogPostsPage { posts, total, totalPages, page }`; out-of-range pages (`PGRST103`) degrade to an empty page with head-count totals. `getBlogPosts(locale)` remains the full list for related posts / route-page strips.
- `getGenericRequirement()` generates a fallback from `visa_types` when no requirement row exists.
- `getAllDetailedRoutePairs()` returns pairs with `detailed = true` for sitemap generation.
- `hydrateRequirement()` converts raw DB rows to client-ready objects with localized, formatted values.
- `hydrateCountry()`, `hydrateVisaType()`, `hydrateBlogPost()` provide client-side hydration helpers.
- `VISA_STATUS_TONE` (`src/lib/visa-status.ts`) is the single source of truth for status pill colors, shared by the result page and home route cards.
- `trackRouteSearch()` (`src/lib/actions/route-search.ts`) is a server action that records a complete search via `record_route_search` and revalidates the locale home page.


## Page Route Map

| Page | File | Route |
|---|---|---|
| Home | `src/app/page.tsx` | `/` |
| About | `src/app/about/page.tsx` | `/about` |
| Contact | `src/app/contact/page.tsx` | `/contact` |
| Blog index | `src/app/blog/page.tsx` | `/blog` |
| Blog post | `src/app/blog/[slug]/page.tsx` | `/blog/[slug]` |
| Visa result | `src/app/[origin]/[destination]/page.tsx` | `/[origin]/[destination]` |
| Visa types | `src/app/visa-types/[country]/page.tsx` | `/visa-types/[country]` |
| Privacy Policy | `src/app/privacy-policy/page.tsx` | `/privacy-policy` |
| Sitemap | `src/app/sitemap.ts` | `/sitemap.xml` |
| Blog publish API | `src/app/api/blog-posts/route.ts` | `POST /api/blog-posts` |
| 404 | `src/app/not-found.tsx` | `/404` |
| Error | `src/app/error.tsx` | Global error boundary |
| Root Layout | `src/app/layout.tsx` | All routes |

**Patterns:**
- Home: hero + SearchWidget + popular routes + why-us section.
- About: data sourcing and verification explanation.
- Contact: mailto form with name, email, subject, message fields.
- Blog: paginated index (10 per page) with prev/next navigation.
- Visa result: requirement details, checklists, process steps, fees, apply/embassy buttons, related visas. Route format: `/[origin]/[destination]` (hyphenated country slugs like `south-africa` are supported because they are separate path segments)
- Visa types: all visa types for a destination country with search widget.
- All pages wrap content in `Layout` (via root layout).

---

## Shared Props (i18n)

Typed through `src/lib/i18n.tsx` context provider:

| Prop | Shape | Source |
|---|---|---|
| `t` | `(key: TKey, vars?) => string` | `useI18n()` from `@/lib/i18n` |
| `locale` | `"en" \| "fr" \| "es" \| "ar"` | `useI18n()` from `@/lib/i18n` |
| `setLocale` | `(l: Locale) => void` | `useI18n()` from `@/lib/i18n` |

All UI strings must come through `t("key")` — never hardcode English/French/Spanish/Arabic text in components.
