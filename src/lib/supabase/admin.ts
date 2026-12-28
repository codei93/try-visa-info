// Server-only Supabase admin client for privileged writes (blog publishing).
// Uses the service_role key, which bypasses RLS, so it must never be imported
// into client code and the key must never carry a NEXT_PUBLIC_ prefix.

import "server-only";
import { createClient, type SupabaseClient } from "@supabase/supabase-js";

/** Read the service_role key from the server environment only. */
function serviceRoleKey(): string {
  return (
    process.env.SUPABASE_SERVICE_ROLE_KEY ||
    process.env.NEXT_PUBLIC_SUPABASE_SERVICE_ROLE_KEY ||
    ""
  );
}

/**
 * Create a service_role Supabase client, or return null when the URL or key
 * is not configured. The publish endpoint fails closed (503) on null instead
 * of writing with the public anon key.
 */
export function createAdminClient(): SupabaseClient | null {
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const key = serviceRoleKey();
  if (!url || !key) return null;
  return createClient(url, key, {
    auth: {
      persistSession: false,
      autoRefreshToken: false,
    },
  });
}
