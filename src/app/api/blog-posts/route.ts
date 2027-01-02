// POST /api/blog-posts — receives one generated blog post from the seo-bot.
// Auth: bearer token in VISAVIEWING_API_TOKEN (fails closed when unset).
// Writes through the service_role client because the blog tables are
// public-read-only under RLS. Posts are drafts unless is_published is true.
// A duplicate English slug returns 409 so the bot can skip it cleanly.

import { createHash, timingSafeEqual } from "node:crypto";
import { NextResponse } from "next/server";
import { revalidatePath, revalidateTag } from "next/cache";
import { z } from "zod";
import { createAdminClient } from "@/lib/supabase/admin";

// Fallback cover when the bot could not fetch a stock image; cover_url is NOT NULL.
const FALLBACK_COVER_URL =
  "https://images.unsplash.com/photo-1436491865332-7a61a109cc05?auto=format&fit=crop&w=1280&q=80";

// Locale of bot-published posts (the seo-bot writes English only for now).
const POST_LOCALE = "en";

// Keep a plain-ASCII, URL-safe slug; reject path tricks before touching the DB.
const SLUG_PATTERN = /^[a-z0-9]+(?:-[a-z0-9]+)*$/;

const faqSchema = z.object({
  question: z.string().trim().min(1),
  answer: z.string().trim().min(1),
});

const payloadSchema = z.object({
  title: z.string().trim().min(1),
  slug: z.string().trim().min(1).max(200).regex(SLUG_PATTERN, "invalid slug"),
  content: z.string().trim().min(1),
  meta_description: z.string().trim().min(1).nullish(),
  tldr: z.string().trim().min(1).nullish(),
  faqs: z.array(faqSchema).default([]),
  cover_image_url: z.string().trim().url().nullish(),
  author: z.string().trim().min(1).nullish(),
  read_time_mins: z.number().int().positive().max(120).optional(),
  keyword: z.string().trim().min(1).nullish(),
  secondary_keywords: z.array(z.string().trim().min(1)).default([]),
  scope: z.object({
    origin: z.string().trim().min(1),
    destination: z.string().trim().min(1),
    visa_type: z.string().trim().min(1).nullish(),
  }),
  is_published: z.boolean().optional(),
});

/** Constant-time bearer token comparison via SHA-256 digests (equal length). */
function isValidToken(header: string | null, expected: string): boolean {
  if (!header?.startsWith("Bearer ")) return false;
  const supplied = header.slice("Bearer ".length).trim();
  if (!supplied) return false;
  const a = createHash("sha256").update(supplied).digest();
  const b = createHash("sha256").update(expected).digest();
  return timingSafeEqual(a, b);
}

/** Estimate reading time from the body when the bot did not supply one. */
function estimateReadTime(content: string): number {
  return Math.max(1, Math.round(content.split(/\s+/).filter(Boolean).length / 200));
}

/** Derive the required excerpt from the SEO fields, then the body. */
function deriveExcerpt(input: {
  meta_description?: string | null;
  tldr?: string | null;
  content: string;
}): string {
  const candidate = input.meta_description || input.tldr || input.content;
  const flat = candidate.replace(/\s+/g, " ").trim();
  return flat.length > 200 ? `${flat.slice(0, 197).trimEnd()}...` : flat;
}

/** Build the public English blog URL for a created post. */
function postUrl(slug: string): string {
  const base = (process.env.NEXT_PUBLIC_SITE_URL ?? "http://localhost:3000").replace(/\/$/, "");
  return `${base}/${POST_LOCALE}/blog/${slug}`;
}

export async function POST(request: Request) {
  const expectedToken = process.env.VISAVIEWING_API_TOKEN ?? "";
  if (!expectedToken) {
    return NextResponse.json(
      { error: "Publishing is not configured." },
      { status: 503 }
    );
  }

  if (!isValidToken(request.headers.get("authorization"), expectedToken)) {
    return NextResponse.json({ error: "Unauthorized." }, { status: 401 });
  }

  const admin = createAdminClient();
  if (!admin) {
    return NextResponse.json(
      { error: "Publishing is not configured." },
      { status: 503 }
    );
  }

  let raw: unknown;
  try {
    raw = await request.json();
  } catch {
    return NextResponse.json({ error: "Invalid JSON body." }, { status: 400 });
  }

  const parsed = payloadSchema.safeParse(raw);
  if (!parsed.success) {
    return NextResponse.json(
      {
        error: "Invalid payload.",
        issues: parsed.error.issues.map((i) => ({
          path: i.path.join("."),
          message: i.message,
        })),
      },
      { status: 400 }
    );
  }
  const data = parsed.data;

  // Refuse a slug that already exists in English before writing anything.
  const { data: existing, error: existingError } = await admin
    .from("blog_post_translations")
    .select("id")
    .eq("locale", POST_LOCALE)
    .eq("slug", data.slug)
    .maybeSingle();
  if (existingError) {
    console.error("blog-posts: duplicate check failed:", existingError.message);
    return NextResponse.json({ error: "Could not save the post." }, { status: 500 });
  }
  if (existing) {
    return NextResponse.json(
      { error: "A post with this slug already exists." },
      { status: 409 }
    );
  }

  // Resolve the bot's scope keys (country slugs) to country rows.
  const { data: countries, error: countriesError } = await admin
    .from("countries")
    .select("id, slug")
    .in("slug", [data.scope.origin, data.scope.destination]);
  if (countriesError) {
    console.error("blog-posts: country lookup failed:", countriesError.message);
    return NextResponse.json({ error: "Could not save the post." }, { status: 500 });
  }
  const bySlug = new Map((countries ?? []).map((c) => [c.slug as string, c.id as string]));
  const originId = bySlug.get(data.scope.origin) ?? null;
  const destinationId = bySlug.get(data.scope.destination) ?? null;
  if (!originId || !destinationId) {
    return NextResponse.json(
      { error: "Unknown scope country slug." },
      { status: 422 }
    );
  }

  const today = new Date().toISOString().slice(0, 10);
  const { data: post, error: postError } = await admin
    .from("blog_posts")
    .insert({
      cover_url: data.cover_image_url || FALLBACK_COVER_URL,
      tags: [],
      date: today,
      read_time: data.read_time_mins ?? estimateReadTime(data.content),
      author: data.author || "VisaViewing",
      related_origin_id: originId,
      related_destination_id: destinationId,
      published: data.is_published === true,
      keyword: data.keyword ?? null,
      secondary_keywords: data.secondary_keywords,
    })
    .select("id")
    .single();
  if (postError || !post) {
    console.error("blog-posts: post insert failed:", postError?.message);
    return NextResponse.json({ error: "Could not save the post." }, { status: 500 });
  }

  // Insert the English translation; roll the post back if it fails so no
  // orphan metadata row is left behind.
  const { error: translationError } = await admin
    .from("blog_post_translations")
    .insert({
      post_id: post.id,
      locale: POST_LOCALE,
      slug: data.slug,
      title: data.title,
      excerpt: deriveExcerpt({
        meta_description: data.meta_description,
        tldr: data.tldr,
        content: data.content ?? "",
      }),
      meta_description: data.meta_description ?? null,
      tldr: data.tldr ?? null,
      faqs: data.faqs,
      content: data.content,
    });
  if (translationError) {
    await admin.from("blog_posts").delete().eq("id", post.id);
    // A concurrent request with the same slug trips the unique constraint.
    if (translationError.code === "23505") {
      return NextResponse.json(
        { error: "A post with this slug already exists." },
        { status: 409 }
      );
    }
    console.error("blog-posts: translation insert failed:", translationError.message);
    return NextResponse.json({ error: "Could not save the post." }, { status: 500 });
  }

  const url = postUrl(data.slug);
  revalidateTag("blog", {});
  revalidatePath(`/${POST_LOCALE}/blog`);
  revalidatePath(`/${POST_LOCALE}/blog/${data.slug}`);
  return NextResponse.json({ url }, { status: 201 });
}
