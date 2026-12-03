"use client";

import Link from "next/link";
import { ArrowRight, BadgeCheck, Building2, ExternalLink } from "lucide-react";
import { useEffect, useState } from "react";
import type {
  VisaStatus,
  VisaRequirement,
  Country,
  BlogPost,
  VisaType,
} from "@/types/database";
import { useI18n, type TKey } from "@/lib/i18n";
import type { Locale } from "@/types/database";
import {
  hydrateRequirement,
  hydrateCountry,
  hydrateVisaType,
  mergeVisaType,
} from "@/lib/hydrate";
import { AdBanner, AdSidebar } from "@/components/site/Ads";
import { Breadcrumbs, Disclaimer } from "@/components/site/Layout";
import { Checkbox } from "@/components/ui/checkbox";
import { Button } from "@/components/ui/button";
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs";
import {
  Carousel,
  CarouselContent,
  CarouselItem,
  type CarouselApi,
} from "@/components/ui/carousel";
import { cn } from "@/lib/utils";
import { VISA_STATUS_TONE } from "@/lib/visa-status";

// Let Radix Tabs own arrow-key navigation; the carousel only handles drag.
const ignoreCarouselKeys = () => {};

interface VisaResultPageContentProps {
  req: VisaRequirement;
  origin: Country;
  destination: Country;
  destinations: Country[];
  blogPosts: BlogPost[];
  visaTypes: VisaType[];
}

export function VisaResultPageContent({
  req,
  origin: o,
  destination: d,
  destinations,
  blogPosts,
  visaTypes,
}: VisaResultPageContentProps) {
  const { t, locale, href } = useI18n();
  const hydratedOrigin = hydrateCountry(o, locale as Locale);
  const hydratedDest = hydrateCountry(d, locale as Locale);
  const hydratedDestinations = destinations.map((c) =>
    hydrateCountry(c, locale as Locale)
  );

  // The rail lists every type once; selecting one swaps the requirement body.
  const typeViews = visaTypes.map((vt) => ({
    type: vt,
    view: hydrateVisaType(vt, locale as Locale),
  }));
  const primaryCode =
    visaTypes.find((vt) => vt.is_primary)?.code ?? visaTypes[0]?.code ?? undefined;
  const [selectedCode, setSelectedCode] = useState<string | undefined>(
    req.type_code ?? primaryCode
  );
  const [emblaApi, setEmblaApi] = useState<CarouselApi>();
  const dir = locale === "ar" ? "rtl" : "ltr";

  // Keep the active chip visible without a native scrollbar.
  useEffect(() => {
    if (!emblaApi || !selectedCode) return;
    const index = visaTypes.findIndex((vt) => vt.code === selectedCode);
    // `inViewThreshold: 1` only counts fully visible chips, so a chip clipped
    // by the rail edge is scrolled until it is completely readable.
    if (index < 0 || emblaApi.slidesInView().includes(index)) return;
    emblaApi.scrollTo(index);
  }, [emblaApi, selectedCode, visaTypes]);

  const selectedType =
    visaTypes.find((vt) => vt.code === selectedCode) ??
    visaTypes.find((vt) => vt.is_primary) ??
    visaTypes[0];
  const hydrated = selectedType
    ? hydrateRequirement(mergeVisaType(req, selectedType), locale as Locale)
    : hydrateRequirement(req, locale as Locale);

  const related = hydratedDestinations.filter((x) => x.slug !== hydratedDest.slug).slice(0, 5);
  const posts = [...blogPosts].sort(
    (a, b) =>
      Number(b.related.origin === hydratedOrigin.slug || b.related.destination === hydratedDest.slug) -
      Number(a.related.origin === hydratedOrigin.slug || a.related.destination === hydratedDest.slug),
  );

  return (
    <div className="mx-auto max-w-6xl px-4 py-8">
      <Breadcrumbs
        items={[
          { label: t("nav.home"), to: href("/") },
          { label: hydratedOrigin.name },
          { label: t("visa.breadcrumb", { destination: hydratedDest.name }) },
        ]}
      />
      <h1 className="text-balance break-words text-3xl font-extrabold tracking-tight sm:text-4xl">
        {t("visa.h1", {
          origin: `${hydratedOrigin.flag} ${hydratedOrigin.name}`,
          destination: `${hydratedDest.flag} ${hydratedDest.name}`,
        })}
      </h1>
      {hydrated.lastVerified && (
        <div className="mt-3 inline-flex max-w-full flex-wrap items-center gap-1.5 rounded-full bg-secondary px-3 py-1 text-sm font-semibold leading-snug text-secondary-foreground">
          <BadgeCheck className="size-4" /> {t("visa.verified")}:{" "}
          {new Date(hydrated.lastVerified).toLocaleDateString(locale, {
            timeZone: "UTC",
            year: "numeric",
            month: "long",
            day: "numeric",
          })}
        </div>
      )}
      {!hydrated.detailed && <p className="mt-3 text-sm text-muted-foreground">{t("visa.generic")}</p>}

      <Tabs
        value={selectedCode}
        onValueChange={setSelectedCode}
        className="mt-8 grid min-w-0 gap-6 lg:grid-cols-3"
      >
        <div className="flex min-w-0 flex-col gap-6 lg:col-span-2">
          <section aria-labelledby="visa-types-heading">
            <div className="flex flex-wrap items-start justify-between gap-3">
              <div className="min-w-0">
                <h2 id="visa-types-heading" className="text-xl font-bold">
                  {t("types.title", { country: hydratedDest.name })}
                </h2>
                <p className="mt-1 text-sm text-muted-foreground">{t("types.subtitle")}</p>
              </div>
              <Button asChild variant="outline" size="sm" className="w-full justify-center sm:w-auto">
                <Link href={href(`/visa-types/${hydratedDest.slug}`)}>
                  {t("common.visaTypes")}: {hydratedDest.name}
                  <ArrowRight data-icon="inline-end" className="rtl:rotate-180" />
                </Link>
              </Button>
            </div>
            {typeViews.length > 0 && (
              <>
                <TabsList className="mt-4 flex h-auto w-full justify-start rounded-2xl bg-muted p-1.5">
                  <Carousel
                    dir={dir}
                    setApi={setEmblaApi}
                    onKeyDownCapture={ignoreCarouselKeys}
                    opts={{
                      align: "start",
                      dragFree: true,
                      containScroll: "trimSnaps",
                      inViewThreshold: 1,
                      direction: dir,
                    }}
                    className="w-full cursor-grab select-none active:cursor-grabbing"
                  >
                    <CarouselContent className="-ml-2 py-1">
                      {typeViews.map(({ type, view }) => (
                        <CarouselItem key={type.code} className="basis-auto pl-2">
                          <TabsTrigger
                            value={type.code}
                            className="inline-flex min-h-10 items-center gap-2 rounded-xl px-3.5 py-2.5 data-[state=active]:bg-primary data-[state=active]:font-semibold data-[state=active]:text-primary-foreground data-[state=active]:shadow-md"
                          >
                            <span aria-hidden className="text-base leading-none">
                              {view.icon}
                            </span>
                            <span className="max-w-[9rem] truncate sm:max-w-[12rem]">
                              {view.name}
                            </span>
                          </TabsTrigger>
                        </CarouselItem>
                      ))}
                    </CarouselContent>
                  </Carousel>
                </TabsList>
                <p className="mt-2 text-xs text-muted-foreground">{t("types.tap")}</p>
              </>
            )}
          </section>

          {typeViews.length > 0 ? (
            typeViews.map(({ type }) => (
              <TabsContent
                key={type.code}
                value={type.code}
                className="mt-0 flex flex-col gap-6"
              >
                <RequirementDetails
                  data={hydrateRequirement(mergeVisaType(req, type), locale as Locale)}
                />
              </TabsContent>
            ))
          ) : (
            <RequirementDetails data={hydrated} />
          )}

          <AdBanner slot="result-types" format="rectangle" />
          <Disclaimer />
        </div>

        <aside className="flex min-w-0 flex-col gap-6 lg:sticky lg:top-20 lg:self-start">
          <div className="hidden lg:block">
            <AdSidebar slot="result-sidebar-1" />
          </div>
          <Card title={`${t("visa.otherFrom")} ${hydratedOrigin.name}`}>
            <ul className="space-y-1">
              {related.map((x) => (
                <li key={x.slug}>
                  <Link
                    href={href(`/${hydratedOrigin.slug}/${x.slug}`)}
                    className="block rounded-md px-2 py-1.5 text-sm hover:bg-muted hover:text-primary"
                  >
                    {x.flag} {x.name}
                  </Link>
                </li>
              ))}
            </ul>
          </Card>
          <Card title={`📖 ${t("visa.articles")}`}>
            <ul className="space-y-2">
              {posts.map((p) => (
                <li key={p.slug}>
                  <Link
                    href={href(`/blog/${p.slug}`)}
                    className="text-sm hover:text-primary"
                  >
                    {p.title}
                  </Link>
                </li>
              ))}
            </ul>
          </Card>
          <div className="hidden lg:block">
            <AdSidebar slot="result-sidebar-2" />
          </div>
        </aside>
      </Tabs>
    </div>
  );
}

function RequirementDetails({
  data,
}: {
  data: ReturnType<typeof hydrateRequirement>;
}) {
  const { t } = useI18n();

  const tileConfigs: {
    key: string;
    label: string;
    badge?: boolean;
    value?: string;
  }[] = [
    { key: "visa.required", label: t("visa.required"), badge: true },
    { key: "visa.type", label: t("visa.type"), value: data.visaType },
    { key: "visa.entry", label: t("visa.entry"), value: data.entryType },
    { key: "visa.validity", label: t("visa.validity"), value: data.validity },
    { key: "visa.maxStay", label: t("visa.maxStay"), value: data.maxStay },
    { key: "visa.processing", label: t("visa.processing"), value: data.processingTime },
    { key: "visa.fee", label: t("visa.fee"), value: data.officialFee },
  ];

  return (
    <>
      <Card title={t("visa.overview")}>
        <div className="grid gap-3 sm:grid-cols-2">
          {tileConfigs.map((tile) => (
            <div key={tile.key} className="rounded-lg bg-muted p-3">
              <p className="text-xs font-medium uppercase tracking-wide text-muted-foreground">
                {tile.label}
              </p>
              <div className="mt-1 break-words font-semibold">
                {tile.badge ? (
                  <RequiredBadge status={data.status} days={data.visaFreeDays} />
                ) : (
                  tile.value
                )}
              </div>
            </div>
          ))}
        </div>
      </Card>

      <AdBanner slot="result-inline" format="leaderboard" />

      <Card className="flex flex-col gap-6">
        <Checklist title={`📋 ${t("visa.mandatory")}`} items={data.mandatoryDocs} />
        <Checklist title={`📎 ${t("visa.supporting")}`} items={data.supportingDocs} />
      </Card>

      <Card title={t("visa.process")}>
        <ol className="relative flex flex-col gap-5 border-s-2 border-border ps-6">
          {data.steps.map((s, i) => (
            <li key={i} className="relative">
              <span className="absolute -start-[37px] grid size-6 place-items-center rounded-full bg-primary text-xs font-bold text-primary-foreground">
                {i + 1}
              </span>
              <p className="break-words text-sm">{s}</p>
            </li>
          ))}
        </ol>
      </Card>

      {(data.fees.length > 0 || data.feeTotal) && (
        <Card title={t("visa.fees")}>
          <table className="w-full table-fixed text-sm">
            <thead>
              <tr className="border-b border-border text-start text-muted-foreground">
                <th className="pe-3 py-2 text-start font-medium">{t("visa.item")}</th>
                <th className="w-24 py-2 text-end font-medium sm:w-32">{t("visa.cost")}</th>
              </tr>
            </thead>
            <tbody>
              {data.fees.map((f) => (
                <tr key={f.item} className="border-b border-border">
                  <td className="break-words pe-3 py-2">{f.item}</td>
                  <td className="whitespace-nowrap py-2 text-end">{f.cost}</td>
                </tr>
              ))}
              {data.feeTotal && (
                <tr className="font-bold">
                  <td className="break-words pe-3 py-3 uppercase">{t("visa.total")}</td>
                  <td className="whitespace-nowrap py-3 text-end">{data.feeTotal}</td>
                </tr>
              )}
            </tbody>
          </table>
          <div className="mt-4">
            <Disclaimer>{t("visa.feeNote")}</Disclaimer>
          </div>
        </Card>
      )}

      <div className="flex flex-col gap-3 sm:flex-row">
        {data.applyUrl && (
          <Button
            asChild
            size="lg"
            className="h-auto min-h-12 flex-1 gap-3 whitespace-normal rounded-xl px-4 py-2.5 text-base shadow-md shadow-primary/20 transition-all active:scale-[0.99] sm:min-h-11 sm:text-sm"
          >
            <a href={data.applyUrl} target="_blank" rel="noopener noreferrer">
              <span className="grid size-8 shrink-0 place-items-center rounded-full bg-primary-foreground/15">
                <ExternalLink className="size-4" />
              </span>
              <span>{t("visa.apply")}</span>
            </a>
          </Button>
        )}
        {data.embassyUrl && (
          <Button
            asChild
            size="lg"
            variant="outline"
            className="h-auto min-h-12 flex-1 gap-3 whitespace-normal rounded-xl px-4 py-2.5 text-base transition-all active:scale-[0.99] sm:min-h-11 sm:text-sm"
          >
            <a href={data.embassyUrl} target="_blank" rel="noopener noreferrer">
              <span className="grid size-8 shrink-0 place-items-center rounded-full bg-muted text-foreground">
                <Building2 className="size-4" />
              </span>
              <span>{t("visa.embassy")}</span>
            </a>
          </Button>
        )}
      </div>
    </>
  );
}

function Card({
  title,
  children,
  className,
}: {
  title?: string;
  children: React.ReactNode;
  className?: string;
}) {
  return (
    <section
      className={cn(
        "min-w-0 rounded-xl border border-border bg-card p-5 shadow-card sm:p-6",
        className,
      )}
    >
      {title && <h2 className="mb-4 break-words text-xl font-bold">{title}</h2>}
      {children}
    </section>
  );
}

function Checklist({ title, items }: { title: string; items: string[] }) {
  const { t } = useI18n();
  const [done, setDone] = useState<Set<number>>(new Set());
  return (
    <div>
      <div className="mb-3 flex flex-wrap items-center justify-between gap-2">
        <h3 className="font-semibold">{title}</h3>
        <span className="text-xs text-muted-foreground">
          {done.size}/{items.length} {t("visa.checked")}
        </span>
      </div>
      <ul className="flex flex-col gap-2">
        {items.map((it, i) => (
          <li key={i}>
            <label className="flex cursor-pointer items-start gap-3 rounded-lg p-2 hover:bg-muted">
              <Checkbox
                className="mt-0.5"
                checked={done.has(i)}
                onCheckedChange={() => {
                  const n = new Set(done);
                  if (n.has(i)) {
                    n.delete(i);
                  } else {
                    n.add(i);
                  }
                  setDone(n);
                }}
              />
              <span
                className={cn(
                  "min-w-0 break-words text-sm",
                  done.has(i) && "text-muted-foreground line-through",
                )}
              >
                {it}
              </span>
            </label>
          </li>
        ))}
      </ul>
    </div>
  );
}

function RequiredBadge({ status, days }: { status: VisaStatus; days: number | null }) {
  const { t } = useI18n();
  return (
    <span className="flex flex-wrap items-center gap-2">
      <span
        className={cn(
          "rounded-full px-2.5 py-0.5 text-sm font-bold",
          VISA_STATUS_TONE[status] ?? VISA_STATUS_TONE["visa-required"],
        )}
      >
        {t(`visa.status.${status}` as TKey)}
      </span>
      {status === "visa-free" && days != null && (
        <span className="text-xs font-normal text-muted-foreground">
          {t("visa.freeDays", { days: String(days) })}
        </span>
      )}
    </span>
  );
}
