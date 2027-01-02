// Export VisaViewing's public visa data + published blog posts into the
// schema-1 facts file the seo-bot reads (uploads/visaviewing/data.json).
//
//   npm run export:facts
//   node scripts/export-seo-facts.mjs /path/to/data.json
//
// Reads .env (NEXT_PUBLIC_SUPABASE_URL + anon/service key) if present; an
// existing process env value wins. Only public read tables are queried.

import { existsSync, mkdirSync, readFileSync, writeFileSync } from "node:fs";
import path from "node:path";
import { createClient } from "@supabase/supabase-js";

const PAGE_SIZE = 1000;

function loadEnvFile() {
  const envPath = path.resolve(process.cwd(), ".env");
  if (!existsSync(envPath)) return;
  for (const line of readFileSync(envPath, "utf8").split(/\r?\n/)) {
    const trimmed = line.trim();
    if (!trimmed || trimmed.startsWith("#")) continue;
    const eq = trimmed.indexOf("=");
    if (eq === -1) continue;
    const key = trimmed.slice(0, eq).trim();
    let value = trimmed.slice(eq + 1).trim();
    if (
      (value.startsWith('"') && value.endsWith('"')) ||
      (value.startsWith("'") && value.endsWith("'"))
    ) {
      value = value.slice(1, -1);
    }
    if (!(key in process.env)) process.env[key] = value;
  }
}

function requireEnv(name) {
  const value = process.env[name];
  if (!value) throw new Error(`${name} is not set (check .env)`);
  return value;
}

async function fetchAll(supabase, table, columns, orderColumn) {
  const rows = [];
  for (let from = 0; ; from += PAGE_SIZE) {
    let query = supabase
      .from(table)
      .select(columns)
      .range(from, from + PAGE_SIZE - 1);
    if (orderColumn) query = query.order(orderColumn, { ascending: true });
    const { data, error } = await query;
    if (error) throw new Error(`${table}: ${error.message}`);
    rows.push(...(data ?? []));
    if (!data || data.length < PAGE_SIZE) break;
  }
  return rows;
}

const en = (value) =>
  value && typeof value === "object" && !Array.isArray(value)
    ? value.en ?? Object.values(value)[0] ?? ""
    : Array.isArray(value)
      ? value
      : [];

const text = (value, fallback = "") => {
  const out = en(value);
  return typeof out === "string" && out.trim() ? out.trim() : fallback;
};

const list = (value) => {
  const out = en(value);
  return Array.isArray(out) ? out.map((item) => String(item).trim()).filter(Boolean) : [];
};

const money = (amount, currency) => {
  if (amount === null || amount === undefined) return "";
  const number = Number(amount);
  if (!Number.isFinite(number)) return "";
  const formatted = Number.isInteger(number) ? String(number) : number.toFixed(2);
  return currency ? `${formatted} ${String(currency).trim()}` : formatted;
};

const day = (value) => (typeof value === "string" ? value.slice(0, 10) : "");

function joinParts(parts) {
  return parts.filter(Boolean).join("; ");
}

function formatRequirement(row, { override = false } = {}) {
  const parts = [];
  if (row.status) parts.push(`${override ? "type-specific status" : "status"}: ${row.status}`);
  if (row.visa_free_days !== null && row.visa_free_days !== undefined) {
    parts.push(`visa-free stay: up to ${row.visa_free_days} days`);
  }
  if (row.entry_type) parts.push(`entry: ${row.entry_type}`);
  if (row.validity_days !== null && row.validity_days !== undefined) {
    parts.push(`visa validity: ${row.validity_days} days`);
  }
  if (row.max_stay_days !== null && row.max_stay_days !== undefined) {
    parts.push(`maximum stay: ${row.max_stay_days} days`);
  }
  if (row.processing_days_min !== null && row.processing_days_min !== undefined) {
    parts.push(
      row.processing_days_max !== null && row.processing_days_max !== undefined
        ? `processing: ${row.processing_days_min}-${row.processing_days_max} days`
        : `processing: around ${row.processing_days_min} days`
    );
  } else if (row.processing_days_max !== null && row.processing_days_max !== undefined) {
    parts.push(`processing: up to ${row.processing_days_max} days`);
  }
  if (row.fee_amount !== null && row.fee_amount !== undefined) {
    const fee = money(row.fee_amount, row.fee_currency);
    if (fee) parts.push(`fee: ${fee}`);
  }
  if (row.fee_total_min !== null && row.fee_total_min !== undefined) {
    const min = Number(row.fee_total_min);
    const max = row.fee_total_max !== null && row.fee_total_max !== undefined
      ? Number(row.fee_total_max)
      : null;
    parts.push(
      max !== null && max !== min
        ? `total official cost range: ${min}-${max}`
        : `total official cost: ${min}`
    );
  }
  const mandatory = list(row.mandatory_docs);
  if (mandatory.length) parts.push(`required documents: ${mandatory.join(", ")}`);
  const supporting = list(row.supporting_docs);
  if (supporting.length) parts.push(`supporting documents: ${supporting.join(", ")}`);
  const steps = list(row.steps);
  if (steps.length) parts.push(`steps: ${steps.join(" -> ")}`);
  if (row.apply_url) parts.push(`apply: ${row.apply_url}`);
  return joinParts(parts);
}

function formatVisaType(row) {
  const parts = [];
  const description = text(row.description);
  if (description) parts.push(description);
  if (row.stay_days_max !== null && row.stay_days_max !== undefined) {
    parts.push(`maximum stay: ${row.stay_days_max} days`);
  } else {
    parts.push("maximum stay: not specified (check the official source)");
  }
  if (row.processing_days_min !== null && row.processing_days_min !== undefined) {
    parts.push(
      row.processing_days_max !== null && row.processing_days_max !== undefined
        ? `processing: ${row.processing_days_min}-${row.processing_days_max} days`
        : `processing: around ${row.processing_days_min} days`
    );
  } else {
    parts.push("processing: not specified");
  }
  const fee = money(row.fee_amount, row.fee_currency);
  parts.push(fee ? `fee: ${fee}` : "fee: not specified");
  const mandatory = list(row.default_mandatory_docs);
  if (mandatory.length) parts.push(`required documents: ${mandatory.join(", ")}`);
  const supporting = list(row.default_supporting_docs);
  if (supporting.length) parts.push(`supporting documents: ${supporting.join(", ")}`);
  const steps = list(row.default_steps);
  if (steps.length) parts.push(`steps: ${steps.join(" -> ")}`);
  return joinParts(parts);
}

async function main() {
  loadEnvFile();
  const supabaseUrl = requireEnv("NEXT_PUBLIC_SUPABASE_URL");
  const supabaseKey =
    process.env.SUPABASE_SERVICE_ROLE_KEY ||
    process.env.NEXT_PUBLIC_SUPABASE_SERVICE_ROLE_KEY ||
    process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY;
  if (!supabaseKey) throw new Error("No Supabase key set (check .env)");
  const siteUrl = (process.env.NEXT_PUBLIC_SITE_URL || "https://visaview.com").replace(/\/+$/, "");
  const outputPath = path.resolve(
    process.argv[2] ||
      process.env.SEO_FACTS_OUT ||
      path.join(import.meta.dirname, "../../seo-bot/uploads/visaviewing/data.json")
  );

  const supabase = createClient(supabaseUrl, supabaseKey, {
    auth: { persistSession: false, autoRefreshToken: false },
  });

  const [countries, visaTypes, requirements, posts, translations] = await Promise.all([
    fetchAll(
      supabase,
      "countries",
      "id, slug, iso_code, name, region, is_origin, is_destination",
      "slug"
    ),
    fetchAll(
      supabase,
      "visa_types",
      "id, destination_id, code, name, description, stay_days_max, processing_days_min, processing_days_max, default_mandatory_docs, default_supporting_docs, default_steps, fee_amount, fee_currency, apply_url, embassy_url, source_url, last_verified, sort_order, is_primary",
      "sort_order"
    ),
    fetchAll(
      supabase,
      "visa_requirements",
      "origin_id, destination_id, type_code, status, visa_free_days, entry_type, validity_days, max_stay_days, processing_days_min, processing_days_max, fee_amount, fee_currency, mandatory_docs, supporting_docs, steps, fees, fee_total_min, fee_total_max, apply_url, embassy_url, source_url, last_verified, data_source, detailed",
      "created_at"
    ),
    fetchAll(
      supabase,
      "blog_posts",
      "id, cover_url, tags, date, read_time, author, related_origin_id, related_destination_id, published",
      "date"
    ),
    fetchAll(
      supabase,
      "blog_post_translations",
      "post_id, locale, slug, title",
      "created_at"
    ),
  ]);

  const countryById = new Map(countries.map((country) => [country.id, country]));
  const origins = countries
    .filter((country) => country.is_origin)
    .sort((a, b) => a.slug.localeCompare(b.slug));
  const destinations = countries
    .filter((country) => country.is_destination)
    .sort((a, b) => a.slug.localeCompare(b.slug));

  const visaTypeByKey = new Map();
  const visaTypeByDestCode = new Map();
  const typeEntities = [];
  for (const row of visaTypes) {
    const destination = countryById.get(row.destination_id);
    if (!destination) continue;
    const key = `${destination.slug}-${String(row.code).toLowerCase()}`;
    const entity = {
      key,
      name: text(row.name, row.code),
      attrs: {
        code: row.code,
        destination: destination.slug,
        destination_code: destination.iso_code,
        fee_amount: row.fee_amount,
        fee_currency: row.fee_currency,
        processing_days_min: row.processing_days_min,
        processing_days_max: row.processing_days_max,
        stay_days_max: row.stay_days_max,
        is_primary: Boolean(row.is_primary),
      },
    };
    visaTypeByKey.set(key, { row, destination, entity });
    visaTypeByDestCode.set(`${destination.id}:${row.code}`, { row, destination, entity });
    typeEntities.push(entity);
  }
  typeEntities.sort((a, b) => a.key.localeCompare(b.key));

  const today = new Date().toISOString().slice(0, 10);
  let latestVerified = "";
  for (const row of [...visaTypes, ...requirements]) {
    const verified = day(row.last_verified);
    if (verified > latestVerified) latestVerified = verified;
  }

  const facts = [
    {
      scope: {},
      label: "About VisaViewing",
      text:
        `VisaViewing publishes visa requirement data for ${destinations.length} destination countries ` +
        `from ${origins.length} origin countries. Always confirm final requirements with the official ` +
        "embassy or government source before applying.",
      source: "VisaViewing database",
      updated: latestVerified || today,
    },
  ];

  const baselineFacts = [];
  const detailFacts = [];
  for (const row of requirements) {
    const origin = countryById.get(row.origin_id);
    const destination = countryById.get(row.destination_id);
    if (!origin || !destination) continue;
    const sourceBase = "VisaViewing database (visa_requirements)";
    const source = row.source_url ? `${sourceBase}; official: ${row.source_url}` : sourceBase;
    if (!row.type_code) {
      baselineFacts.push({
        scope: { origin: origin.slug, destination: destination.slug },
        label: `${text(origin.name, origin.slug)} -> ${text(destination.name, destination.slug)}`,
        text: formatRequirement(row),
        source,
        updated: day(row.last_verified),
      });
      continue;
    }
    const typeInfo = visaTypeByDestCode.get(`${destination.id}:${row.type_code}`);
    if (!typeInfo) continue;
    detailFacts.push({
      scope: {
        origin: origin.slug,
        destination: destination.slug,
        visa_type: typeInfo.entity.key,
      },
      label: `${text(origin.name, origin.slug)} -> ${text(destination.name, destination.slug)} (${typeInfo.entity.name})`,
      text: formatRequirement(row, { override: true }),
      source,
      updated: day(row.last_verified),
    });
  }
  baselineFacts.sort((a, b) => a.label.localeCompare(b.label));
  detailFacts.sort((a, b) => a.label.localeCompare(b.label));

  const templateFacts = [];
  for (const { row, destination, entity } of [...visaTypeByKey.values()].sort((a, b) =>
    a.entity.key.localeCompare(b.entity.key)
  )) {
    const sourceBase = "VisaViewing database (visa_types)";
    const source = row.source_url ? `${sourceBase}; official: ${row.source_url}` : sourceBase;
    templateFacts.push({
      scope: { destination: destination.slug, visa_type: entity.key },
      label: `${text(destination.name, destination.slug)} - ${entity.name}`,
      text: formatVisaType(row),
      source,
      updated: day(row.last_verified),
    });
  }

  facts.push(...baselineFacts, ...templateFacts, ...detailFacts);

  const enTranslationByPost = new Map();
  for (const translation of translations) {
    if (translation.locale === "en") enTranslationByPost.set(translation.post_id, translation);
  }
  const postRefs = [];
  for (const post of posts) {
    if (!post.published) continue;
    const translation = enTranslationByPost.get(post.id);
    if (!translation) continue;
    const scope = {};
    const origin = countryById.get(post.related_origin_id);
    const destination = countryById.get(post.related_destination_id);
    if (origin) scope.origin = origin.slug;
    if (destination) scope.destination = destination.slug;
    const publishedAt = day(post.date);
    postRefs.push({
      slug: translation.slug,
      title: translation.title,
      url: `${siteUrl}/en/blog/${translation.slug}`,
      scope,
      published_at: publishedAt ? `${publishedAt}T00:00:00+00:00` : "",
    });
  }
  postRefs.sort((a, b) => (b.published_at || "").localeCompare(a.published_at || ""));

  const output = {
    schema: 1,
    site: "visaviewing",
    generated_at: new Date().toISOString(),
    axes: {
      origin: origins.map((country) => ({
        key: country.slug,
        name: text(country.name, country.slug),
        attrs: { code: country.iso_code, slug: country.slug, region: country.region ?? "" },
      })),
      destination: destinations.map((country) => ({
        key: country.slug,
        name: text(country.name, country.slug),
        attrs: { code: country.iso_code, slug: country.slug, region: country.region ?? "" },
      })),
      visa_type: typeEntities,
    },
    facts,
    posts: postRefs,
  };

  mkdirSync(path.dirname(outputPath), { recursive: true });
  writeFileSync(outputPath, `${JSON.stringify(output, null, 2)}\n`, "utf8");
  console.log(
    `Wrote ${outputPath}: ${output.axes.origin.length} origins, ${output.axes.destination.length} destinations, ` +
      `${typeEntities.length} visa types, ${facts.length} facts, ${postRefs.length} posts.`
  );
}

main().catch((error) => {
  console.error(`export-seo-facts failed: ${error.message}`);
  process.exit(1);
});
