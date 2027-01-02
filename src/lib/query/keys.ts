/**
 * Centralised React Query keys.
 *
 * Server `prefetchQuery` calls and client `useQuery` hooks must use the exact
 * same tuples or hydration silently misses and the client refetches data the
 * server already delivered.
 */
export const postsKeys = {
  /** One paginated window of published posts for a locale. */
  page: (locale: string, page: number) =>
    ["posts", "page", locale, page] as const,
};
