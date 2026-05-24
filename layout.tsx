import './globals.css';
import type { Metadata } from 'next';
import { Header } from '@/components/Header';

export const metadata: Metadata = {
  title: 'Commonstead',
  description: 'A curated local marketplace, barter exchange, directory, and bulletin for community commerce.'
};

export default function RootLayout({ children }: { children: React.ReactNode }) {
  return <html lang="en"><body><Header />{children}</body></html>;
}
