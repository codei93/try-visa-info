import { ContactFormContent } from "@/components/contact/ContactFormContent";

export const metadata = {
  title: "Contact VisaViewing",
  description:
    "Questions, corrections or partnerships — get in touch with the VisaViewing team.",
  openGraph: {
    title: "Contact VisaViewing",
    description: "Get in touch with the VisaViewing team.",
    type: "website",
  },
  twitter: {
    card: "summary_large_image",
  },
};

export default function Contact() {
  return <ContactFormContent />;
}
