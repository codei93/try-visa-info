// src/lib/hydrate.ts
// Pure helpers that turn raw database rows into display-ready values for a
// locale. No Supabase import here, so client components can use it safely.

import { t, tArray, flagFromIso } from "@/lib/localized";
import { translate } from "@/lib/messages";
import {
  formatFee,
  formatFeeRange,
  formatProcessingDays,
  formatDays,
} from "@/lib/format";
import type {
  Country,
  VisaType,
  VisaRequirement,
  VisaStatus,
  BlogPost,
  BlogPostWithTranslation,
  FeeItem,
  Locale,
} from "@/types/database";

export function hydrateRequirement(req: VisaRequirement, locale: Locale) {
  const varies = translate(locale, "visa.varies");
  const hasFeeTotal = req.fee_total_min != null || req.fee_total_max != null;
  return {
    status: req.status as VisaStatus,
    visaFreeDays: req.visa_free_days,
    typeCode: req.type_code ?? undefined,
    visaType: t(req.visa_type, locale) ?? "",
    entryType: req.entry_type
      ? translate(locale, `visa.entryType.${req.entry_type}` as never)
      : varies,
    validity: formatDays(req.validity_days, locale, varies),
    maxStay: formatDays(req.max_stay_days, locale, varies),
    processingTime: formatProcessingDays(
      req.processing_days_min,
      req.processing_days_max,
      locale,
      varies
    ),
    officialFee: formatFee(req.fee_amount, req.fee_currency, locale, varies),
    mandatoryDocs: tArray(req.mandatory_docs, locale),
    supportingDocs: tArray(req.supporting_docs, locale),
    steps: tArray(req.steps, locale),
    fees: ((req.fees ?? []) as FeeItem[]).map((f) => ({
      item: t(f.label, locale) ?? f.key,
      cost: formatFeeRange(f.min, f.max, f.currency, locale, varies),
    })),
    feeTotal: hasFeeTotal
      ? formatFeeRange(req.fee_total_min, req.fee_total_max, req.fee_currency, locale, varies)
      : null,
    applyUrl: req.apply_url || null,
    embassyUrl: req.embassy_url || null,
    lastVerified: req.last_verified,
    detailed: req.detailed,
  };
}

/**
 * Overlay a selected visa type's template values on a baseline requirement row.
 * Baseline-only fields (status, visa_free_days, entry/validity, fees, detailed)
 * stay as-is because they describe the origin→destination route, while the
 * template fields come from the chosen type so unknown values stay null instead
 * of showing the primary type's numbers.
 */
export function mergeVisaType(
  base: VisaRequirement,
  visaType: VisaType
): VisaRequirement {
  return {
    ...base,
    type_code: visaType.code,
    visa_type: visaType.name,
    max_stay_days: visaType.stay_days_max,
    processing_days_min: visaType.processing_days_min,
    processing_days_max: visaType.processing_days_max,
    fee_amount: visaType.fee_amount,
    fee_currency: visaType.fee_currency,
    mandatory_docs: visaType.default_mandatory_docs,
    supporting_docs: visaType.default_supporting_docs,
    steps: visaType.default_steps,
    apply_url: visaType.apply_url,
    embassy_url: visaType.embassy_url,
    source_url: visaType.source_url,
    last_verified: visaType.last_verified ?? base.last_verified,
  };
}

export function hydrateCountry(country: Country, locale: Locale) {
  return {
    id: country.id,
    slug: country.slug,
    name: (t(country.name, locale) ?? "Unknown") as string,
    flag: flagFromIso(country.iso_code),
  };
}

export function hydrateVisaType(visaType: VisaType, locale: Locale) {
  const varies = translate(locale, "visa.varies");
  return {
    code: visaType.code,
    name: (t(visaType.name, locale) ?? "") as string,
    icon: visaType.icon,
    description: (t(visaType.description, locale) ?? "") as string,
    stay: formatDays(visaType.stay_days_max, locale, varies),
    processing: formatProcessingDays(
      visaType.processing_days_min,
      visaType.processing_days_max,
      locale,
      varies
    ),
  };
}

export function hydrateBlogPost(
  post: BlogPostWithTranslation,
  locale: Locale,
  countries?: Country[]
): BlogPost {
  void locale;
  const countryById = countries
    ? Object.fromEntries(countries.map((c) => [c.id, c.slug]))
    : {};
  return {
    id: post.id,
    slug: post.slug,
    title: post.title,
    excerpt: post.excerpt,
    cover: post.blog_posts.cover_url,
    tags: post.blog_posts.tags,
    date: post.blog_posts.date,
    readTime: post.blog_posts.read_time,
    author: post.blog_posts.author,
    related: {
      origin: post.blog_posts.related_origin_id
        ? countryById[post.blog_posts.related_origin_id]
        : undefined,
      destination: post.blog_posts.related_destination_id
        ? countryById[post.blog_posts.related_destination_id]
        : undefined,
    },
    // List queries intentionally omit the full body; detail queries supply it.
    content: post.content ? post.content.split("\n\n").filter(Boolean) : [],
    published: post.blog_posts.published,
    created_at: post.blog_posts.created_at,
    updated_at: post.blog_posts.updated_at,
  };
}
