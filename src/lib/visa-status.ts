// src/lib/visa-status.ts
// Shared visual tones for visa status pills. Keeping the mapping in one place
// ensures the result page and the home-page route cards stay in sync.

import type { VisaStatus } from "@/types/database";

/**
 * Background/foreground utility classes for each visa status. Uses only the
 * project's semantic color tokens (never raw Tailwind palette colors).
 */
export const VISA_STATUS_TONE: Record<VisaStatus, string> = {
  "visa-free": "bg-secondary text-secondary-foreground",
  "on-arrival": "bg-secondary text-secondary-foreground",
  eta: "bg-accent text-accent-foreground",
  "e-visa": "bg-accent text-accent-foreground",
  "visa-required": "bg-destructive text-destructive-foreground",
  "not-admitted": "bg-destructive text-destructive-foreground",
};
