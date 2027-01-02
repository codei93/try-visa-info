"use client";

import { useQuery } from "@tanstack/react-query";
import { postsKeys } from "@/lib/query/keys";
import { fetchPublishedPostsPage } from "./fetchers";
import type { Locale } from "@/types/database";

/**
 * One page of the blog index, keyed by (locale, page) so each URL state has
 * its own cache entry and matches the tuple the server prefetched.
 */
export function usePublishedPostsPage(locale: Locale, page: number) {
  return useQuery({
    queryKey: postsKeys.page(locale, page),
    queryFn: () => fetchPublishedPostsPage(locale, page),
  });
}
