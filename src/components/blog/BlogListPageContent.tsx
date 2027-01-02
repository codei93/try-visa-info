"use client";

import Link from "next/link";
import { Fragment } from "react";
import { useI18n } from "@/lib/i18n";
import { cn } from "@/lib/utils";
import { usePublishedPostsPage } from "@/lib/queries/hooks";
import { AdBanner } from "@/components/site/Ads";
import { BlogCard } from "@/components/site/BlogCard";

interface BlogListPageContentProps {
  page: number;
}

/** Build a locale-prefixed `/blog` URL; page 1 omits `?page` to stay canonical. */
function blogHref(locale: string, page: number): string {
  return page > 1 ? `/${locale}/blog?page=${page}` : `/${locale}/blog`;
}

/**
 * Windowed page numbers for the pager: first, last, current ±1, and `0`
 * sentinels marking ellipsis gaps.
 */
function pageWindow(current: number, total: number): number[] {
  const pages = new Set<number>([1, total, current - 1, current, current + 1]);
  const sorted = [...pages]
    .filter((p) => p >= 1 && p <= total)
    .sort((a, b) => a - b);
  const out: number[] = [];
  for (let i = 0; i < sorted.length; i++) {
    if (i > 0 && sorted[i] - sorted[i - 1] > 1) out.push(0);
    out.push(sorted[i]);
  }
  return out;
}

/** Client-side blog index backed by the server-prefetched paginated query. */
export function BlogListPageContent({ page }: BlogListPageContentProps) {
  const { t, locale } = useI18n();
  const { data, isLoading, isError } = usePublishedPostsPage(locale, page);
  const posts = data?.posts ?? [];
  const totalPages = data?.totalPages ?? 0;
  const pagerLink =
    "inline-flex min-w-9 items-center justify-center rounded-md border border-border px-3 py-2 text-sm font-medium transition-colors hover:bg-muted";

  return (
    <div className="mx-auto max-w-6xl px-4 py-10">
      <h1 className="text-3xl font-extrabold tracking-tight sm:text-4xl">
        {t("blog.title")}
      </h1>
      <AdBanner slot="blog-top" format="leaderboard" />
      {isError ? (
        <p className="py-8 text-center text-sm text-muted-foreground">
          {t("blog.loadError")}
        </p>
      ) : isLoading ? (
        <p className="py-8 text-center text-sm text-muted-foreground">
          {t("blog.loading")}
        </p>
      ) : posts.length === 0 ? (
        <p className="py-8 text-center text-sm text-muted-foreground">
          {t("blog.empty")}
        </p>
      ) : (
        <div className="grid gap-6 sm:grid-cols-2 lg:grid-cols-3">
          {posts.map((p, i) => (
            <Fragment key={p.slug}>
              <BlogCard post={p} />
              {i === 5 && (
                <div className="sm:col-span-2 lg:col-span-3">
                  <AdBanner slot="blog-middle" format="leaderboard" />
                </div>
              )}
            </Fragment>
          ))}
        </div>
      )}
      {!isLoading && !isError && posts.length < 6 && (
        <AdBanner slot="blog-middle" format="leaderboard" />
      )}
      {!isLoading && !isError && totalPages > 1 && (
        <nav
          className="mt-8 flex flex-wrap items-center justify-center gap-2"
          aria-label={t("blog.pageOf", { page: String(page), total: String(totalPages) })}
        >
          {page > 1 && (
            <Link
              href={blogHref(locale, page - 1)}
              rel="prev"
              className={pagerLink}
            >
              {t("common.prev")}
            </Link>
          )}
          {pageWindow(page, totalPages).map((p, i) =>
            p === 0 ? (
              <span
                key={`gap-${i}`}
                aria-hidden="true"
                className="px-1 text-sm text-muted-foreground"
              >
                …
              </span>
            ) : (
              <Link
                key={p}
                href={blogHref(locale, p)}
                aria-current={p === page ? "page" : undefined}
                className={cn(
                  pagerLink,
                  p === page &&
                    "border-primary bg-primary text-primary-foreground hover:bg-primary"
                )}
              >
                {p}
              </Link>
            )
          )}
          {page < totalPages && (
            <Link
              href={blogHref(locale, page + 1)}
              rel="next"
              className={pagerLink}
            >
              {t("common.next")}
            </Link>
          )}
        </nav>
      )}
    </div>
  );
}
