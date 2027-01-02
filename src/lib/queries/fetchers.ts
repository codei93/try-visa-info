import type { BlogPostsPage, Locale } from "@/types/database";

/** Browser-side fetcher for the paginated `/api/posts` route handler. */
async function fetchJson<T>(url: string): Promise<T> {
  const res = await fetch(url);
  if (!res.ok) {
    throw new Error(`Request failed: ${res.status} ${res.statusText}`);
  }
  return res.json();
}

/** Fetch one page of published blog posts for the active locale. */
export const fetchPublishedPostsPage = (locale: Locale, page: number) =>
  fetchJson<BlogPostsPage>(
    `/api/posts?locale=${encodeURIComponent(locale)}&page=${page}`
  );
