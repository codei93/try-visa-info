"use client";

// Renders a published blog post with Markdown content, ads, and related posts.
import { Fragment } from "react";
import ReactMarkdown, { type Components } from "react-markdown";
import remarkGfm from "remark-gfm";
import type { BlogPost } from "@/types/database";
import { useI18n } from "@/lib/i18n";
import { AdBanner } from "@/components/site/Ads";
import { BlogCard } from "@/components/site/BlogCard";
import { Breadcrumbs, Disclaimer } from "@/components/site/Layout";

// Internal site links stay in the same tab; third-party links open safely.
function extractHost(url: string): string | null {
  try {
    return new URL(url).host;
  } catch {
    return null;
  }
}

const SITE_HOST =
  extractHost(process.env.NEXT_PUBLIC_SITE_URL ?? "https://visaview.com") ?? "visaview.com";

const markdownComponents: Components = {
  h2: ({ children }) => <h2 className="pt-4 text-2xl font-bold">{children}</h2>,
  h3: ({ children }) => <h3 className="pt-3 text-xl font-bold">{children}</h3>,
  h4: ({ children }) => <h4 className="pt-2 text-lg font-semibold">{children}</h4>,
  p: ({ children }) => <p>{children}</p>,
  strong: ({ children }) => <strong className="font-semibold text-foreground">{children}</strong>,
  em: ({ children }) => <em className="italic">{children}</em>,
  a: ({ href = "", children }) => {
    const host = /^https?:\/\//i.test(href) ? extractHost(href) : null;
    const isExternal =
      host !== null && host !== SITE_HOST && !host.endsWith(`.${SITE_HOST}`);
    return (
      <a
        href={href}
        className="font-medium text-primary underline underline-offset-2 hover:text-primary/80"
        {...(isExternal ? { target: "_blank", rel: "noopener noreferrer" } : {})}
      >
        {children}
      </a>
    );
  },
  blockquote: ({ children }) => (
    <blockquote className="rounded-xl border border-border border-l-4 border-l-primary bg-muted px-4 py-3 text-foreground [&>p]:m-0">
      {children}
    </blockquote>
  ),
  ul: ({ children }) => (
    <ul className="list-disc pl-5 marker:text-muted-foreground">{children}</ul>
  ),
  ol: ({ children }) => (
    <ol className="list-decimal pl-5 marker:text-muted-foreground">{children}</ol>
  ),
  li: ({ children }) => <li className="my-1">{children}</li>,
  code: ({ children }) => (
    <code className="rounded bg-muted px-1 py-0.5 font-mono text-sm">{children}</code>
  ),
  pre: ({ children }) => (
    <pre className="overflow-x-auto rounded-lg bg-muted p-3 font-mono text-sm [&>code]:bg-transparent [&>code]:p-0">
      {children}
    </pre>
  ),
  hr: () => <hr className="my-6 border-border" />,
  table: ({ children }) => (
    <div className="my-4 overflow-x-auto">
      <table className="w-full border-collapse text-sm">{children}</table>
    </div>
  ),
  th: ({ children }) => (
    <th className="border border-border bg-muted px-3 py-2 text-left font-semibold">
      {children}
    </th>
  ),
  td: ({ children }) => <td className="border border-border px-3 py-2 align-top">{children}</td>,
};

interface BlogPostPageContentProps {
  post: BlogPost;
  related: BlogPost[];
}

/** Renders the blog post header, Markdown body with inline ads, and related cards. */
export function BlogPostPageContent({ post, related }: BlogPostPageContentProps) {
  const { t, locale } = useI18n();
  let paragraphs = 0;
  return (
    <article className="mx-auto max-w-3xl px-4 py-10">
      <Breadcrumbs
        items={[
          { label: t("nav.home"), to: `/${locale}` },
          { label: t("nav.blog"), to: `/${locale}/blog` },
          { label: post.title },
        ]}
      />
      <img
        src={post.cover}
        alt={post.title}
        width={1280}
        height={720}
        className="aspect-video w-full rounded-xl object-cover"
      />
      <div className="mt-6 flex flex-wrap gap-1.5">
        {post.tags.map((tag) => (
          <span
            key={tag}
            className="rounded-full bg-muted px-2 py-0.5 text-xs font-medium text-muted-foreground"
          >
            {tag}
          </span>
        ))}
      </div>
      <h1 className="mt-3 text-3xl font-extrabold leading-tight tracking-tight sm:text-4xl">
        {post.title}
      </h1>
      <div className="mt-4 flex items-center gap-3 text-sm text-muted-foreground">
        <span className="grid size-9 place-items-center rounded-full bg-primary font-bold text-primary-foreground">
          {post.author[0]}
        </span>
        <span className="font-medium text-foreground">{post.author}</span> · {post.date} ·{" "}
        {post.readTime} {t("blog.min")}
      </div>
      <AdBanner slot="blogpost-top" format="leaderboard" />
      <div className="space-y-4 text-base leading-relaxed">
        {post.content.map((block, i) => {
          // Headings are not counted toward the mid-article ad position.
          if (/^#{1,6}\s/.test(block)) {
            return (
              <ReactMarkdown
                key={i}
                remarkPlugins={[remarkGfm]}
                components={markdownComponents}
              >
                {block}
              </ReactMarkdown>
            );
          }
          paragraphs++;
          return (
            <Fragment key={i}>
              <ReactMarkdown remarkPlugins={[remarkGfm]} components={markdownComponents}>
                {block}
              </ReactMarkdown>
              {paragraphs === 3 && <AdBanner slot="blogpost-mid" format="leaderboard" />}
            </Fragment>
          );
        })}
      </div>
      <div className="mt-8">
        <Disclaimer>{t("footer.disclaimer")}</Disclaimer>
      </div>
      <AdBanner slot="blogpost-bottom" format="leaderboard" />
      <h2 className="mb-4 mt-10 text-2xl font-bold">{t("blog.related")}</h2>
      <div className="grid gap-6 sm:grid-cols-2">
        {related.map((p) => (
          <BlogCard key={p.slug} post={p} />
        ))}
      </div>
    </article>
  );
}
