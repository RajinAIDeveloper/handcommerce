# CraftBangla - Complete AI Development Blueprint

> **"Alibaba + Etsy for Bangladeshi Handicrafts"**
>
> A global marketplace empowering 73,500+ Bangladeshi artisans to reach local and international buyers, with fair trade practices, transparent pricing, and automated commission splits.

---

## 🎯 Vision

CraftBangla connects skilled artisans in rural Bangladesh with conscious consumers worldwide, showcasing the rich heritage of Nokshi Katha, jute products, leather goods, pottery, and more. The platform ensures 85% of earnings go directly to artisans while providing them with tools for growth, global exposure, and financial independence.

---

## 📚 Documentation Structure

This repository contains a **complete, AI-executable development blueprint** for building CraftBangla from scratch. All documentation is organized for easy navigation:

### Core Documents

| Document | Purpose | Key Contents |
|----------|---------|--------------|
| **[CRAFTBANGLA_BLUEPRINT.md](./CRAFTBANGLA_BLUEPRINT.md)** | Complete platform specification | User roles, feature matrix, detailed workflows (onboarding, orders, payments, messaging, reviews) |
| **[DATABASE_SCHEMA.sql](./DATABASE_SCHEMA.sql)** | Complete database schema | 30+ tables, RLS policies, triggers, indexes, views, sample queries |
| **[TECH_STACK.md](./TECH_STACK.md)** | Technology specifications | Next.js 15, Supabase, Stripe, bKash, Expo, folder structures for web/mobile |
| **[DEVELOPMENT_PHASES.md](./DEVELOPMENT_PHASES.md)** | Phase-by-phase implementation plan | 11 phases, 24 weeks, detailed sprints, testing criteria, validation checklists |

### Quick Links

- **User Workflows:** [View detailed flows](./CRAFTBANGLA_BLUEPRINT.md#3-complete-workflows) for artisan onboarding, product creation, order fulfillment, messaging, reviews, and payments
- **Database Design:** [Full schema with RLS](./DATABASE_SCHEMA.sql) - ready to deploy to Supabase
- **Folder Structure:** [Web app](./TECH_STACK.md#7-folder-structure---web-app-nextjs-15) | [Mobile app](./TECH_STACK.md#8-folder-structure---mobile-app-expo)
- **Development Timeline:** [24-week roadmap](./DEVELOPMENT_PHASES.md#summary-timeline) from foundation to launch

---

## 🚀 Tech Stack

### Web Application
- **Framework:** Next.js 15 (App Router, React Server Components)
- **Language:** TypeScript
- **Styling:** Tailwind CSS + shadcn/ui
- **State:** Zustand + TanStack Query
- **Backend:** Supabase (PostgreSQL, Auth, Storage, Realtime)

### Mobile Application
- **Framework:** Expo (React Native)
- **Navigation:** Expo Router
- **Styling:** React Native StyleSheet (NO NativeWind, as requested)

### Payments & Services
- **Local:** bKash, Nagad, SSLCommerz
- **International:** Stripe + Stripe Connect
- **Shipping:** Pathao, Sundarban (local), DHL, FedEx (international)
- **Notifications:** Twilio (SMS), SendGrid (Email), Expo Push (Mobile)

### Infrastructure
- **Hosting:** Vercel (web), Supabase Cloud (backend), EAS (mobile builds)
- **Monitoring:** Sentry (errors), Google Analytics (analytics)
- **CI/CD:** GitHub Actions

**Estimated Monthly Cost:**
- **Early stage:** $150-250/month
- **At scale (1000 orders/month):** $500-1000/month

---

## 👥 User Roles

### 1. **Artisans** (Primary Users)
- **Profile:** Rural craftspeople with limited tech literacy, primarily mobile users
- **Capabilities:**
  - Create and manage product listings
  - Upload images via mobile camera
  - Receive and fulfill orders
  - Communicate with buyers via messaging
  - Track earnings and receive automated payouts (weekly/bi-weekly)
  - View analytics (sales trends, top products, customer demographics)

### 2. **Local Buyers** (Bangladesh)
- **Profile:** Urban middle class, values authenticity
- **Capabilities:**
  - Browse verified handmade products
  - Read artisan stories and craft heritage
  - Pay via bKash, Nagad, or cards
  - Fast local shipping (1-5 days)
  - Track orders in real-time
  - Leave reviews and ratings

### 3. **International Buyers**
- **Profile:** Conscious consumers (US, UK, EU, Middle East)
- **Capabilities:**
  - Multi-currency (USD, EUR, GBP)
  - Transparent customs/duty estimates
  - DHL/FedEx shipping (7-14 days)
  - Stripe secure payments
  - Custom order requests
  - Fair trade transparency (see artisan earnings breakdown)

### 4. **Platform Admins**
- **Capabilities:**
  - Verify artisan KYC (NID, craft samples)
  - Approve/reject products for quality control
  - Manage disputes and refunds
  - Process payouts to artisans
  - View analytics dashboard (GMV, commissions, growth metrics)

---

## 💡 Core Features

### Artisan Features
✅ **One-click KYC:** Upload NID + craft samples for verification
✅ **Mobile-first product creation:** Camera upload, simple forms
✅ **Automated commission split:** 85% to artisan, 15% to platform
✅ **Real-time order notifications:** SMS, push, email
✅ **Payout automation:** Weekly bKash/bank transfers
✅ **Stripe Connect:** For international sales (auto-conversion to BDT)

### Buyer Features
✅ **Verified artisan profiles:** See stories, village, craft heritage
✅ **Full-text search:** Find products by name, material, category
✅ **Sustainability filters:** Eco-friendly, jute, natural dyes
✅ **Fair trade breakdown:** See exactly how much artisan earns
✅ **Real-time chat:** Ask questions before purchase
✅ **Custom orders:** Request specific designs, colors, sizes

### Platform Differentiators
✅ **Craft stories:** Video/photo essays on techniques (nokshi katha stitching, jute weaving)
✅ **Heritage articles:** Cultural education on each craft's history
✅ **Export training:** Packaging guidelines for artisans
✅ **Multi-vendor cart:** Order from multiple artisans in one checkout
✅ **Commission transparency:** Buyers see artisan earnings on every order

---

## 🗓️ Development Timeline (24 Weeks)

| **Phase** | **Weeks** | **Focus** | **Key Deliverables** |
|-----------|-----------|-----------|----------------------|
| **Phase 1** | 1-2 | Foundation | Auth system, database schema, design system |
| **Phase 2** | 3-6 | Catalog | Product CRUD, public catalog, search/filters |
| **Phase 3** | 7-8 | Admin Tools | Artisan verification, product approval workflows |
| **Phase 4** | 9-11 | Commerce | Cart, checkout, bKash payment integration |
| **Phase 5** | 12-13 | Fulfillment | Order management, tracking, shipping |
| **Phase 6** | 14-15 | Messaging | Real-time chat, custom order requests |
| **Phase 7** | 16 | Reviews | Rating system, artisan responses |
| **Phase 8** | 17 | International | Stripe Connect, multi-currency |
| **Phase 9** | 18 | Payouts | Automated payouts, admin dashboard |
| **Phase 10** | 19-22 | Mobile App | React Native (Expo) for artisans & buyers |
| **Phase 11** | 23-24 | QA & Launch | Testing, security audit, deployment |

**Launch Week:** Week 25
**Post-Launch:** Iterate based on user feedback

[View detailed sprint breakdown →](./DEVELOPMENT_PHASES.md)

---

## 🏗️ How to Use This Blueprint

This documentation is designed to be **executed by AI coding assistants** (Claude, GitHub Copilot, GPT Engineer) or followed by human developers.

### For AI Agents:
1. Start with [DEVELOPMENT_PHASES.md](./DEVELOPMENT_PHASES.md) → Sprint 1.1
2. Follow tasks sequentially
3. Use [DATABASE_SCHEMA.sql](./DATABASE_SCHEMA.sql) to set up database
4. Reference [TECH_STACK.md](./TECH_STACK.md) for folder structure and dependencies
5. Validate each sprint using the testing criteria

### For Human Developers:
1. **Read:** [CRAFTBANGLA_BLUEPRINT.md](./CRAFTBANGLA_BLUEPRINT.md) for full context
2. **Set up:** Follow Phase 1 in [DEVELOPMENT_PHASES.md](./DEVELOPMENT_PHASES.md)
3. **Build:** Work through sprints week by week
4. **Deploy:** Use deployment checklist in Phase 11

### Sample Sprint (Phase 1, Sprint 1.1):
```bash
# Week 1: Project Initialization
npx create-next-app@latest craftbangla-web --typescript --tailwind --app
cd craftbangla-web
pnpm install @supabase/supabase-js @supabase/auth-helpers-nextjs
pnpm install zustand @tanstack/react-query zod react-hook-form

# Initialize Supabase
npx supabase init
npx supabase start

# Apply database schema
npx supabase db reset
psql -h localhost -p 54322 -U postgres < ../DATABASE_SCHEMA.sql

# Run dev server
pnpm dev
```

---

## 📊 Database Overview

**Total Tables:** 30+
**Key Entities:**
- `users`, `artisan_profiles`, `products`, `orders`, `reviews`, `messages`, `payouts`

**Security:** Row Level Security (RLS) enforced on all tables
**Search:** Full-text search (tsvector) + fuzzy search (pg_trgm)
**Real-time:** Supabase Realtime for messages, order updates, notifications

[View complete schema →](./DATABASE_SCHEMA.sql)

---

## 🧪 Testing Strategy

### Unit Tests (Vitest)
- Utilities, validation schemas, custom hooks
- **Target:** 80%+ coverage on business logic

### Integration Tests
- API routes, database queries, Supabase Edge Functions
- **Tools:** Vitest + MSW (API mocking)

### E2E Tests (Playwright)
- Critical user journeys:
  - Artisan: Sign up → verify → create product → get approved
  - Buyer: Browse → add to cart → checkout → pay → track order
  - Full order cycle: Order → fulfill → deliver → review

### Performance
- **Lighthouse:** Score >= 90 (required for every PR)
- **Load testing:** 100+ concurrent users (k6 or Artillery)

### Security
- **OWASP ZAP:** Automated vulnerability scanning
- **Manual penetration testing:** Attempt RLS bypass

[View detailed testing plan →](./DEVELOPMENT_PHASES.md#testing-strategy-comprehensive)

---

## 🔐 Security Considerations

✅ **Row Level Security (RLS):** Every table has policies preventing unauthorized access
✅ **PCI Compliance:** Card data handled by Stripe (never touches our servers)
✅ **Environment Variables:** Secrets in `.env.local` (never committed)
✅ **Rate Limiting:** Prevent API abuse (Vercel Edge Config)
✅ **XSS Protection:** Input sanitization, CSP headers
✅ **SQL Injection:** Supabase uses parameterized queries
✅ **HTTPS Everywhere:** Enforced by Vercel and Cloudflare

---

## 💰 Business Model

### Commission Structure
- **Local orders:** 15% platform fee
- **International orders:** 15% platform fee
- **Artisan receives:** 85% of product price
- **Shipping:** Paid by buyer (not part of commission)

### Example Breakdown (Local Order):
```
Product Price: ৳3,200
Shipping: ৳120
Total: ৳3,320

Artisan Earns: ৳2,720 (85% of ৳3,200)
Platform Fee: ৳480 (15%)
Buyer Pays: ৳3,320 (product + shipping)
```

### Payout Schedule
- **Local payments (bKash/Nagad):** Weekly payouts every Monday
- **International (Stripe Connect):** Automatic transfer after each sale
- **Minimum threshold:** ৳500 (to avoid processing fees for small amounts)

---

## 🌍 Multi-Language Support

- **Primary:** English (EN)
- **Secondary:** Bengali (BN)
- **Implementation:** next-intl for web, i18n-js for mobile
- **Coverage:** UI text, product titles, descriptions, categories

---

## 📱 Mobile App Highlights

- **Artisan-first design:** Easy product upload via camera
- **Push notifications:** Real-time order updates
- **Offline support:** Cached data via React Query
- **Platform:** iOS & Android (built with Expo)
- **Built-in styles:** React Native StyleSheet (NO NativeWind)

[View mobile structure →](./TECH_STACK.md#8-folder-structure---mobile-app-expo)

---

## 🎨 Design System

### Colors
- **Primary:** Green (#22c55e) - Represents Bangladesh heritage
- **Secondary:** Amber (#f59e0b) - Warm, craft-focused
- **Accent:** Red (#ef4444) - For CTAs

### Typography
- **Sans:** Inter (web), System font (mobile)
- **Bengali:** Noto Sans Bengali
- **Sizes:** 12px (xs) to 30px (3xl)

### Components
- **shadcn/ui (web):** Button, Input, Dialog, Card, Toast, Form, etc.
- **Custom (mobile):** Built with StyleSheet, matching web design

[View full theme tokens →](./TECH_STACK.md#10-design-system-tokens)

---

## 🤝 Contributing (Future)

Once the MVP is live, contributions are welcome! Areas for contribution:
- Additional payment gateways (Rocket, Upay)
- More shipping providers
- Localization (add more languages)
- Mobile app improvements
- Admin analytics dashboards

---

## 📄 License

*To be determined* (Suggest: MIT for open-source or proprietary for commercial)

---

## 🙋 FAQ

### Why focus on Bangladesh?
Bangladesh has 73,500+ handicraft businesses (98% small-scale) with $29-43M annual exports but lacks a unified digital platform. This is an untapped $750B+ global market.

### How is this different from Etsy?
- **Geography-focused:** Only Bangladeshi crafts (authentic, curated)
- **Fair trade:** Transparent earnings breakdown shown to buyers
- **Education:** Craft heritage articles, artisan stories
- **Artisan-first:** Mobile-optimized for rural users with limited tech skills

### Why Supabase over custom backend?
- **Speed:** Database, auth, storage, realtime in one platform
- **Security:** Built-in RLS for multi-tenant apps
- **Scalability:** Auto-scales with PostgreSQL replication
- **Cost-effective:** Free tier for MVP, pay-as-you-grow

### Can this be built by one person?
Yes, with AI assistance! This blueprint is designed for solo developers using Claude/Copilot. Estimated:
- **Solo + AI:** 4-6 months to MVP
- **2-3 developers:** 3-4 months to MVP
- **Full team (5+):** 2-3 months to MVP

---

## 🚀 Getting Started

Ready to build? Start here:

1. **Read the blueprint:** [CRAFTBANGLA_BLUEPRINT.md](./CRAFTBANGLA_BLUEPRINT.md)
2. **Set up your environment:** [Phase 1, Sprint 1.1](./DEVELOPMENT_PHASES.md#sprint-11-project-initialization-week-1)
3. **Deploy the database:** Copy [DATABASE_SCHEMA.sql](./DATABASE_SCHEMA.sql) to Supabase
4. **Follow the sprints:** Work through [DEVELOPMENT_PHASES.md](./DEVELOPMENT_PHASES.md) week by week

---

## 📞 Contact & Support

**For questions about this blueprint:**
- GitHub Issues (recommended)
- Email: [your-email] (if making this public)

**For platform support (post-launch):**
- Artisan support: WhatsApp / Phone (Bengali)
- Buyer support: In-app chat, Email

---

## ⭐ Acknowledgments

- **Inspiration:** Alibaba's artisan empowerment model + Etsy's handmade marketplace
- **Market Research:** Bangladesh Export Promotion Bureau, DHL trade reports
- **Tech Stack:** Vercel, Supabase, Stripe teams for excellent documentation

---

**Built with ❤️ for Bangladeshi artisans**

*Let's empower 73,500+ craftspeople to reach the world* 🌍🇧🇩

---

## 🗂️ Document Map

```
.
├── README.md                       ← You are here
├── CRAFTBANGLA_BLUEPRINT.md        ← Full platform specification
├── DATABASE_SCHEMA.sql             ← Complete database schema
├── TECH_STACK.md                   ← Technology & folder structure
└── DEVELOPMENT_PHASES.md           ← Phase-by-phase implementation plan
```

**Total pages:** ~150 pages of comprehensive documentation

---

**Last Updated:** 2025-01-17
**Version:** 1.0 (MVP Specification)
**Status:** Ready for Implementation ✅
