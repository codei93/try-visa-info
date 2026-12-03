import { getOrigins, getDestinations, getPopularRoutes } from "@/lib/data";
import HomePageContent from "@/components/home/HomePageContent";

// Search counts change continuously; refresh the cached home page periodically.
export const revalidate = 300;

export const metadata = {
  title: "TryVisaInfo — Visa requirements, documents & fees",
  description:
    "Find visa requirements, documents, fees and processing times for any route.",
  openGraph: {
    type: "website",
  },
  twitter: {
    card: "summary_large_image",
  },
};

export default async function Home() {
  const [origins, destinations, popularRoutes] = await Promise.all([
    getOrigins(),
    getDestinations(),
    getPopularRoutes(),
  ]);
  return (
    <HomePageContent
      origins={origins}
      destinations={destinations}
      popularRoutes={popularRoutes}
    />
  );
}
