import { notFound } from "next/navigation";
import { HydrationBoundary, dehydrate } from "@tanstack/react-query";
import { getBlogPostsPage } from "@/lib/data";
import { isLocale } from "@/lib/messages";
import { getQueryClient } from "@/lib/query/get-query-client";
import { postsKeys } from "@/lib/query/keys";
import { BlogListPageContent } from "@/components/blog/BlogListPageContent";

export const metadata = {
  title: "Visa Guides & Travel Tips | VisaViewing Blog",
  description:
    "Expert visa guides, tips and travel information for travelers from Africa, Asia, Latin America and beyond.",
  openGraph: {
    title: "Visa Guides & Travel Tips | VisaViewing Blog",
    description:
      "Expert visa guides, tips and travel information for travelers worldwide.",
    type: "website",
  },
  twitter: {
    card: "summary_large_image",
  },
};

/**
 * `/blog` — server-rendered shell that prefetches one paginated window of
 * published posts and dehydrates it for the client `<BlogListPageContent>`.
 * Paging is URL-driven (`?page=N`) so each page is crawlable and shareable.
 */
export default async function BlogList({
  params,
  searchParams,
}: {
  params: Promise<{ locale: string }>;
  searchParams: Promise<{ page?: string }>;
}) {
  const { locale } = await params;
  if (!isLocale(locale)) notFound();

  // Parse permissively exactly like getBlogPostsPage / GET /api/posts so the
  // prefetched query key matches the client hook byte-for-byte.
  const { page: rawPage } = await searchParams;
  const parsedPage = Number(rawPage);
  const page =
    Number.isFinite(parsedPage) && parsedPage > 0 ? Math.floor(parsedPage) : 1;

  const queryClient = getQueryClient();
  await queryClient.prefetchQuery({
    queryKey: postsKeys.page(locale, page),
    queryFn: () => getBlogPostsPage(locale, page),
  });

  return (
    <HydrationBoundary state={dehydrate(queryClient)}>
      <BlogListPageContent page={page} />
    </HydrationBoundary>
  );
}
