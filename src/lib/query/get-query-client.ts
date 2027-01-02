import {
  QueryClient,
  defaultShouldDehydrateQuery,
} from "@tanstack/react-query";

// `true` on the server (Node / RSC), `false` in the browser.
const isServer = typeof window === "undefined";

/**
 * Build a fresh QueryClient with project-wide defaults.
 *
 * `staleTime: 60s` stops client hooks from immediately refetching data the
 * server just prefetched, and pending queries are dehydrated so an in-flight
 * prefetch can stream to the client.
 */
function makeQueryClient() {
  return new QueryClient({
    defaultOptions: {
      queries: {
        staleTime: 60 * 1000,
      },
      dehydrate: {
        shouldDehydrateQuery: (query) =>
          defaultShouldDehydrateQuery(query) ||
          query.state.status === "pending",
      },
    },
  });
}

let browserQueryClient: QueryClient | undefined = undefined;

/**
 * Return a QueryClient appropriate for the current environment.
 *
 * Server renders get a fresh client so requests never share cached data.
 * The browser reuses one singleton per tab so prefetched data survives React
 * suspending during hydration.
 */
export function getQueryClient() {
  if (isServer) {
    return makeQueryClient();
  }
  if (!browserQueryClient) browserQueryClient = makeQueryClient();
  return browserQueryClient;
}
