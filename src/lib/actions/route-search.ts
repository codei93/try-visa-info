"use server";

import { revalidatePath } from "next/cache";
import { isLocale } from "@/lib/messages";
import { supabase } from "@/lib/supabase/server";

/**
 * Record one completed origin -> destination search, then refresh that
 * locale's home page so the popular-routes section reflects the new count.
 * Failures are logged and swallowed: tracking must never block navigation.
 */
export async function trackRouteSearch(
  origin: string,
  destination: string,
  locale: string
): Promise<void> {
  if (!origin || !destination || origin === destination || !isLocale(locale)) {
    return;
  }

  try {
    const { error } = await supabase.rpc("record_route_search", {
      p_origin_slug: origin,
      p_destination_slug: destination,
    });

    if (error) {
      console.error("Failed to record route search:", error.message);
      return;
    }

    // Only the searched locale's home page needs to refresh.
    revalidatePath(`/${locale}`);
  } catch (error) {
    console.error("Failed to record route search:", error);
  }
}
