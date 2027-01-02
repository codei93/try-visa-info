"use client";

import Link from "next/link";
import { ArrowRight, BadgeCheck, Globe2, ListChecks, Wallet } from "lucide-react";
import { SearchWidget } from "@/components/site/SearchWidget";
import { AdBanner } from "@/components/site/Ads";
import type { Country, Locale, PopularRoute } from "@/types/database";
import { useI18n, type TKey } from "@/lib/i18n";
import { hydrateCountry } from "@/lib/hydrate";
import { VISA_STATUS_TONE } from "@/lib/visa-status";
import { cn } from "@/lib/utils";

const why: { icon: typeof BadgeCheck; key: TKey }[] = [
  { icon: BadgeCheck, key: "why.1" },
  { icon: Globe2, key: "why.2" },
  { icon: Wallet, key: "why.3" },
  { icon: ListChecks, key: "why.4" },
];

interface HomePageContentProps {
  origins: Country[];
  destinations: Country[];
  popularRoutes: PopularRoute[];
}

/**
 * Homepage UI. Popular routes are supplied by the server from real search
 * counts and are rendered only when at least one route qualifies.
 */
export default function HomePageContent({
  origins,
  destinations,
  popularRoutes,
}: HomePageContentProps) {
  const { t, locale } = useI18n();
  const hydratedOrigins = origins.map((o) => hydrateCountry(o, locale as Locale));
  const hydratedDestinations = destinations.map((d) =>
    hydrateCountry(d, locale as Locale)
  );

  const getOrigin = (slug: string) => hydratedOrigins.find((c) => c.slug === slug);
  const getDestination = (slug: string) =>
    hydratedDestinations.find((c) => c.slug === slug);

  return (
    <>
      <section className="bg-hero border-b border-border">
        <div className="mx-auto max-w-4xl px-4 py-20 text-center sm:py-28">
          <h1 className="text-4xl font-extrabold tracking-tight sm:text-6xl">
            {t("hero.title")}
          </h1>
          <p className="mx-auto mt-5 max-w-2xl text-lg text-muted-foreground">
            {t("hero.subtitle")}
          </p>
          <div className="mt-10">
            <SearchWidget origins={hydratedOrigins} destinations={hydratedDestinations} />
          </div>
        </div>
      </section>

      <div className="px-4">
        <AdBanner slot="homepage-top" format="leaderboard" />
      </div>

      <section className="mx-auto max-w-6xl px-4 py-12">
        <h2 className="mb-8 text-center text-3xl font-bold">{t("how.title")}</h2>
        <div className="grid gap-6 md:grid-cols-3">
          {(["how.1", "how.2", "how.3"] as TKey[]).map((k, i) => (
            <div
              key={k}
              className="rounded-xl border border-border bg-card p-6 text-center shadow-card"
            >
              <div className="mx-auto grid size-12 place-items-center rounded-full bg-primary text-lg font-bold text-primary-foreground">
                {i + 1}
              </div>
              <div className="mt-3 text-3xl">{["🌍", "✈️", "📋"][i]}</div>
              <p className="mt-2 font-semibold">{t(k)}</p>
            </div>
          ))}
        </div>
      </section>

      {popularRoutes.length > 0 && (
        <section className="mx-auto max-w-6xl px-4 py-12">
          <h2 className="mb-8 text-3xl font-bold">{t("popular.title")}</h2>
          <div className="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">
            {popularRoutes.map((route) => {
              const oc = getOrigin(route.origin_slug);
              const dc = getDestination(route.destination_slug);
              // Views are filtered to real requirements, but guard anyway.
              if (!oc || !dc) return null;
              return (
                <Link
                  key={`${route.origin_slug}-${route.destination_slug}`}
                  href={`/${locale}/${route.origin_slug}/${route.destination_slug}`}
                  className="group flex flex-col gap-3 rounded-xl border border-border bg-card p-4 font-medium shadow-card transition hover:scale-[1.02] hover:bg-muted"
                >
                  <span className="flex min-w-0 flex-wrap items-center gap-x-1.5 gap-y-1 text-sm">
                    <span className="truncate">
                      {oc.flag} {oc.name}
                    </span>
                    <ArrowRight className="size-3.5 shrink-0 text-muted-foreground transition group-hover:translate-x-1 rtl:rotate-180" />
                    <span className="truncate">
                      {dc.flag} {dc.name}
                    </span>
                  </span>
                  <span className="flex flex-wrap items-center gap-2">
                    <span
                      className={cn(
                        "rounded-full px-2.5 py-0.5 text-xs font-bold",
                        VISA_STATUS_TONE[route.status] ??
                          VISA_STATUS_TONE["visa-required"]
                      )}
                    >
                      {t(`visa.status.${route.status}` as TKey)}
                    </span>
                    {route.status === "visa-free" &&
                      route.visa_free_days != null && (
                        <span className="text-xs text-muted-foreground">
                          {t("visa.freeDays", {
                            days: String(route.visa_free_days),
                          })}
                        </span>
                      )}
                    {route.last_verified && (
                      <span className="inline-flex items-center gap-1 text-xs text-muted-foreground">
                        <BadgeCheck className="size-3.5" />
                        {t("visa.verified")}:{" "}
                        {new Date(route.last_verified).toLocaleDateString(
                          locale,
                          {
                            timeZone: "UTC",
                            year: "numeric",
                            month: "short",
                            day: "numeric",
                          }
                        )}
                      </span>
                    )}
                  </span>
                </Link>
              );
            })}
          </div>
        </section>
      )}

      <section className="mx-auto max-w-6xl px-4 py-12">
        <h2 className="mb-8 text-3xl font-bold">{t("why.title")}</h2>
        <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
          {why.map(({ icon: Icon, key }) => (
            <div key={key} className="rounded-xl border border-border bg-card p-6 shadow-card">
              <Icon className="size-8 text-secondary" />
              <p className="mt-3 font-semibold">{t(key)}</p>
            </div>
          ))}
        </div>
      </section>

      <div className="px-4">
        <AdBanner slot="homepage-bottom" format="leaderboard" />
      </div>
    </>
  );
}
