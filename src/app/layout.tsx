import type { Metadata } from 'next'
import { Inter, Noto_Sans_Bengali } from 'next/font/google'
import './globals.css'
import { Providers } from './providers'
import { Header } from '@/components/layout/Header'

const inter = Inter({
  subsets: ['latin'],
  variable: '--font-inter',
  display: 'swap',
})

const notoSansBengali = Noto_Sans_Bengali({
  subsets: ['bengali'],
  variable: '--font-noto-sans-bengali',
  display: 'swap',
})

export const metadata: Metadata = {
  title: {
    default: 'CraftBangla - Global Marketplace for Bangladeshi Handmade Crafts',
    template: '%s | CraftBangla',
  },
  description:
    'Empower Bangladeshi artisans with global reach. Discover authentic Nokshi Katha, jute products, leather goods, and more. Fair trade, transparent pricing.',
  keywords: [
    'Bangladesh handicrafts',
    'Nokshi Katha',
    'jute products',
    'leather goods',
    'handmade',
    'artisan marketplace',
    'fair trade',
  ],
  authors: [{ name: 'CraftBangla Team' }],
  creator: 'CraftBangla',
  openGraph: {
    type: 'website',
    locale: 'en_US',
    url: 'https://craftbangla.com',
    title: 'CraftBangla - Global Marketplace for Bangladeshi Handmade Crafts',
    description:
      'Empower Bangladeshi artisans with global reach. Discover authentic handmade crafts.',
    siteName: 'CraftBangla',
  },
  twitter: {
    card: 'summary_large_image',
    title: 'CraftBangla - Global Marketplace for Bangladeshi Handmade Crafts',
    description:
      'Empower Bangladeshi artisans with global reach. Discover authentic handmade crafts.',
  },
  robots: {
    index: true,
    follow: true,
  },
}

export default function RootLayout({
  children,
}: {
  children: React.ReactNode
}) {
  return (
    <html lang="en" className={`${inter.variable} ${notoSansBengali.variable}`} suppressHydrationWarning>
      <body className={inter.className}>
        <Providers>
          <Header />
          {children}
        </Providers>
      </body>
    </html>
  )
}
