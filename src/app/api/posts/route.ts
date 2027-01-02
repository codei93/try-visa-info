import { NextResponse } from "next/server";
import { getBlogPostsPage } from "@/lib/data";
import { isLocale } from "@/lib/messages";

/**
 * `GET /api/posts?locale=<locale>&page=<n>`
 *
 * Returns one server-paginated window of published blog posts:
 * `{ posts, total, totalPages, page }`. Page parsing is permissive (invalid or
 * < 1 collapses to 1), matching the blog page's clamping so the server
 * prefetch key and client fetch URL stay aligned.
 */
export async function GET(request: Request) {
  const { searchParams } = new URL(request.url);
  const rawPage = searchParams.get("page");
  const parsed = rawPage ? Number(rawPage) : 1;
  const page = Number.isFinite(parsed) && parsed > 0 ? Math.floor(parsed) : 1;
  const rawLocale = searchParams.get("locale");
  const locale = rawLocale && isLocale(rawLocale) ? rawLocale : "en";

  try {
    const data = await getBlogPostsPage(locale, page);
    return NextResponse.json(data);
  } catch (error) {
    console.error("GET /api/posts failed:", error);
    return NextResponse.json(
      { error: "Could not load articles." },
      { status: 500 }
    );
  }
}
