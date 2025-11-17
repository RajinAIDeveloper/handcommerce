# CraftBangla - Complete Tech Stack Specification

## 1. Frontend - Web Application

### Core Framework
- **Next.js 15** (App Router)
  - React Server Components for performance
  - Server actions for mutations
  - Route handlers for API endpoints
  - Built-in image optimization
  - ISR (Incremental Static Regeneration) for product pages

- **React 19**
  - Latest features: use(), Suspense improvements
  - Optimistic UI updates
  - Automatic batching

- **TypeScript 5.3+**
  - Strict mode enabled
  - Path aliases configured
  - Shared types across frontend/backend

### Styling & UI
- **Tailwind CSS 3.4+**
  - Custom design system (colors, spacing, typography)
  - Dark mode support (future)
  - JIT compiler for optimal bundle size
  - Custom plugins for Bangladesh-specific styling (Bengali fonts, RTL support)

- **shadcn/ui Components**
  - Accessible, customizable React components
  - Built on Radix UI primitives
  - Components: Dialog, DropdownMenu, Select, Toast, Form, etc.

- **Headless UI** (supplementary)
  - For complex interactions (Combobox, Listbox)

- **Lucide React** (Icons)
  - Lightweight, consistent icon set

### Forms & Validation
- **React Hook Form**
  - Performance-optimized form management
  - Minimal re-renders
  - Easy validation integration

- **Zod**
  - TypeScript-first schema validation
  - Shared validation schemas with backend
  - Integration with React Hook Form via @hookform/resolvers

### State Management
- **Zustand**
  - Lightweight alternative to Redux
  - For global client state (cart, UI preferences, auth)
  - Persist middleware for localStorage

- **React Query (TanStack Query v5)**
  - Server state management
  - Automatic caching, refetching, background updates
  - Optimistic updates
  - Infinite queries for product listings

### Data Fetching
- **Supabase JS Client**
  - Real-time subscriptions (order updates, messages)
  - PostgreSQL queries via PostgREST
  - Built-in auth integration

- **fetch API** (native)
  - For external APIs (payment gateways, shipping providers)

### Authentication
- **Supabase Auth**
  - Email/password
  - Phone OTP (for Bangladesh users)
  - Magic links
  - Session management
  - Middleware protection for protected routes

### Payments
- **Stripe.js & Stripe Elements**
  - For international card payments
  - PCI compliant (card data never touches our server)

- **bKash SDK / API**
  - Bangladesh mobile wallet integration

- **SSLCommerz SDK**
  - Local card payments, bKash, Nagad aggregation

### File Uploads
- **Supabase Storage**
  - Direct uploads from client
  - Signed URLs for security
  - Automatic image resizing via Supabase transforms

- **React Dropzone**
  - Drag-and-drop file upload UI
  - Image preview before upload

### Internationalization (i18n)
- **next-intl**
  - For English/Bengali translations
  - Route-based locale switching
  - Message catalogs

### SEO & Analytics
- **next-seo**
  - Meta tags, Open Graph, Twitter Cards

- **Google Analytics 4**
  - Via gtag.js or @next/third-parties

- **Facebook Pixel** (optional)
  - For marketing campaigns

### Development Tools
- **ESLint**
  - Next.js config + custom rules
  - TypeScript integration

- **Prettier**
  - Code formatting
  - Tailwind CSS class sorting plugin

- **Husky + lint-staged**
  - Pre-commit hooks (linting, formatting, type checking)

### Testing
- **Vitest**
  - Unit tests for utilities, hooks, components

- **React Testing Library**
  - Component testing

- **Playwright**
  - E2E testing (critical user flows)

- **MSW (Mock Service Worker)**
  - API mocking for tests

---

## 2. Backend - Supabase

### Database
- **PostgreSQL 15+**
  - Supabase managed instance
  - Row Level Security (RLS) for multi-tenant security
  - Full-text search (tsvector)
  - Trigram indexes for fuzzy search
  - JSONB columns for flexible data

### Authentication & Authorization
- **Supabase Auth**
  - JWT-based sessions
  - RLS policies enforce data access
  - Custom claims (user role)

### Storage
- **Supabase Storage**
  - S3-compatible object storage
  - Buckets:
    - `product-images` (public)
    - `artisan-documents` (private, KYC docs)
    - `review-images` (public)
    - `message-attachments` (private)
  - RLS on storage for access control

### Realtime
- **Supabase Realtime**
  - PostgreSQL change data capture (CDC)
  - WebSocket subscriptions for:
    - New messages in conversations
    - Order status updates
    - Admin notifications

### Edge Functions
- **Supabase Edge Functions (Deno)**
  - For server-side logic that can't be done in database
  - Use cases:
    - Payment webhook handlers (Stripe, bKash, SSLCommerz)
    - Send emails/SMS (via Twilio, SendGrid)
    - Generate PDFs (invoices, packing slips)
    - Currency conversion (external API integration)
    - Scheduled jobs (payout generation, reminders)

### External APIs & Integrations
- **Stripe API**
  - Payment Intents (for one-time payments)
  - Stripe Connect (for artisan payouts)
  - Webhooks (payment confirmations, disputes)

- **bKash Merchant API**
  - Payment creation, execution
  - B2C payouts to artisans

- **SSLCommerz API**
  - Payment gateway for cards/wallets

- **Twilio / Bangladesh SMS Gateway**
  - OTP for phone verification
  - Order notifications

- **SendGrid / Resend**
  - Transactional emails (order confirmations, password resets)

- **DHL/FedEx Shipping API**
  - Rate quotes
  - Label generation
  - Tracking

- **Pathao/Sundarban Courier API**
  - Local Bangladesh delivery

- **Exchange Rate API**
  - For real-time BDT ↔ USD/EUR/GBP conversion

---

## 3. Mobile App - React Native (Expo)

### Framework
- **Expo SDK 50+**
  - Managed workflow (for simplicity)
  - EAS Build (for native builds)
  - EAS Update (OTA updates)

- **React Native 0.73+**
  - Latest stable version

- **TypeScript**
  - Shared types with web app

### Navigation
- **Expo Router**
  - File-based routing (similar to Next.js)
  - Deep linking support
  - Typed routes

### Styling
- **React Native StyleSheet** (built-in)
  - NO NativeWind (as per your requirement)
  - Centralized design tokens (colors, spacing, fonts)
  - Shared theme object

- **React Native Reanimated**
  - For smooth animations (60 FPS)

- **React Native Gesture Handler**
  - For swipes, pan gestures

### State & Data
- **Zustand** (same as web)
  - Shared store logic where possible

- **TanStack Query** (React Query)
  - Same patterns as web

- **Supabase JS Client**
  - Same backend, same queries

### Forms
- **React Hook Form** (mobile compatible)

- **Zod** (validation)

### UI Components
- **Custom components** (built with StyleSheet)
  - Button, Input, Card, Modal, etc.
  - Design system matching web app

- **React Native Paper** (optional, for Material Design)
  - Only if needed for specific components

### Native Features
- **Expo Camera**
  - For product photo uploads

- **Expo Image Picker**
  - Gallery access

- **Expo Notifications**
  - Push notifications (FCM for Android, APNs for iOS)

- **Expo SecureStore**
  - Secure token storage

- **Expo Linking**
  - Deep links (from email/SMS)

### Payments
- **Stripe React Native SDK**
  - For international buyers using mobile app

- **bKash SDK** (if available for React Native)
  - Or web view integration

### Deployment
- **EAS Build**
  - Android: Google Play Store
  - iOS: Apple App Store

- **EAS Submit**
  - Automated submission to stores

- **EAS Update**
  - OTA updates for JS changes (no app store approval needed)

---

## 4. DevOps & Infrastructure

### Hosting
- **Vercel**
  - Next.js web app deployment
  - Edge functions
  - Automatic HTTPS
  - Preview deployments for PRs
  - Global CDN

- **Supabase Cloud**
  - Database, Auth, Storage, Realtime
  - Pro plan (for production)

### Domain & DNS
- **Cloudflare**
  - DNS management
  - DDoS protection
  - Web Application Firewall (WAF)

### CI/CD
- **GitHub Actions**
  - Automated testing on PR
  - Deploy to Vercel on merge to main
  - Build mobile app with EAS

### Monitoring & Logging
- **Sentry**
  - Error tracking (web + mobile)
  - Performance monitoring

- **Logtail / Betterstack**
  - Centralized logging for Edge Functions

- **Supabase Logs**
  - Database query logs
  - Auth logs

### Analytics
- **PostHog** (optional)
  - Product analytics
  - Feature flags
  - Session replay

- **Google Analytics 4**
  - Marketing analytics

### Security
- **Cloudflare WAF**
  - OWASP Top 10 protection

- **Supabase RLS**
  - Database-level security

- **Rate Limiting**
  - Via Vercel Edge Config or Upstash Redis

- **OWASP ZAP**
  - Security testing in CI/CD

### Backups
- **Supabase Daily Backups**
  - Automatic (included in Pro plan)
  - Point-in-time recovery

- **Supabase Storage Backups**
  - Weekly sync to separate S3 bucket

---

## 5. Development Environment

### Required Tools
- **Node.js 20 LTS**
- **pnpm** (package manager, faster than npm)
- **Git**
- **Docker** (for local Supabase)
- **Supabase CLI** (for migrations, local dev)
- **VS Code** (recommended IDE)
  - Extensions: ESLint, Prettier, Tailwind IntelliSense, Prisma (if used)

### Local Development
- **Supabase Local**
  - Run full Supabase stack locally (DB, Auth, Storage, etc.)
  - Docker Compose setup

- **Turbopath (optional)**
  - Monorepo tooling if we split web/mobile/shared

### Environment Variables
```bash
# .env.local (web app)
NEXT_PUBLIC_SUPABASE_URL=
NEXT_PUBLIC_SUPABASE_ANON_KEY=
SUPABASE_SERVICE_ROLE_KEY= # Server-side only

# Payments
NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY=
STRIPE_SECRET_KEY=
BKASH_API_KEY=
BKASH_API_SECRET=
SSLCOMMERZ_STORE_ID=
SSLCOMMERZ_STORE_PASSWORD=

# Shipping
DHL_API_KEY=
PATHAO_API_KEY=

# Notifications
TWILIO_ACCOUNT_SID=
TWILIO_AUTH_TOKEN=
SENDGRID_API_KEY=

# Analytics
NEXT_PUBLIC_GA_ID=
```

---

## 6. Third-Party Services Summary

| Service | Purpose | Pricing Estimate |
|---------|---------|------------------|
| **Supabase Pro** | Database, Auth, Storage | $25/mo + usage |
| **Vercel Pro** | Web hosting | $20/mo |
| **Stripe** | International payments | 2.9% + $0.30 per transaction |
| **bKash Merchant** | Local payments | ~1.5% per transaction |
| **SSLCommerz** | Card payments (BD) | ~2% per transaction |
| **Twilio** | SMS (OTP) | $0.0075 per SMS (BD) |
| **SendGrid** | Email (transactional) | Free tier (100 emails/day) → $15/mo |
| **DHL API** | International shipping | Usage-based |
| **Pathao/Sundarban** | Local shipping | Per-delivery fee |
| **Sentry** | Error tracking | Free tier → $26/mo |
| **Expo EAS** | Mobile builds/updates | $29/mo |
| **Cloudflare** | DNS, CDN, WAF | Free tier sufficient initially |
| **GitHub** | Code hosting, CI/CD | Free for public/small teams |

**Total estimated monthly cost (early stage):** ~$150-250/mo
**At scale (1000 orders/month):** ~$500-1000/mo (mostly transaction fees)

---

## 7. Folder Structure - Web App (Next.js 15)

```
craftbangla-web/
├── .github/
│   └── workflows/
│       ├── ci.yml                 # Run tests, lint on PR
│       └── deploy.yml              # Deploy to Vercel
│
├── public/
│   ├── images/
│   │   ├── logo.svg
│   │   ├── hero-bg.jpg
│   │   └── placeholder-product.png
│   ├── fonts/                      # Bengali fonts (Noto Sans Bengali)
│   └── favicon.ico
│
├── src/
│   ├── app/                        # Next.js 15 App Router
│   │   ├── (public)/               # Public routes (no auth)
│   │   │   ├── page.tsx            # Homepage
│   │   │   ├── layout.tsx
│   │   │   ├── explore/
│   │   │   │   └── page.tsx        # Product catalog
│   │   │   ├── products/
│   │   │   │   └── [slug]/
│   │   │   │       └── page.tsx    # Product detail
│   │   │   ├── artisans/
│   │   │   │   └── [id]/
│   │   │   │       └── page.tsx    # Artisan profile
│   │   │   ├── categories/
│   │   │   │   └── [slug]/
│   │   │   │       └── page.tsx    # Category page
│   │   │   ├── stories/
│   │   │   │   ├── page.tsx        # Stories list
│   │   │   │   └── [slug]/
│   │   │   │       └── page.tsx    # Story detail
│   │   │   └── heritage/
│   │   │       ├── page.tsx
│   │   │       └── [slug]/
│   │   │           └── page.tsx
│   │   │
│   │   ├── (auth)/                 # Auth routes
│   │   │   ├── sign-in/
│   │   │   │   └── page.tsx
│   │   │   ├── sign-up/
│   │   │   │   └── page.tsx
│   │   │   ├── forgot-password/
│   │   │   │   └── page.tsx
│   │   │   └── verify-otp/
│   │   │       └── page.tsx
│   │   │
│   │   ├── (buyer)/                # Buyer-only routes
│   │   │   ├── layout.tsx          # Auth check middleware
│   │   │   ├── cart/
│   │   │   │   └── page.tsx
│   │   │   ├── checkout/
│   │   │   │   └── page.tsx
│   │   │   ├── orders/
│   │   │   │   ├── page.tsx        # Order history
│   │   │   │   └── [id]/
│   │   │   │       ├── page.tsx    # Order detail
│   │   │   │       └── review/
│   │   │   │           └── page.tsx
│   │   │   ├── wishlist/
│   │   │   │   └── page.tsx
│   │   │   ├── messages/
│   │   │   │   ├── page.tsx        # Inbox
│   │   │   │   └── [id]/
│   │   │   │       └── page.tsx    # Chat thread
│   │   │   └── settings/
│   │   │       └── page.tsx
│   │   │
│   │   ├── (artisan)/              # Artisan-only routes
│   │   │   ├── layout.tsx          # Artisan role check
│   │   │   ├── dashboard/
│   │   │   │   ├── page.tsx        # Overview
│   │   │   │   ├── products/
│   │   │   │   │   ├── page.tsx    # Product list
│   │   │   │   │   ├── new/
│   │   │   │   │   │   └── page.tsx
│   │   │   │   │   └── [id]/
│   │   │   │   │       ├── page.tsx # View
│   │   │   │   │       └── edit/
│   │   │   │   │           └── page.tsx
│   │   │   │   ├── orders/
│   │   │   │   │   ├── page.tsx
│   │   │   │   │   └── [id]/
│   │   │   │   │       └── page.tsx
│   │   │   │   ├── messages/
│   │   │   │   │   ├── page.tsx
│   │   │   │   │   └── [id]/
│   │   │   │   │       └── page.tsx
│   │   │   │   ├── payouts/
│   │   │   │   │   └── page.tsx
│   │   │   │   ├── reviews/
│   │   │   │   │   └── page.tsx
│   │   │   │   ├── analytics/
│   │   │   │   │   └── page.tsx
│   │   │   │   ├── verification/
│   │   │   │   │   └── page.tsx    # KYC upload
│   │   │   │   └── settings/
│   │   │   │       └── page.tsx
│   │   │   └── onboarding/
│   │   │       └── page.tsx        # First-time setup
│   │   │
│   │   ├── (admin)/                # Admin-only routes
│   │   │   ├── layout.tsx
│   │   │   ├── admin/
│   │   │   │   ├── page.tsx        # Dashboard
│   │   │   │   ├── artisans/
│   │   │   │   │   ├── page.tsx
│   │   │   │   │   └── [id]/
│   │   │   │   │       └── page.tsx
│   │   │   │   ├── products/
│   │   │   │   │   ├── page.tsx
│   │   │   │   │   └── [id]/
│   │   │   │   │       └── page.tsx
│   │   │   │   ├── orders/
│   │   │   │   │   ├── page.tsx
│   │   │   │   │   └── [id]/
│   │   │   │   │       └── page.tsx
│   │   │   │   ├── payouts/
│   │   │   │   │   └── page.tsx
│   │   │   │   ├── reviews/
│   │   │   │   │   └── page.tsx
│   │   │   │   ├── messages/
│   │   │   │   │   └── page.tsx
│   │   │   │   ├── content/
│   │   │   │   │   ├── heritage/
│   │   │   │   │   │   └── page.tsx
│   │   │   │   │   └── categories/
│   │   │   │   │       └── page.tsx
│   │   │   │   └── settings/
│   │   │   │       └── page.tsx
│   │   │
│   │   ├── api/                    # API routes
│   │   │   ├── auth/
│   │   │   │   └── [...supabase]/
│   │   │   │       └── route.ts    # Supabase auth helpers
│   │   │   ├── orders/
│   │   │   │   ├── create/
│   │   │   │   │   └── route.ts
│   │   │   │   └── [id]/
│   │   │   │       └── route.ts
│   │   │   ├── payments/
│   │   │   │   ├── stripe-intent/
│   │   │   │   │   └── route.ts
│   │   │   │   └── bkash-initiate/
│   │   │   │       └── route.ts
│   │   │   ├── webhooks/
│   │   │   │   ├── stripe/
│   │   │   │   │   └── route.ts
│   │   │   │   ├── bkash/
│   │   │   │   │   └── route.ts
│   │   │   │   └── sslcommerz/
│   │   │   │       └── route.ts
│   │   │   ├── shipping/
│   │   │   │   └── quote/
│   │   │   │       └── route.ts
│   │   │   ├── messages/
│   │   │   │   ├── send/
│   │   │   │   │   └── route.ts
│   │   │   │   └── conversations/
│   │   │   │       └── route.ts
│   │   │   └── reviews/
│   │   │       └── create/
│   │   │           └── route.ts
│   │   │
│   │   ├── layout.tsx              # Root layout
│   │   ├── globals.css             # Tailwind imports
│   │   ├── error.tsx               # Error boundary
│   │   ├── not-found.tsx           # 404 page
│   │   └── loading.tsx             # Global loading
│   │
│   ├── components/
│   │   ├── ui/                     # shadcn/ui components
│   │   │   ├── button.tsx
│   │   │   ├── input.tsx
│   │   │   ├── dialog.tsx
│   │   │   ├── dropdown-menu.tsx
│   │   │   ├── select.tsx
│   │   │   ├── toast.tsx
│   │   │   ├── form.tsx
│   │   │   ├── card.tsx
│   │   │   ├── badge.tsx
│   │   │   └── ... (other shadcn components)
│   │   │
│   │   ├── layout/
│   │   │   ├── Header.tsx
│   │   │   ├── Footer.tsx
│   │   │   ├── Sidebar.tsx
│   │   │   └── MobileNav.tsx
│   │   │
│   │   ├── product/
│   │   │   ├── ProductCard.tsx
│   │   │   ├── ProductGrid.tsx
│   │   │   ├── ProductDetail.tsx
│   │   │   ├── ProductImageGallery.tsx
│   │   │   ├── ProductFilters.tsx
│   │   │   └── ProductSearch.tsx
│   │   │
│   │   ├── artisan/
│   │   │   ├── ArtisanCard.tsx
│   │   │   ├── ArtisanProfileHeader.tsx
│   │   │   ├── ArtisanStats.tsx
│   │   │   └── VerificationBadge.tsx
│   │   │
│   │   ├── cart/
│   │   │   ├── CartItem.tsx
│   │   │   ├── CartSummary.tsx
│   │   │   └── MiniCart.tsx
│   │   │
│   │   ├── checkout/
│   │   │   ├── AddressForm.tsx
│   │   │   ├── PaymentMethodSelector.tsx
│   │   │   ├── ShippingOptions.tsx
│   │   │   ├── OrderSummary.tsx
│   │   │   └── FairTradeBreakdown.tsx
│   │   │
│   │   ├── orders/
│   │   │   ├── OrderCard.tsx
│   │   │   ├── OrderTimeline.tsx
│   │   │   ├── OrderStatus.tsx
│   │   │   └── TrackingInfo.tsx
│   │   │
│   │   ├── reviews/
│   │   │   ├── ReviewCard.tsx
│   │   │   ├── ReviewList.tsx
│   │   │   ├── ReviewForm.tsx
│   │   │   ├── ReviewSummary.tsx
│   │   │   └── RatingStars.tsx
│   │   │
│   │   ├── messaging/
│   │   │   ├── ConversationList.tsx
│   │   │   ├── MessageThread.tsx
│   │   │   ├── MessageBubble.tsx
│   │   │   ├── MessageInput.tsx
│   │   │   └── ChatHeader.tsx
│   │   │
│   │   ├── forms/
│   │   │   ├── ProductForm.tsx     # Artisan product creation
│   │   │   ├── ImageUpload.tsx
│   │   │   ├── RichTextEditor.tsx
│   │   │   └── CategorySelector.tsx
│   │   │
│   │   ├── admin/
│   │   │   ├── ApprovalQueue.tsx
│   │   │   ├── ArtisanReviewModal.tsx
│   │   │   ├── ProductReviewModal.tsx
│   │   │   ├── PayoutQueue.tsx
│   │   │   └── AnalyticsDashboard.tsx
│   │   │
│   │   └── common/
│   │       ├── LoadingSpinner.tsx
│   │       ├── EmptyState.tsx
│   │       ├── ErrorBoundary.tsx
│   │       ├── Pagination.tsx
│   │       ├── SearchBar.tsx
│   │       ├── LanguageToggle.tsx
│   │       └── CurrencySelector.tsx
│   │
│   ├── lib/
│   │   ├── supabase/
│   │   │   ├── client.ts           # Browser client
│   │   │   ├── server.ts           # Server client
│   │   │   ├── middleware.ts       # Auth middleware
│   │   │   └── queries/
│   │   │       ├── products.ts
│   │   │       ├── orders.ts
│   │   │       ├── artisans.ts
│   │   │       └── reviews.ts
│   │   │
│   │   ├── payments/
│   │   │   ├── stripe.ts
│   │   │   ├── bkash.ts
│   │   │   └── sslcommerz.ts
│   │   │
│   │   ├── shipping/
│   │   │   ├── dhl.ts
│   │   │   ├── pathao.ts
│   │   │   └── calculator.ts       # Shipping cost logic
│   │   │
│   │   ├── utils/
│   │   │   ├── currency.ts         # Conversion helpers
│   │   │   ├── format.ts           # Date, number formatting
│   │   │   ├── validation.ts       # Common validators
│   │   │   └── cn.ts               # Tailwind class merging
│   │   │
│   │   └── constants/
│   │       ├── routes.ts
│   │       ├── categories.ts
│   │       └── config.ts
│   │
│   ├── stores/                     # Zustand stores
│   │   ├── cartStore.ts
│   │   ├── authStore.ts
│   │   ├── uiStore.ts
│   │   └── currencyStore.ts
│   │
│   ├── hooks/
│   │   ├── useAuth.ts
│   │   ├── useCart.ts
│   │   ├── useProducts.ts
│   │   ├── useOrders.ts
│   │   ├── useMessages.ts
│   │   └── useMediaQuery.ts
│   │
│   ├── types/
│   │   ├── database.ts             # Auto-generated from Supabase
│   │   ├── api.ts
│   │   ├── product.ts
│   │   ├── order.ts
│   │   ├── user.ts
│   │   └── index.ts
│   │
│   └── middleware.ts               # Next.js middleware (auth)
│
├── supabase/
│   ├── migrations/                 # SQL migrations
│   │   ├── 20250117000001_initial_schema.sql
│   │   ├── 20250118000002_add_reviews.sql
│   │   └── ...
│   ├── functions/                  # Edge Functions
│   │   ├── send-email/
│   │   │   └── index.ts
│   │   ├── process-payment/
│   │   │   └── index.ts
│   │   └── generate-invoice/
│   │       └── index.ts
│   ├── seed.sql                    # Seed data
│   └── config.toml
│
├── tests/
│   ├── unit/
│   ├── integration/
│   └── e2e/
│       └── checkout.spec.ts
│
├── .env.local.example
├── .eslintrc.json
├── .prettierrc
├── next.config.js
├── tailwind.config.ts
├── tsconfig.json
├── package.json
└── README.md
```

---

## 8. Folder Structure - Mobile App (Expo)

```
craftbangla-mobile/
├── app/                            # Expo Router
│   ├── (public)/
│   │   ├── index.tsx               # Home
│   │   ├── explore.tsx
│   │   ├── product/
│   │   │   └── [id].tsx
│   │   └── artisan/
│   │       └── [id].tsx
│   │
│   ├── (auth)/
│   │   ├── sign-in.tsx
│   │   └── sign-up.tsx
│   │
│   ├── (buyer)/
│   │   ├── _layout.tsx
│   │   ├── cart.tsx
│   │   ├── orders.tsx
│   │   └── messages.tsx
│   │
│   ├── (artisan)/
│   │   ├── _layout.tsx
│   │   ├── dashboard.tsx
│   │   ├── products.tsx
│   │   ├── product-new.tsx
│   │   ├── orders.tsx
│   │   ├── payouts.tsx
│   │   └── verification.tsx
│   │
│   ├── _layout.tsx                 # Root layout
│   └── +not-found.tsx
│
├── src/
│   ├── components/
│   │   ├── ui/                     # Custom RN components
│   │   │   ├── Button.tsx
│   │   │   ├── Input.tsx
│   │   │   ├── Card.tsx
│   │   │   ├── Modal.tsx
│   │   │   └── Badge.tsx
│   │   │
│   │   ├── product/
│   │   │   ├── ProductCard.tsx
│   │   │   ├── ProductGrid.tsx
│   │   │   └── ImageGallery.tsx
│   │   │
│   │   ├── messaging/
│   │   │   ├── ConversationList.tsx
│   │   │   ├── MessageThread.tsx
│   │   │   └── MessageInput.tsx
│   │   │
│   │   └── common/
│   │       ├── LoadingSpinner.tsx
│   │       └── EmptyState.tsx
│   │
│   ├── lib/
│   │   ├── supabase.ts
│   │   ├── storage.ts              # SecureStore
│   │   └── notifications.ts
│   │
│   ├── stores/                     # Same Zustand stores
│   │   ├── cartStore.ts
│   │   └── authStore.ts
│   │
│   ├── hooks/
│   │   ├── useAuth.ts
│   │   └── useProducts.ts
│   │
│   ├── types/
│   │   └── index.ts
│   │
│   ├── styles/
│   │   ├── theme.ts                # Design tokens
│   │   ├── colors.ts
│   │   ├── spacing.ts
│   │   ├── typography.ts
│   │   └── common.ts               # Shared styles
│   │
│   └── utils/
│       ├── format.ts
│       └── validation.ts
│
├── assets/
│   ├── images/
│   ├── fonts/
│   └── icons/
│
├── .env.example
├── app.json
├── eas.json                        # EAS Build config
├── package.json
└── tsconfig.json
```

---

## 9. Shared Code Strategy

Since we're building both web and mobile, we can share:

### Option A: Monorepo (Recommended for larger teams)
- Use **Turborepo** or **Nx**
- Structure:
  ```
  craftbangla-monorepo/
  ├── apps/
  │   ├── web/                      # Next.js app
  │   └── mobile/                   # Expo app
  ├── packages/
  │   ├── types/                    # Shared TypeScript types
  │   ├── validation/               # Zod schemas
  │   ├── utils/                    # Pure functions
  │   └── supabase/                 # Supabase client config
  └── package.json                  # Root workspace
  ```

### Option B: Separate Repos (Simpler for small teams)
- Two repos: `craftbangla-web`, `craftbangla-mobile`
- Publish shared code as private npm packages
- Or copy-paste utilities (acceptable for MVP)

---

## 10. Design System Tokens

```typescript
// src/styles/theme.ts (both web & mobile)

export const colors = {
  // Brand
  primary: {
    50: '#f0fdf4',
    100: '#dcfce7',
    500: '#22c55e',  // Main green (Bangladesh heritage)
    600: '#16a34a',
    700: '#15803d',
  },
  secondary: {
    500: '#f59e0b',  // Warm amber (crafts)
    600: '#d97706',
  },
  // ... rest of palette
};

export const spacing = {
  xs: 4,
  sm: 8,
  md: 16,
  lg: 24,
  xl: 32,
  '2xl': 48,
};

export const typography = {
  fontFamily: {
    sans: 'Inter, Noto Sans Bengali, sans-serif',
    bengali: 'Noto Sans Bengali, sans-serif',
  },
  fontSize: {
    xs: 12,
    sm: 14,
    base: 16,
    lg: 18,
    xl: 20,
    '2xl': 24,
    '3xl': 30,
  },
};
```

This design system is used in:
- **Web:** Tailwind config (`tailwind.config.ts`)
- **Mobile:** StyleSheet variables (`src/styles/theme.ts`)

---

This tech stack provides:
✅ **Performance:** SSR, edge caching, optimized images
✅ **Developer Experience:** TypeScript, modern tooling, hot reload
✅ **Scalability:** Supabase auto-scales, Vercel Edge Functions
✅ **Security:** RLS, PCI-compliant payments, HTTPS everywhere
✅ **Maintainability:** Monorepo-ready, shared types, strict linting
✅ **Cost-Effective:** Free tiers for early stage, pay-as-you-grow

Ready to implement! 🚀
