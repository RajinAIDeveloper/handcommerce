# CraftBangla - Phase-by-Phase Development Plan

## Overview

**Development Approach:** Agile / Iterative
**Sprint Duration:** 2 weeks
**Total Estimated Timeline:** 16-20 weeks (4-5 months) to MVP
**Team Size Assumption:** 2-3 developers + 1 designer (or AI-assisted solo developer)

---

## PHASE 1: Foundation & Setup (Weeks 1-2)

### Goals
- Set up development environment
- Initialize Next.js and Supabase projects
- Implement basic authentication
- Create design system foundation

### Sprint 1.1: Project Initialization (Week 1)

#### Tasks
- [ ] **Environment Setup**
  - Install Node.js 20 LTS, pnpm, VS Code extensions
  - Set up GitHub repository with proper `.gitignore`
  - Configure ESLint, Prettier, Husky pre-commit hooks
  - Create `.env.local.example` with all required variables

- [ ] **Next.js 15 Project**
  - Initialize Next.js 15 with TypeScript, Tailwind CSS
  - Configure `next.config.js` (image domains, env vars)
  - Set up folder structure as per spec
  - Install core dependencies: `shadcn/ui`, `react-hook-form`, `zod`, `zustand`, `@tanstack/react-query`

- [ ] **Supabase Setup**
  - Create Supabase project (free tier initially)
  - Install Supabase CLI
  - Initialize local Supabase with Docker: `supabase init`, `supabase start`
  - Configure Supabase client (`lib/supabase/client.ts`, `lib/supabase/server.ts`)

- [ ] **Design System**
  - Install `shadcn/ui` components: Button, Input, Card, Dialog, Toast
  - Create `tailwind.config.ts` with custom colors (green for Bangladesh heritage)
  - Add Bengali font: Noto Sans Bengali to `public/fonts/`
  - Create theme tokens file: `lib/constants/theme.ts`

- [ ] **Deployment Setup**
  - Connect GitHub repo to Vercel
  - Set up preview deployments for PRs
  - Configure environment variables in Vercel dashboard

#### Testing & Validation
- [ ] Local dev server runs without errors: `npm run dev`
- [ ] Tailwind CSS applies correctly (test with a styled button)
- [ ] Supabase local instance accessible: `supabase status`
- [ ] Vercel deployment successful (shows "Hello World" Next.js page)

---

### Sprint 1.2: Authentication System (Week 2)

#### Tasks
- [ ] **Database Schema - Users**
  - Create migration: `supabase/migrations/20250117000001_initial_schema.sql`
  - Tables: `users`, `artisan_profiles`, `addresses`
  - Enable RLS on all tables
  - Write policies: users can view/update own data

- [ ] **Supabase Auth Integration**
  - Configure auth providers: email/password, phone OTP
  - Create auth middleware: `src/middleware.ts` (protect routes)
  - Create auth hooks: `hooks/useAuth.ts`

- [ ] **Sign Up/Sign In Pages**
  - `/sign-up/page.tsx`: Multi-step form
    - Step 1: Choose role (Artisan / Buyer)
    - Step 2: Email + password OR phone + OTP
    - Step 3: Basic profile info
  - `/sign-in/page.tsx`: Email/phone login with OTP option
  - Form validation with Zod schemas
  - Error handling (email exists, weak password, etc.)

- [ ] **Protected Routes**
  - Middleware redirects unauthenticated users to `/sign-in`
  - Role-based access: artisan routes check `role === 'artisan'`

- [ ] **Basic Profile Management**
  - `/settings/page.tsx`: View/edit name, email, phone
  - Avatar upload to Supabase Storage (bucket: `avatars`)

#### Testing & Validation
- [ ] **Unit Tests**
  - Zod validation schemas work correctly
  - Auth hooks return correct user data

- [ ] **Integration Tests**
  - Sign up creates user in database
  - Sign in returns valid session
  - Protected routes redirect when logged out
  - RLS prevents user A from reading user B's data

- [ ] **Manual E2E Test**
  - Complete sign-up flow as artisan
  - Log out, log in again
  - Try accessing `/artisan/dashboard` when logged in as buyer (should fail)

#### Sprint 1 Completion Criteria
✅ Users can sign up, log in, log out
✅ Artisan and buyer roles enforced
✅ Database schema deployed (local + production)
✅ Design system components reusable across project

---

## PHASE 2: Core Catalog & Product Management (Weeks 3-6)

### Goals
- Artisans can create and manage products
- Public catalog with search and filters
- Category system
- Admin product approval workflow

### Sprint 2.1: Product Data Model & Artisan Dashboard (Week 3)

#### Tasks
- [ ] **Database Migration - Products**
  - Tables: `categories`, `products`, `product_images`, `product_videos`, `product_variants`
  - Seed categories: Nokshi Katha, Jute, Leather, etc.
  - Indexes for search: GIN indexes on `title_en`, trigram for fuzzy search
  - RLS policies: artisans CRUD own products, public SELECT active products

- [ ] **Artisan Dashboard Layout**
  - `/artisan/dashboard/layout.tsx`: Sidebar navigation
    - Links: Overview, Products, Orders, Messages, Payouts, Settings
  - `/artisan/dashboard/page.tsx`: Overview stats
    - Total products, pending orders, pending earnings, reviews

- [ ] **Supabase Storage - Product Images**
  - Create bucket: `product-images` (public)
  - RLS policy: authenticated users can upload, public can read
  - Image upload utility: `lib/utils/uploadImage.ts` (with compression using `browser-image-compression`)

#### Testing & Validation
- [ ] Categories seeded correctly (8 categories)
- [ ] Artisan dashboard loads without errors
- [ ] Image upload to Supabase Storage works
- [ ] RLS: Artisan A cannot see Artisan B's draft products

---

### Sprint 2.2: Product Creation Form (Week 4)

#### Tasks
- [ ] **Product Form Component**
  - `/artisan/dashboard/products/new/page.tsx`
  - Multi-step form:
    1. Basic Info (title, category, description)
    2. Pricing & Inventory (price, stock, SKU)
    3. Shipping (weight, dimensions, export-ready toggle)
    4. Media (images, video)
    5. Story & Attributes (materials, sustainability tags, craft heritage)
  - Form state management: React Hook Form + Zod validation
  - Save as draft or submit for review

- [ ] **Image Gallery Upload**
  - Drag-and-drop with `react-dropzone`
  - Preview thumbnails
  - Reorder images, set primary
  - Max 8 images per product
  - Client-side compression before upload

- [ ] **Rich Text Editor (Optional)**
  - For product description
  - Use `react-markdown` + textarea (simpler) OR `tiptap` (WYSIWYG)

- [ ] **Create Product API**
  - Server action or API route: `app/api/products/create/route.ts`
  - Validate inputs
  - INSERT into `products` table (status = 'draft' or 'pending_approval')
  - INSERT product images
  - Return product ID

#### Testing & Validation
- [ ] **Form Validation**
  - Required fields enforced (title, category, price, weight)
  - Price >= 0
  - Images: min 1, max 8

- [ ] **Integration Test**
  - Submit form, check database: product created with correct data
  - Images saved to Supabase Storage, URLs in `product_images` table

- [ ] **Manual Test**
  - Create product as artisan
  - Draft saved correctly (can edit later)
  - Submit for review: status changes to `pending_approval`

---

### Sprint 2.3: Product List & Edit (Week 5)

#### Tasks
- [ ] **Product List Page**
  - `/artisan/dashboard/products/page.tsx`
  - Table/grid showing all artisan's products
  - Columns: Image, Title, Category, Price, Stock, Status, Actions
  - Filters: All / Draft / Pending / Active / Rejected
  - Sort: Newest, Oldest, Price
  - Pagination (20 per page)

- [ ] **Product Edit**
  - `/artisan/dashboard/products/[id]/edit/page.tsx`
  - Reuse product form component
  - Pre-fill with existing data
  - Update product via API
  - If product is `active`, major changes (price, category) trigger re-approval

- [ ] **Product Actions**
  - Pause product (remove from catalog, but keep data)
  - Delete product (soft delete: status = 'archived')

#### Testing & Validation
- [ ] Product list loads with correct data
- [ ] Edit form pre-fills correctly
- [ ] Update product saves changes
- [ ] Pagination works (if >20 products)

---

### Sprint 2.4: Public Catalog & Search (Week 6)

#### Tasks
- [ ] **Homepage**
  - `/page.tsx`: Hero section with CTA, featured products, featured artisans, categories
  - Use Supabase query to fetch `products` where `status = 'active'`

- [ ] **Explore Page (Product Catalog)**
  - `/explore/page.tsx`
  - Product grid (responsive: 1 col mobile, 3-4 cols desktop)
  - `ProductCard` component: image, title, price, artisan name, rating
  - Filters sidebar:
    - Category (checkboxes)
    - Price range (slider)
    - Sustainability tags
    - Rating (4+ stars, etc.)
  - Sort dropdown: Newest, Price Low-High, High-Low, Best Rating, Most Popular
  - Pagination or infinite scroll

- [ ] **Product Detail Page**
  - `/products/[slug]/page.tsx`
  - Product image gallery (primary image + thumbnails)
  - Title, price, rating, artisan mini-card
  - Description (EN/BN toggle)
  - Materials, sustainability tags
  - "Add to Cart" button (handled in next phase)
  - "Message Artisan" button (messaging in later phase)
  - Reviews section (placeholder for now)

- [ ] **Search Functionality**
  - Global search bar in header
  - Full-text search using Supabase:
    ```sql
    SELECT * FROM products
    WHERE to_tsvector('english', title_en || ' ' || description_en)
      @@ plainto_tsquery('search term')
    ```
  - Fuzzy search using pg_trgm for typo tolerance

- [ ] **Category Pages**
  - `/categories/[slug]/page.tsx`
  - Filtered product list for that category
  - Category hero image, description

#### Testing & Validation
- [ ] **Performance Test**
  - Catalog page loads in <2 seconds (with 100+ products)
  - Images lazy-loaded

- [ ] **Search Test**
  - Search "nokshi katha" returns relevant products
  - Fuzzy search works: "nokhsi" still finds "nokshi katha"

- [ ] **Filter Test**
  - Select category → products filtered
  - Price range slider → results update
  - Combine filters → correct intersection

- [ ] **Responsive Test**
  - Mobile view: 1 column grid, filters in drawer
  - Desktop: 4 columns, sidebar filters

#### Sprint 2 Completion Criteria
✅ Artisans can create, edit, manage products
✅ Public can browse, search, filter products
✅ Category system functional
✅ Product detail pages show all info
✅ Image uploads work reliably

---

## PHASE 3: Admin Approval & Verification (Weeks 7-8)

### Goals
- Admin can verify artisans (KYC)
- Admin can approve/reject products
- Artisan receives notifications

### Sprint 3.1: Artisan Verification (Week 7)

#### Tasks
- [ ] **KYC Upload Page**
  - `/artisan/verification/page.tsx`
  - Upload NID front/back
  - Upload craft sample photos (min 3)
  - Trade license (optional)
  - Video introduction (optional)
  - Submit for review

- [ ] **Admin Artisan Review**
  - `/admin/artisans/page.tsx`: List all artisans
  - Filter: Pending / Approved / Rejected
  - `/admin/artisans/[id]/page.tsx`: Review details
    - View profile, documents, samples
    - Approve button → sets `kyc_status = 'approved'`, sends notification
    - Reject button → modal for reason, sets `kyc_status = 'rejected'`

- [ ] **Notifications System**
  - Create `notifications` table
  - Function: `createNotification(user_id, title, message, action_url)`
  - Artisan receives in-app notification when verified
  - Email notification via Supabase Edge Function (SendGrid)

#### Testing & Validation
- [ ] Artisan uploads documents → saved in `artisan_verification_documents`
- [ ] Admin approves → `kyc_status` updates, notification created
- [ ] Artisan sees "Verified" badge on profile

---

### Sprint 3.2: Product Approval (Week 8)

#### Tasks
- [ ] **Admin Product Queue**
  - `/admin/products/page.tsx`
  - Filter: Pending Approval / All / Rejected
  - Sort by: Oldest first (FIFO)

- [ ] **Product Review Modal**
  - Click product → modal with full details
  - Checklist:
    - Images quality ✓
    - Description adequate ✓
    - Price reasonable ✓
    - Category correct ✓
    - No spam/prohibited items ✓
  - Actions:
    - Approve → `status = 'active'`, notification to artisan
    - Reject → select reason (dropdown + text), notification
    - Request Changes → artisan can edit, resubmit

- [ ] **Artisan Notification**
  - "Your product [name] is now live!"
  - Click → goes to public product page

#### Testing & Validation
- [ ] Admin sees pending products
- [ ] Approve → product appears in public catalog
- [ ] Reject → artisan notified with reason
- [ ] Product edit after approval → re-enters approval queue (if major changes)

#### Sprint 3 Completion Criteria
✅ Full KYC verification workflow
✅ Product approval system functional
✅ Notifications working (in-app + email)

---

## PHASE 4: Shopping Cart & Checkout (Weeks 9-11)

### Goals
- Buyers can add products to cart
- Checkout flow with address, shipping, payment
- Local payments (bKash, SSLCommerz)

### Sprint 4.1: Cart Functionality (Week 9)

#### Tasks
- [ ] **Cart State Management**
  - Zustand store: `stores/cartStore.ts`
  - Actions: `addItem`, `removeItem`, `updateQuantity`, `clearCart`
  - Persist to localStorage (for guests) or sync to DB (for logged-in users)

- [ ] **Cart Page**
  - `/cart/page.tsx`
  - List cart items (image, title, price, quantity selector, remove button)
  - Group items by artisan (multi-vendor support)
  - Cart summary: subtotal, shipping (estimate), total
  - "Proceed to Checkout" button

- [ ] **Mini Cart**
  - Header component shows cart item count
  - Dropdown with cart summary on hover

- [ ] **Add to Cart**
  - Product detail page: "Add to Cart" button
  - Variant selection (if product has variants)
  - Quantity input
  - Toast notification: "Added to cart"

#### Testing & Validation
- [ ] Add product → cart count updates
- [ ] Quantity change → subtotal updates
- [ ] Remove item → cart updates
- [ ] Cart persists across page reloads (localStorage)
- [ ] Guest cart merges with user cart on login

---

### Sprint 4.2: Checkout - Address & Shipping (Week 10)

#### Tasks
- [ ] **Checkout Page - Step 1: Address**
  - `/checkout/page.tsx`
  - Show saved addresses (if user has any)
  - "Add New Address" form
    - Fields: Name, phone, address lines, district, area, postal code
    - Validation: Bangladesh phone format, required fields
  - Select default address or choose from list

- [ ] **Checkout - Step 2: Shipping Method**
  - Calculate shipping cost based on:
    - Destination district
    - Total cart weight (sum of products)
  - Show options:
    - Sundarban Courier: ৳120 (3-5 days)
    - Pathao Express: ৳150 (1-2 days)
  - User selects method

- [ ] **Shipping Calculator Function**
  - `lib/shipping/calculator.ts`
  - Logic:
    ```typescript
    function calculateShipping(district: string, weightGrams: number): number {
      // Simple matrix for now, later integrate courier APIs
      const baseRate = district === 'Dhaka' ? 60 : 120;
      const perKg = 40;
      return baseRate + Math.ceil(weightGrams / 1000) * perKg;
    }
    ```

- [ ] **Order Summary Component**
  - Shows items, prices, shipping, total
  - Fair trade breakdown (expandable):
    - Artisan earns: 85%
    - Platform fee: 15%

#### Testing & Validation
- [ ] Address validation works (required fields)
- [ ] Shipping cost calculated correctly
- [ ] Order summary shows correct totals

---

### Sprint 4.3: Payment Integration - bKash (Week 11)

#### Tasks
- [ ] **bKash Merchant Account**
  - Register for bKash merchant account (sandbox first)
  - Get API credentials (username, password, app_key, app_secret)

- [ ] **Payment API Route**
  - `/api/payments/bkash-initiate/route.ts`
  - Create bKash payment:
    ```typescript
    // Get bKash token
    const tokenRes = await fetch('https://tokenized.sandbox.bka.sh/v1.2.0-beta/tokenized/checkout/token/grant', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json', username, password },
      body: JSON.stringify({ app_key, app_secret })
    });
    const { id_token } = await tokenRes.json();

    // Create payment
    const paymentRes = await fetch('https://tokenized.sandbox.bka.sh/v1.2.0-beta/tokenized/checkout/create', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json', authorization: id_token, 'x-app-key': app_key },
      body: JSON.stringify({
        amount: totalAmount,
        currency: 'BDT',
        intent: 'sale',
        merchantInvoiceNumber: orderNumber,
        callbackURL: `${process.env.NEXT_PUBLIC_URL}/api/webhooks/bkash`
      })
    });
    const { paymentID, bkashURL } = await paymentRes.json();
    return { paymentID, redirectURL: bkashURL };
    ```

- [ ] **Checkout - Step 3: Payment**
  - Payment method selector:
    - bKash (default)
    - Nagad (future)
    - Card (SSLCommerz)
    - Cash on Delivery
  - "Place Order & Pay" button
  - On click:
    1. Create order in DB (status = 'pending_payment')
    2. Call `/api/payments/bkash-initiate`
    3. Redirect to bKash payment page

- [ ] **bKash Callback Webhook**
  - `/api/webhooks/bkash/route.ts`
  - Verify payment status
  - Execute payment (finalize transaction)
  - Update order status = 'paid'
  - Redirect buyer to order confirmation page

- [ ] **Order Confirmation Page**
  - `/orders/[id]/success/page.tsx`
  - "Order Confirmed!" message
  - Order details, estimated delivery
  - Download invoice button (future)

#### Testing & Validation
- [ ] **Sandbox Test**
  - Place order with bKash sandbox
  - Payment redirect works
  - Payment callback updates order status
  - Order confirmation page loads

- [ ] **Error Handling**
  - Payment fails → order status stays 'pending_payment'
  - User can retry payment

#### Sprint 4 Completion Criteria
✅ Full cart-to-checkout flow
✅ Address management
✅ Shipping calculation
✅ bKash payment integration (sandbox)
✅ Order confirmation

---

## PHASE 5: Order Management & Fulfillment (Weeks 12-13)

### Goals
- Artisans receive order notifications
- Artisans can accept/reject orders
- Order tracking for buyers
- Shipping integration (basic)

### Sprint 5.1: Artisan Order Management (Week 12)

#### Tasks
- [ ] **Order Notification System**
  - When order is paid:
    - Create notification for artisan(s)
    - Send push notification (if mobile app ready, otherwise email)
    - Send SMS: "New order! ৳X,XXX earning. Check dashboard."

- [ ] **Artisan Orders Page**
  - `/artisan/dashboard/orders/page.tsx`
  - Tabs: New, In Progress, Shipped, Completed
  - Order cards: order number, buyer name (first name only), items, total, status
  - Click to view details

- [ ] **Order Detail Page (Artisan)**
  - `/artisan/dashboard/orders/[id]/page.tsx`
  - Order info: items, quantities, buyer address, earnings
  - Timeline: Ordered → Confirmed → Preparing → Shipped → Delivered
  - Actions:
    - Accept Order (24h window)
    - Reject Order (select reason)
    - Mark as Preparing
    - Mark as Ready for Pickup
    - Mark as Shipped (enter tracking number)

- [ ] **Order Status Update API**
  - `/api/orders/[id]/update-status/route.ts`
  - Validate: only artisan of this order can update
  - Update `order_items.status`
  - Create `order_events` entry
  - Send notification to buyer

#### Testing & Validation
- [ ] Artisan sees new orders
- [ ] Accept order → buyer notified
- [ ] Reject order → refund initiated (future)
- [ ] Status updates reflect in buyer's order page

---

### Sprint 5.2: Buyer Order Tracking (Week 13)

#### Tasks
- [ ] **Buyer Orders Page**
  - `/orders/page.tsx`
  - List all orders (newest first)
  - Filters: All, In Transit, Delivered, Cancelled
  - Order cards: thumbnail, order number, total, status badge

- [ ] **Order Detail Page (Buyer)**
  - `/orders/[id]/page.tsx`
  - Order summary: items, prices, shipping address
  - Order timeline (visual stepper component)
  - Artisan contact: "Message Artisan" button
  - Tracking info (if shipped): tracking number, courier name
  - Actions:
    - Cancel Order (if not shipped yet)
    - Request Return (if delivered, within 7 days)
    - Leave Review (if delivered)

- [ ] **Order Timeline Component**
  - Visual progress: Ordered → Confirmed → Shipped → Out for Delivery → Delivered
  - Show timestamps for each step
  - Real-time updates (Supabase Realtime subscription)

- [ ] **Courier Tracking Integration (Optional for MVP)**
  - Fetch tracking events from Pathao/Sundarban API
  - Display location updates

#### Testing & Validation
- [ ] Buyer sees order history
- [ ] Order detail shows correct status
- [ ] Timeline updates in real-time when artisan updates status
- [ ] "Message Artisan" button creates conversation (next phase)

#### Sprint 5 Completion Criteria
✅ Artisans can manage orders
✅ Buyers can track orders
✅ Order status updates work end-to-end
✅ Notifications sent at each stage

---

## PHASE 6: Messaging & Custom Orders (Weeks 14-15)

### Goals
- Buyer ↔ Artisan messaging
- Custom order requests
- Admin moderation of messages

### Sprint 6.1: Messaging System (Week 14)

#### Tasks
- [ ] **Database Tables**
  - Already created: `conversations`, `conversation_participants`, `messages`

- [ ] **Conversation Initiation**
  - Product page: "Message Artisan" button
  - On click:
    - Check if conversation exists (product context, buyer + artisan)
    - If no → create conversation + participants
    - Redirect to `/messages/[conversation_id]`

- [ ] **Messages Inbox**
  - `/messages/page.tsx` (buyer and artisan both access)
  - List conversations: other user name, last message preview, timestamp, unread badge
  - Filter: All, Unread

- [ ] **Chat Thread**
  - `/messages/[id]/page.tsx`
  - Message bubbles: left (other user), right (current user)
  - Input field at bottom with send button
  - Image attachment support (optional for MVP)
  - Real-time updates: Supabase Realtime subscription on `messages` table

- [ ] **Send Message API**
  - `/api/messages/send/route.ts`
  - Validate: sender is participant
  - INSERT message
  - Update conversation `last_message_at`
  - Increment unread count for other participant
  - Send notification (push/email)

- [ ] **Real-time Subscription**
  - `useMessages` hook:
    ```typescript
    supabase
      .channel(`conversation-${conversationId}`)
      .on('postgres_changes', { event: 'INSERT', schema: 'public', table: 'messages', filter: `conversation_id=eq.${conversationId}` }, (payload) => {
        // Append new message to state
      })
      .subscribe();
    ```

#### Testing & Validation
- [ ] "Message Artisan" creates conversation
- [ ] Send message → appears in real-time for other user
- [ ] Unread count updates
- [ ] Notifications sent when new message received

---

### Sprint 6.2: Custom Order Requests (Week 15)

#### Tasks
- [ ] **Custom Order Request Form**
  - Artisan profile page: "Request Custom Order" button
  - Modal with form:
    - What do you want made? (textarea)
    - Upload reference images (up to 3)
    - Preferred deadline (date picker)
    - Budget range (optional)
  - Submit creates `custom_order_requests` record + conversation

- [ ] **Artisan Custom Order View**
  - `/artisan/dashboard/custom-orders/page.tsx`
  - List pending requests
  - Click to view details → opens conversation
  - "Send Quote" button in conversation:
    - Input quoted price, notes
    - Submit → updates `custom_order_requests` with quote

- [ ] **Buyer Custom Order Management**
  - `/custom-orders/page.tsx` (buyer)
  - List all requests: pending, quoted, accepted, rejected
  - View quote details
  - Accept quote → creates unlisted product, proceeds to checkout
  - Reject quote → status = 'rejected', can message to negotiate

#### Testing & Validation
- [ ] Custom order request creates conversation
- [ ] Artisan can send quote
- [ ] Buyer can accept quote → checkout flow works

#### Sprint 6 Completion Criteria
✅ Real-time messaging functional
✅ Custom order request workflow complete
✅ Notifications working for messages

---

## PHASE 7: Reviews & Ratings (Week 16)

### Goals
- Buyers can leave reviews after delivery
- Reviews displayed on product pages
- Artisans can respond to reviews

### Sprint 7.1: Review System (Week 16)

#### Tasks
- [ ] **Leave Review**
  - Order detail page: "Rate & Review" button (enabled after delivery)
  - Review form modal:
    - 5-star rating (required)
    - Review title (optional)
    - Review text (optional, min 20 chars)
    - Upload photos (up to 5)
    - Recommendation tags (checkboxes)
  - Submit creates `reviews` record

- [ ] **Display Reviews**
  - Product page: "Reviews" section
  - Review summary card: avg rating, total reviews, distribution (5★, 4★, etc.)
  - Review list with pagination
  - Sort: Most recent, Highest rating, Most helpful
  - Filter: By star rating, With photos, Verified purchase

- [ ] **Review Card Component**
  - Shows: rating stars, title, reviewer name (first name only), date, comment, photos
  - "Helpful" button (upvote)
  - Artisan response (if any)

- [ ] **Artisan Response**
  - `/artisan/dashboard/reviews/page.tsx`: List all reviews
  - Click review → "Respond" button
  - Text area (max 500 chars)
  - Submit → saves `artisan_response`

- [ ] **Update Aggregate Ratings**
  - Trigger on review insert/update:
    - Recalculate `products.rating_avg` and `rating_count`
    - Recalculate `artisan_profiles.rating_avg` and `rating_count`

#### Testing & Validation
- [ ] Review submission creates record
- [ ] Product page shows correct avg rating
- [ ] Artisan response appears under review
- [ ] "Helpful" votes increment correctly

#### Sprint 7 Completion Criteria
✅ Full review system functional
✅ Ratings update product/artisan aggregates
✅ Artisan can respond to reviews

---

## PHASE 8: International Payments & Stripe Connect (Week 17)

### Goals
- International buyers can pay in USD/EUR/GBP
- Stripe Connect for automated commission splits
- Currency conversion

### Sprint 8.1: Stripe Integration (Week 17)

#### Tasks
- [ ] **Stripe Connect Onboarding**
  - `/artisan/dashboard/settings/page.tsx`: "Connect Stripe" button
  - API route: `/api/stripe/connect-account/route.ts`
    - Create Stripe Connect account (type: Express)
    - Generate account link (onboarding URL)
  - Redirect artisan to Stripe onboarding
  - On completion: webhook updates `stripe_connect_account_id`

- [ ] **Currency Selector**
  - Header component: dropdown (BDT, USD, EUR, GBP)
  - Store in Zustand `currencyStore`
  - Convert prices using live exchange rate API (e.g., exchangerate-api.com)
  - Display price: `$29.99 USD` (converted from ৳3,200)

- [ ] **Stripe Payment Intent**
  - Checkout page: if currency != BDT, use Stripe
  - `/api/payments/stripe-intent/route.ts`
    - Create PaymentIntent with `application_fee_amount` (15%)
    - For single artisan: use `transfer_data` to auto-transfer to artisan
    - For multi-artisan: manual transfers after payment

- [ ] **Stripe Elements UI**
  - Checkout page: embed Stripe card element
  - Use `@stripe/stripe-js` and `@stripe/react-stripe-js`
  - Collect card details securely
  - Confirm payment on submit

- [ ] **Stripe Webhook**
  - `/api/webhooks/stripe/route.ts`
  - Handle events: `payment_intent.succeeded`, `payment_intent.payment_failed`, `charge.dispute.created`
  - Update order status
  - Send confirmations

#### Testing & Validation
- [ ] **Sandbox Test**
  - Use Stripe test mode
  - Place order in USD, pay with test card (4242 4242 4242 4242)
  - Payment succeeds, order marked paid
  - Commission auto-deducted, artisan portion transferred to Connect account

- [ ] **Multi-Currency Test**
  - Switch currency to EUR, verify price converts correctly
  - Checkout in EUR works

#### Sprint 8 Completion Criteria
✅ Stripe Connect onboarding functional
✅ International payments working
✅ Commission split automated

---

## PHASE 9: Payout System & Admin Tools (Week 18)

### Goals
- Automated payout generation (for local payments)
- Admin dashboard for platform management
- Analytics

### Sprint 9.1: Payout Management (Week 18 Part 1)

#### Tasks
- [ ] **Payout Generation Script**
  - Supabase Edge Function: `/supabase/functions/generate-payouts/index.ts`
  - Scheduled via cron (every Monday)
  - Logic:
    - For each artisan with pending earnings > ৳500:
      - SUM artisan_earnings from delivered order_items where payout_id IS NULL
      - CREATE payout record
      - UPDATE order_items SET payout_id
  - Send notification to artisan: "Payout of ৳X,XXX is being processed"

- [ ] **Admin Payout Queue**
  - `/admin/payouts/page.tsx`
  - List pending payouts
  - View details: artisan, amount, period, payment method
  - Actions:
    - Approve payout → calls bKash API or exports bank CSV
    - Reject payout (if fraud detected)

- [ ] **bKash B2C Payout**
  - `/api/payouts/bkash-transfer/route.ts`
  - Use bKash Disbursement API to send funds to artisan's bKash number
  - On success: mark payout status = 'paid'

- [ ] **Artisan Payout History**
  - `/artisan/dashboard/payouts/page.tsx`
  - List all payouts: pending, processing, paid, failed
  - Download payout statement (PDF)

#### Testing & Validation
- [ ] Payout generation runs correctly (test with manual trigger first)
- [ ] Admin approves payout → bKash transfer initiated (sandbox)
- [ ] Artisan sees payout history

---

### Sprint 9.2: Admin Dashboard & Analytics (Week 18 Part 2)

#### Tasks
- [ ] **Admin Dashboard**
  - `/admin/page.tsx`
  - KPIs:
    - Total GMV (Gross Merchandise Value)
    - Active artisans, pending verifications
    - Active products, pending approvals
    - Orders today/this week/this month
    - Revenue (commission) this month
  - Charts: Sales over time (line chart), Top categories (pie chart)

- [ ] **Analytics Integration**
  - Google Analytics 4 setup
  - Track events: product views, add to cart, checkout start, purchase
  - Use `@next/third-parties/google` for Next.js integration

- [ ] **Admin Reports**
  - Export orders to CSV
  - Export artisan earnings report
  - Export commission report (for accounting)

#### Testing & Validation
- [ ] Admin dashboard loads with correct data
- [ ] Analytics events fire correctly (check GA debug mode)
- [ ] CSV exports work

#### Sprint 9 Completion Criteria
✅ Payout system automated
✅ Admin dashboard functional
✅ Basic analytics implemented

---

## PHASE 10: Mobile App Development (Weeks 19-22)

### Goals
- Build React Native (Expo) app
- Focus on artisan-first features (product upload, order management)
- Buyer features (browse, track orders)

### Sprint 10.1: Mobile Setup & Auth (Week 19)

#### Tasks
- [ ] **Initialize Expo Project**
  - `npx create-expo-app craftbangla-mobile --template blank-typescript`
  - Install dependencies: Expo Router, Supabase JS, Zustand, React Query
  - Configure `app.json`, `eas.json`

- [ ] **Folder Structure**
  - Set up as per spec: `app/`, `src/components/`, `src/styles/`, etc.

- [ ] **Design System (Mobile)**
  - Create `src/styles/theme.ts` with color, spacing, typography tokens
  - Match web app design
  - Create base components: Button, Input, Card with StyleSheet

- [ ] **Supabase Auth (Mobile)**
  - Configure Supabase client
  - Sign in/sign up screens
  - OTP verification screen
  - Store session in Expo SecureStore

#### Testing & Validation
- [ ] App runs on iOS simulator and Android emulator
- [ ] Auth flow works (sign up, log in, log out)

---

### Sprint 10.2: Artisan Mobile Features (Week 20)

#### Tasks
- [ ] **Dashboard Screen**
  - Stats cards: products, orders, earnings
  - Quick actions: Add product, View orders

- [ ] **Product List Screen**
  - FlatList of artisan's products
  - Pull-to-refresh

- [ ] **Add Product Screen**
  - Form with react-hook-form
  - Camera integration (Expo Camera) for product photos
  - Image picker for gallery
  - Upload to Supabase Storage
  - Submit product

- [ ] **Order List Screen**
  - Tabs: New, In Progress, Completed
  - Order cards

- [ ] **Order Detail Screen**
  - Order info, buyer address
  - Action buttons: Accept, Mark as Shipped
  - Update order status

#### Testing & Validation
- [ ] Artisan can upload product with camera
- [ ] Images upload successfully
- [ ] Order status updates sync with web app

---

### Sprint 10.3: Buyer Mobile Features (Week 21)

#### Tasks
- [ ] **Home Screen**
  - Featured products, categories

- [ ] **Product Catalog**
  - Infinite scroll FlatList
  - Product cards

- [ ] **Product Detail Screen**
  - Image gallery (swipeable)
  - Add to cart

- [ ] **Cart Screen**
  - Cart items, quantities
  - Checkout button (deep link to web checkout or in-app webview)

- [ ] **Order Tracking Screen**
  - Order list
  - Order detail with timeline

#### Testing & Validation
- [ ] Browse products works smoothly
- [ ] Cart syncs between mobile and web
- [ ] Order tracking shows correct status

---

### Sprint 10.4: Push Notifications & Polish (Week 22)

#### Tasks
- [ ] **Push Notifications**
  - Expo Notifications setup (FCM for Android, APNs for iOS)
  - Register device token on login
  - Store in database (`notification_tokens` table)
  - Send push from Edge Function when order/message received
  - Handle notification tap → deep link to relevant screen

- [ ] **App Polish**
  - Loading states, error handling
  - Empty states (no products, no orders)
  - Pull-to-refresh on lists
  - Offline support (React Query cache)

- [ ] **EAS Build**
  - Configure `eas.json`
  - Build APK for Android (internal testing)
  - Build for iOS (TestFlight)

#### Testing & Validation
- [ ] Push notifications received and tappable
- [ ] App works offline (shows cached data)
- [ ] APK/IPA builds successfully

#### Sprint 10 Completion Criteria
✅ Mobile app feature-complete (artisan + buyer basics)
✅ Push notifications working
✅ App ready for beta testing

---

## PHASE 11: Testing, Bug Fixes & Launch Prep (Weeks 23-24)

### Goals
- Comprehensive testing (unit, integration, E2E)
- Bug fixes and performance optimization
- Security audit
- Launch preparation

### Sprint 11.1: Testing & QA (Week 23)

#### Tasks
- [ ] **Unit Tests**
  - Utilities (currency conversion, date formatting)
  - Validation schemas (Zod)
  - Hooks (useAuth, useCart)
  - Target: 80%+ code coverage on critical paths

- [ ] **Integration Tests**
  - API routes (orders, payments, messaging)
  - Database queries (Supabase functions)
  - Use Vitest + MSW for API mocking

- [ ] **E2E Tests (Playwright)**
  - Critical user journeys:
    1. Sign up as artisan → verify → create product → admin approves → product live
    2. Sign up as buyer → browse → add to cart → checkout → pay (bKash sandbox) → order confirmed
    3. Artisan receives order → accepts → marks shipped
    4. Buyer leaves review
  - Run in CI/CD (GitHub Actions)

- [ ] **Performance Testing**
  - Lighthouse audit: target 90+ on Performance, Accessibility, Best Practices, SEO
  - Image optimization (Next.js Image component, Supabase transforms)
  - Bundle size analysis (`@next/bundle-analyzer`)
  - Reduce JS bundle (code splitting, tree shaking)

- [ ] **Security Audit**
  - OWASP ZAP scan
  - Check RLS policies (no data leaks)
  - Environment variables not exposed to client
  - Rate limiting on API routes (prevent abuse)
  - SQL injection prevention (parameterized queries, Supabase safe by default)

#### Testing & Validation
- [ ] All tests pass
- [ ] Lighthouse score: 90+
- [ ] No security vulnerabilities found

---

### Sprint 11.2: Bug Fixes & Launch Prep (Week 24)

#### Tasks
- [ ] **Bug Triage**
  - Review all open issues
  - Prioritize: Critical (blocker), High (launch-dependent), Medium, Low
  - Fix critical and high bugs

- [ ] **Cross-Browser Testing**
  - Chrome, Firefox, Safari, Edge
  - Mobile browsers: iOS Safari, Chrome Android

- [ ] **Legal & Compliance**
  - Terms of Service page
  - Privacy Policy page
  - Cookie consent banner (if using analytics)
  - GDPR compliance (if targeting EU)

- [ ] **Launch Checklist**
  - [ ] Domain registered and DNS configured
  - [ ] SSL certificate (Vercel auto-provisions)
  - [ ] Production environment variables set (Vercel, Supabase)
  - [ ] Database migrations run on production
  - [ ] Seed data (categories) in production
  - [ ] Payment gateways in live mode (bKash, Stripe)
  - [ ] Email/SMS sending configured (SendGrid, Twilio live credentials)
  - [ ] Monitoring set up (Sentry, analytics)
  - [ ] Backup strategy tested (Supabase daily backups enabled)
  - [ ] Load testing (simulate 100 concurrent users)
  - [ ] Soft launch to limited users (beta testers, friends, family)
  - [ ] Collect feedback, iterate

- [ ] **Documentation**
  - README for developers
  - Deployment guide
  - API documentation (if exposing APIs)
  - User guides (how to create product, how to order, etc.)

#### Testing & Validation
- [ ] All critical bugs fixed
- [ ] Site loads on all major browsers
- [ ] Production deployment successful
- [ ] Payment test transaction in live mode

#### Sprint 11 Completion Criteria
✅ Platform stable and tested
✅ Ready for public launch
✅ Monitoring and backups in place

---

## LAUNCH (Week 25+)

### Launch Day Tasks
- [ ] Final smoke test on production
- [ ] Announce on social media, Bangladeshi tech communities
- [ ] Monitor error logs (Sentry)
- [ ] Monitor server load (Vercel analytics)
- [ ] Be ready for hotfixes

### Post-Launch (Weeks 26-28)
- [ ] Collect user feedback
- [ ] Prioritize feature requests
- [ ] Iterate based on data

### Future Features (Backlog)
- [ ] Wishlist/favorites (already in schema)
- [ ] Advanced analytics for artisans (sales trends, customer demographics)
- [ ] Bulk/wholesale ordering (B2B portal)
- [ ] Subscription boxes (curated crafts monthly)
- [ ] Artisan training programs (videos, webinars)
- [ ] Affiliate/referral program
- [ ] Mobile app wallet (store platform credit)
- [ ] Multi-language (add more languages beyond EN/BN)
- [ ] AR preview (view product in your room using phone camera)
- [ ] AI-powered product recommendations
- [ ] Sustainability certificates/badges

---

## Summary Timeline

| Phase | Weeks | Focus | Deliverables |
|-------|-------|-------|--------------|
| **1** | 1-2 | Foundation | Auth, database, design system |
| **2** | 3-6 | Catalog | Product CRUD, public catalog, search |
| **3** | 7-8 | Admin | Artisan verification, product approval |
| **4** | 9-11 | Commerce | Cart, checkout, payments (bKash) |
| **5** | 12-13 | Fulfillment | Order management, tracking |
| **6** | 14-15 | Messaging | Chat, custom orders |
| **7** | 16 | Reviews | Review system |
| **8** | 17 | International | Stripe Connect, multi-currency |
| **9** | 18 | Payouts | Automated payouts, admin dashboard |
| **10** | 19-22 | Mobile | React Native app (Expo) |
| **11** | 23-24 | QA & Launch | Testing, bug fixes, deployment |
| **Launch** | 25 | Go Live | Public launch |

**Total:** ~24 weeks (~6 months) from start to public launch

---

## Testing Strategy (Comprehensive)

### Unit Tests (Vitest + React Testing Library)
**What to test:**
- Utilities (date formatting, currency conversion, slug generation)
- Validation schemas (Zod)
- Custom hooks (useAuth, useCart, useProducts)
- Pure functions (shipping calculator, commission calculator)

**Coverage goal:** 80%+ on utilities and business logic

**Example:**
```typescript
// lib/utils/currency.test.ts
import { convertCurrency } from './currency';

describe('convertCurrency', () => {
  it('converts BDT to USD correctly', () => {
    expect(convertCurrency(3200, 'BDT', 'USD', 110)).toBeCloseTo(29.09);
  });

  it('handles same currency', () => {
    expect(convertCurrency(100, 'BDT', 'BDT', 110)).toBe(100);
  });
});
```

### Integration Tests
**What to test:**
- API routes (orders, payments, messaging)
- Database queries (Supabase RLS, triggers)
- Supabase Edge Functions

**Tools:** Vitest + MSW (Mock Service Worker) for API mocking

**Example:**
```typescript
// app/api/orders/create/route.test.ts
import { POST } from './route';

describe('POST /api/orders/create', () => {
  it('creates order with valid data', async () => {
    const req = new Request('http://localhost:3000/api/orders/create', {
      method: 'POST',
      body: JSON.stringify({ /* order data */ })
    });
    const res = await POST(req);
    expect(res.status).toBe(200);
    const json = await res.json();
    expect(json.order_id).toBeDefined();
  });
});
```

### E2E Tests (Playwright)
**Critical user journeys:**

1. **Artisan Onboarding to Product Live**
   - Sign up → verify email → complete profile → upload KYC → admin approves → create product → admin approves → product appears in catalog

2. **Buyer Purchase Flow**
   - Browse → search → view product → add to cart → checkout → enter address → select shipping → pay (bKash sandbox) → order confirmed

3. **Order Fulfillment**
   - Artisan sees new order → accepts → marks shipped → buyer sees tracking → marks delivered → buyer leaves review

4. **Messaging**
   - Buyer messages artisan → artisan replies → buyer receives notification

**Example:**
```typescript
// tests/e2e/checkout.spec.ts
import { test, expect } from '@playwright/test';

test('buyer can complete checkout', async ({ page }) => {
  await page.goto('/sign-in');
  await page.fill('input[name="email"]', 'buyer@test.com');
  await page.fill('input[name="password"]', 'password123');
  await page.click('button[type="submit"]');

  await page.goto('/explore');
  await page.click('text=Nokshi Kantha Bedspread');
  await page.click('text=Add to Cart');
  await page.goto('/checkout');

  // Fill address
  await page.fill('input[name="full_name"]', 'Test Buyer');
  await page.fill('input[name="phone"]', '01712345678');
  // ... more fields

  // Select payment
  await page.click('text=bKash');
  await page.click('text=Place Order & Pay');

  // Redirect to bKash (in test, we mock or use sandbox)
  await expect(page).toHaveURL(/bka\.sh/);
});
```

### Performance Testing
- **Lighthouse CI:** Run on every PR, fail if score < 90
- **Load testing:** Use k6 or Artillery to simulate 100+ concurrent users during checkout
- **Database query performance:** Use Supabase slow query log, optimize with indexes

### Security Testing
- **OWASP ZAP:** Automated scan for SQL injection, XSS, CSRF
- **Manual penetration testing:** Attempt to access other users' data via RLS bypass
- **Dependency scanning:** `npm audit`, Dependabot alerts

### Acceptance Testing
- **User Acceptance Testing (UAT):** Beta testers (artisans, buyers) test real workflows
- **Accessibility testing:** Screen reader (NVDA, JAWS), keyboard navigation, WCAG 2.1 AA compliance
- **Internationalization testing:** Switch to Bengali, verify all text translates correctly

---

## Validation Criteria Per Phase

### Phase 1
- ✅ User can sign up as artisan or buyer
- ✅ Login persists across sessions
- ✅ Protected routes redirect unauthenticated users
- ✅ Database deployed with RLS enabled

### Phase 2
- ✅ Artisan can create product with images
- ✅ Product appears in catalog after admin approval
- ✅ Search returns relevant results
- ✅ Filters work (category, price, tags)

### Phase 3
- ✅ Artisan KYC documents uploaded and reviewed by admin
- ✅ Admin can approve/reject products with feedback
- ✅ Notifications sent on approval/rejection

### Phase 4
- ✅ Buyer can add items to cart, update quantities
- ✅ Cart persists across sessions
- ✅ Checkout calculates shipping correctly
- ✅ bKash payment completes successfully (sandbox)
- ✅ Order created in database with correct data

### Phase 5
- ✅ Artisan receives notification when order is placed
- ✅ Artisan can update order status
- ✅ Buyer sees order status updates in real-time
- ✅ Order timeline displays correctly

### Phase 6
- ✅ Buyer and artisan can send messages
- ✅ Messages appear in real-time
- ✅ Custom order request creates conversation
- ✅ Artisan can send quote, buyer can accept

### Phase 7
- ✅ Buyer can leave review after delivery
- ✅ Review appears on product page
- ✅ Product rating updates correctly
- ✅ Artisan can respond to review

### Phase 8
- ✅ Artisan completes Stripe Connect onboarding
- ✅ International buyer can pay in USD/EUR/GBP
- ✅ Commission split happens automatically
- ✅ Artisan receives payout to Stripe account

### Phase 9
- ✅ Payout generated weekly for artisans
- ✅ Admin approves payout, funds transferred via bKash
- ✅ Artisan sees payout history
- ✅ Admin dashboard shows correct KPIs

### Phase 10
- ✅ Mobile app runs on iOS and Android
- ✅ Artisan can upload product from mobile camera
- ✅ Push notifications work
- ✅ Buyer can browse and track orders

### Phase 11
- ✅ All E2E tests pass
- ✅ Lighthouse score >= 90
- ✅ No critical security vulnerabilities
- ✅ Production deployment successful

---

## Risk Mitigation

| Risk | Likelihood | Impact | Mitigation |
|------|------------|--------|------------|
| **Payment gateway integration issues** | Medium | High | Start with sandbox early, thorough testing, fallback to manual payment recording |
| **Supabase RLS misconfiguration** | High | Critical | Write RLS tests, manual penetration testing, review policies with security expert |
| **Slow database queries at scale** | Medium | Medium | Add indexes early, monitor slow queries, use Supabase query optimizer |
| **Image upload failures** | Low | Medium | Implement retry logic, error handling, max file size limits |
| **Artisan onboarding friction** | High | High | Simple KYC process, clear instructions, phone/WhatsApp support |
| **Low international adoption** | Medium | Medium | Focus on local market first, add international later, invest in SEO and marketing |
| **Commission disputes** | Low | Medium | Transparent breakdown on every order, clear terms of service, dispute resolution process |
| **Scalability issues** | Low | High | Supabase auto-scales, Vercel edge functions, load testing before launch, plan for CDN/caching |

---

This development plan is AI-executable with clear tasks, validation criteria, and testing strategies. Each sprint can be implemented independently by following the detailed specifications. 🚀
