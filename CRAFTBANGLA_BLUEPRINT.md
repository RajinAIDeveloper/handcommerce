# CraftBangla - Complete Development Blueprint

## Executive Summary

**Platform Name:** CraftBangla
**Tagline:** "Global Marketplace for Bangladeshi Handmade Crafts"
**Vision:** Empower Bangladeshi artisans with global reach, transparent pricing, and fair trade practices

### Core Objectives
1. **Artisan Empowerment** - Free platform for 73,500+ Bangladeshi handicraft businesses to reach global markets
2. **Buyer Trust** - Authentic, verified handmade products with transparent pricing and artisan stories
3. **Cultural Preservation** - Showcase heritage crafts (Nokshi Katha, jute, leather, pottery, bamboo)
4. **Fair Economics** - 80-85% earnings to artisans, automated commission splits
5. **Global Reach** - Multi-currency, international shipping, localized experience

---

## 1. User Roles & Personas

### 1.1 Artisan (Primary User)
**Profile:**
- Rural/semi-urban craftspeople in Bangladesh
- 98% are small household operations
- Limited tech literacy, primarily mobile users
- Need simple, visual interfaces
- Languages: Bengali (primary), some English

**Key Needs:**
- Easy product upload via mobile camera
- Clear visibility into earnings
- Simple order management
- Fair pricing and timely payouts
- Training on packaging/export requirements

**Success Metrics:**
- Products uploaded per month
- Orders received and fulfilled
- Average rating
- Earnings growth
- Time to first sale

### 1.2 Local Buyer (Bangladesh)
**Profile:**
- Urban middle class in Dhaka, Chattogram, Sylhet
- Age 25-45, tech-savvy
- Values authenticity and supporting local artisans
- Prefers bKash/Nagad for payments

**Key Needs:**
- Browse authentic handmade products
- Read artisan stories
- Fast local delivery
- Easy returns
- Product authenticity guarantee

**Success Metrics:**
- Purchase frequency
- Average order value
- Review submission rate
- Repeat purchase rate

### 1.3 International Buyer
**Profile:**
- Conscious consumers in US, UK, EU, Middle East
- Age 30-55, higher income
- Values fair trade, sustainability, cultural products
- Willing to pay premium for authenticity

**Key Needs:**
- Cultural context and craft stories
- Transparent pricing breakdown
- Clear shipping/duty information
- Secure international payments
- Custom order capabilities

**Success Metrics:**
- Conversion rate
- Cart abandonment rate
- Custom order requests
- Cross-border repeat purchases

### 1.4 Platform Admin
**Profile:**
- Internal team managing platform operations
- Handles verification, disputes, quality control
- Manages payouts and commissions

**Key Needs:**
- Artisan verification workflows
- Product approval queues
- Order dispute resolution
- Financial reporting and payout management
- Analytics dashboards

**Success Metrics:**
- Verification turnaround time
- Dispute resolution time
- Platform GMV (Gross Merchandise Value)
- Commission revenue
- Active artisan growth rate

---

## 2. Complete Feature Matrix by Role

### 2.1 ARTISAN Features

#### Profile & Onboarding
- [ ] Registration with phone OTP (Bangladesh numbers)
- [ ] Email verification option
- [ ] Artisan profile creation (studio name, bio, village/district)
- [ ] Profile photo and cover image upload
- [ ] Craft specialization selection (multi-select)
- [ ] KYC document upload (NID front/back, craft samples)
- [ ] Bank/bKash details for payouts
- [ ] Stripe Connect onboarding (for international sales)
- [ ] Packaging training module (video guides)
- [ ] Verification status tracking

#### Product Management
- [ ] Create product (title EN/BN, description, pricing)
- [ ] Upload multiple product images (up to 8)
- [ ] Add product videos (craft process, story)
- [ ] Set variants (size, color, custom options)
- [ ] Inventory management
- [ ] Weight and dimensions for shipping
- [ ] Mark as "export-ready"
- [ ] Sustainability tags (jute, natural dye, eco-packaging)
- [ ] Materials list
- [ ] Customization options toggle
- [ ] Bulk edit products
- [ ] Duplicate product feature
- [ ] Draft/Publish workflow
- [ ] Product analytics (views, favorites, conversion)

#### Order Management
- [ ] Real-time order notifications (mobile push)
- [ ] Order details view
- [ ] Accept/reject orders (24-hour window)
- [ ] Mark as "preparing"
- [ ] Mark as "ready for pickup"
- [ ] Upload shipping label
- [ ] Mark as "shipped" with tracking
- [ ] Order timeline view
- [ ] Buyer communication thread
- [ ] Cancellation/refund requests
- [ ] Delivery confirmation
- [ ] Order history and filtering

#### Messaging
- [ ] Inbox with unread count
- [ ] Product inquiry threads
- [ ] Order-specific conversations
- [ ] Custom order discussions
- [ ] Image/document attachments
- [ ] Quick replies (templates)
- [ ] Conversation status (active/archived)
- [ ] Notification preferences

#### Financial Management
- [ ] Dashboard: total earnings, pending, paid
- [ ] Order earnings breakdown (per item)
- [ ] Commission transparency
- [ ] Payout history
- [ ] Payout schedule (weekly/bi-weekly)
- [ ] Payout method management
- [ ] Tax document download (future)
- [ ] Financial analytics (monthly trends)

#### Stories & Content
- [ ] Create artisan story (markdown editor)
- [ ] Upload story images/videos
- [ ] Share craft heritage and techniques
- [ ] Publish/unpublish stories
- [ ] Story analytics (views, engagement)

#### Analytics & Insights
- [ ] Product performance dashboard
- [ ] Sales trends (daily/weekly/monthly)
- [ ] Top products
- [ ] Customer demographics
- [ ] Traffic sources
- [ ] Conversion rates
- [ ] Review ratings summary

---

### 2.2 LOCAL BUYER Features

#### Discovery & Browse
- [ ] Homepage with featured products and artisans
- [ ] Category navigation (Nokshi Katha, Jute, Leather, etc.)
- [ ] Search with filters (price, location, craft type, rating)
- [ ] Sort options (newest, popular, price, rating)
- [ ] Sustainability filter (eco-friendly, natural materials)
- [ ] "Verified Artisan" badge filter
- [ ] "Ships Fast" (in-stock, Dhaka-based)
- [ ] Product quick view
- [ ] Infinite scroll/pagination
- [ ] Save to favorites/wishlist

#### Product & Artisan Pages
- [ ] Product image gallery with zoom
- [ ] Product videos autoplay
- [ ] Product description (EN/BN toggle)
- [ ] Artisan mini-profile card
- [ ] Price in BDT
- [ ] Stock availability
- [ ] Shipping estimate to location
- [ ] Size/color/variant selector
- [ ] Add to cart
- [ ] "Message Artisan" button
- [ ] Reviews and ratings display
- [ ] Related products
- [ ] Social sharing
- [ ] Fair trade pricing breakdown
- [ ] Materials and sustainability info

#### Cart & Checkout
- [ ] Persistent cart (logged in/out)
- [ ] Cart summary with shipping estimate
- [ ] Promo code input
- [ ] Multiple address management
- [ ] Address autocomplete (Dhaka districts)
- [ ] Shipping method selection
- [ ] Delivery date estimate
- [ ] Order notes to artisan
- [ ] Payment method: bKash
- [ ] Payment method: Nagad
- [ ] Payment method: SSLCommerz (cards)
- [ ] Order confirmation page
- [ ] Order confirmation email/SMS

#### Order Tracking
- [ ] Order history (all, active, completed, cancelled)
- [ ] Order detail view with timeline
- [ ] Real-time status updates
- [ ] Estimated delivery tracking
- [ ] Courier tracking integration
- [ ] "Message Artisan" from order
- [ ] Cancel order (before shipped)
- [ ] Return/refund request
- [ ] Reorder button
- [ ] Download invoice

#### Reviews & Ratings
- [ ] Leave review after delivery
- [ ] 5-star rating system
- [ ] Review title and text
- [ ] Upload review photos
- [ ] Edit existing review
- [ ] Flag inappropriate reviews
- [ ] Helpful votes on reviews

#### Messaging
- [ ] Pre-purchase product questions
- [ ] Order communication
- [ ] Custom order requests
- [ ] Conversation history
- [ ] Notifications for new messages

#### Account & Profile
- [ ] Profile edit (name, phone, email)
- [ ] Address book management
- [ ] Payment methods (saved bKash)
- [ ] Order history
- [ ] Wishlist
- [ ] Notifications preferences
- [ ] Language preference (EN/BN)
- [ ] Newsletter subscription

---

### 2.3 INTERNATIONAL BUYER Features

All Local Buyer features, PLUS:

#### International-Specific
- [ ] Currency selector (USD, EUR, GBP, AED)
- [ ] Automatic currency conversion
- [ ] International shipping calculator
- [ ] Customs/duty estimate (disclaimer)
- [ ] DHL/FedEx shipping options
- [ ] Stripe payment integration
- [ ] Multi-language support (EN primary)
- [ ] Export documentation transparency
- [ ] Delivery time estimates (7-14 days)
- [ ] Filter "export-ready" products only
- [ ] Bulk/wholesale inquiry form
- [ ] Cultural context for each craft type
- [ ] Fair trade certification info
- [ ] Sustainability reports

---

### 2.4 ADMIN Features

#### Dashboard & Analytics
- [ ] Platform GMV dashboard
- [ ] Active users (artisans, buyers)
- [ ] Orders (pending, shipped, completed)
- [ ] Revenue and commission tracking
- [ ] Top artisans and products
- [ ] Geographic distribution map
- [ ] Growth trends and charts
- [ ] Conversion funnel analytics

#### Artisan Management
- [ ] Pending verification queue
- [ ] Artisan list (all, verified, rejected, suspended)
- [ ] View artisan profile and documents
- [ ] Approve/reject KYC with notes
- [ ] Send verification email/SMS
- [ ] Suspend/ban artisan account
- [ ] Artisan performance reports
- [ ] Bulk verification actions
- [ ] Verification audit log

#### Product Management
- [ ] Pending approval queue
- [ ] Product list (all, active, rejected, flagged)
- [ ] Product detail review
- [ ] Approve/reject products with feedback
- [ ] Flag fake/non-handmade products
- [ ] Edit product (emergency)
- [ ] Bulk actions (approve, reject)
- [ ] Product authenticity reports
- [ ] Category management (CRUD)

#### Order Management
- [ ] All orders view with advanced filters
- [ ] Order detail view
- [ ] Dispute management
- [ ] Refund processing
- [ ] Override order status (emergency)
- [ ] Export orders to CSV
- [ ] Shipping label generation
- [ ] Delivery issue resolution

#### Messaging & Moderation
- [ ] View all conversations
- [ ] Flagged conversation queue
- [ ] Join conversation as moderator
- [ ] Block/unblock conversations
- [ ] Review reported messages
- [ ] Send platform announcements

#### Financial Management
- [ ] Payout approval queue
- [ ] Payout history (all artisans)
- [ ] Commission reports
- [ ] Payment gateway reconciliation
- [ ] Stripe Connect account status
- [ ] bKash merchant dashboard link
- [ ] Generate financial reports
- [ ] Tax reporting (future)
- [ ] Revenue forecasting

#### Review Moderation
- [ ] Flagged reviews queue
- [ ] Review list (all, reported, removed)
- [ ] Hide/remove inappropriate reviews
- [ ] Respond to review disputes
- [ ] Review analytics (avg rating, count)

#### Content Management
- [ ] Manage craft heritage articles
- [ ] Featured artisan selection
- [ ] Homepage banner management
- [ ] Email template management
- [ ] Push notification campaigns
- [ ] Blog/news management

#### System Settings
- [ ] Commission rate configuration
- [ ] Shipping zone management
- [ ] Shipping rate matrices
- [ ] Payment gateway settings
- [ ] Email/SMS provider settings
- [ ] Feature flags management
- [ ] User role management
- [ ] Platform policies (terms, privacy)

---

## 3. Complete Workflows

### 3.1 Artisan Onboarding & Verification Workflow

```
┌─────────────────────────────────────────────────────────────┐
│ ARTISAN REGISTRATION & VERIFICATION FLOW                    │
└─────────────────────────────────────────────────────────────┘

1. REGISTRATION
   ├─> User visits /sign-up
   ├─> Selects "I'm an Artisan"
   ├─> Enters phone number (BD format validation)
   ├─> Receives OTP via SMS
   ├─> Enters OTP → creates auth.users record
   ├─> Sets password
   └─> Redirected to /artisan/onboarding

2. PROFILE CREATION
   ├─> Step 1: Basic Info
   │   ├─> Studio/Workshop name (required)
   │   ├─> Full name (required)
   │   ├─> District/Upazila/Village (dropdown + text)
   │   ├─> Bio (max 500 chars)
   │   └─> Craft specializations (multi-select: Nokshi Katha, Jute, etc.)
   │
   ├─> Step 2: Visual Identity
   │   ├─> Upload profile photo (recommended)
   │   ├─> Upload cover image (optional)
   │   └─> Upload workshop photos (optional, up to 5)
   │
   ├─> Step 3: KYC Documents
   │   ├─> Upload NID front (required)
   │   ├─> Upload NID back (required)
   │   ├─> Upload craft sample photos (min 3)
   │   ├─> Trade license (optional, for established businesses)
   │   └─> Video introduction (optional, recommended)
   │
   ├─> Step 4: Payout Setup
   │   ├─> Select payout method: bKash / Bank / Stripe Connect
   │   ├─> IF bKash: enter registered number
   │   ├─> IF Bank: account details (name, bank, branch, account#)
   │   ├─> IF Stripe: initiate Connect onboarding (new window)
   │   └─> Save as default
   │
   └─> Step 5: Training (optional but recommended)
       ├─> Watch "Packaging for Export" video (5 min)
       ├─> Watch "Product Photography Tips" video (3 min)
       ├─> Download packaging guidelines PDF
       └─> Quiz (5 questions) → earn "Export Ready" badge

3. VERIFICATION (ADMIN SIDE)
   ├─> Admin receives notification: "New artisan pending verification"
   ├─> Admin opens /admin/artisans/pending
   ├─> Views artisan profile:
   │   ├─> Personal info
   │   ├─> NID images (check validity, match name)
   │   ├─> Craft samples (assess authenticity)
   │   ├─> Video intro (optional, builds trust)
   │   └─> Location (cross-reference with known craft clusters)
   │
   ├─> DECISION:
   │   ├─> APPROVE:
   │   │   ├─> Click "Approve Artisan"
   │   │   ├─> Add approval notes (optional)
   │   │   ├─> System updates: kyc_status = 'approved', verified_at = NOW()
   │   │   ├─> Send SMS: "Congratulations! Your artisan account is verified. Start adding products."
   │   │   ├─> Send email with next steps
   │   │   └─> Artisan gets "Verified Artisan" badge
   │   │
   │   └─> REJECT:
   │       ├─> Select rejection reason (dropdown + text)
   │       ├─> System updates: kyc_status = 'rejected', rejection_reason
   │       ├─> Send SMS/email with reason and resubmission instructions
   │       └─> Artisan can resubmit after correcting issues

4. POST-VERIFICATION
   ├─> Artisan logs in → dashboard shows "Verified" status
   ├─> Access to create products unlocked
   ├─> Profile visible to buyers with "Verified" badge
   └─> Can start uploading products (auto-drafted, need approval)

┌─────────────────────────────────────────────────────────────┐
│ EDGE CASES & VALIDATIONS                                    │
├─────────────────────────────────────────────────────────────┤
│ • Phone already registered → error, suggest password reset  │
│ • NID already used → flag for admin review (duplicate check)│
│ • Incomplete profile → save draft, reminder after 48 hours  │
│ • Verification pending > 7 days → escalate to senior admin  │
│ • Rejected twice → require phone call verification          │
│ • Suspicious patterns → manual review + possible ban        │
└─────────────────────────────────────────────────────────────┘
```

---

### 3.2 Product Creation & Approval Workflow

```
┌─────────────────────────────────────────────────────────────┐
│ PRODUCT CREATION, APPROVAL & PUBLISHING FLOW               │
└─────────────────────────────────────────────────────────────┘

1. PRODUCT CREATION (Artisan Side)
   ├─> Navigate to /artisan/products/new
   ├─> Form sections:
   │
   ├─> Section 1: Basic Information
   │   ├─> Product title (English) - required, max 100 chars
   │   ├─> Product title (Bengali) - optional, auto-translate option
   │   ├─> Category - dropdown (Nokshi Katha, Jute Products, Leather, etc.)
   │   ├─> Subcategory - conditional dropdown
   │   ├─> Short description (EN) - required, 150 chars, shown in cards
   │   └─> Full description (EN) - required, max 2000 chars, markdown supported
   │
   ├─> Section 2: Pricing & Inventory
   │   ├─> Base price (BDT) - required, min 50 BDT
   │   ├─> Compare-at price (optional, for discounts)
   │   ├─> Stock quantity - required, integer
   │   ├─> SKU (optional, for artisan's tracking)
   │   └─> Variants (optional):
   │       ├─> IF enabled: add variant types (Size, Color, etc.)
   │       ├─> Each variant: name, price adjustment, stock, image
   │       └─> Variant matrix auto-generated
   │
   ├─> Section 3: Shipping & Dimensions
   │   ├─> Weight (grams) - required for shipping calculation
   │   ├─> Dimensions (L × W × H cm) - required
   │   ├─> Fragile item - checkbox
   │   ├─> Mark as "Export Ready" - checkbox
   │   │   └─> IF checked: show requirements checklist
   │   │       ├─> Proper packaging available
   │   │       ├─> Quality consistent across orders
   │   │       ├─> Can ship within 3 business days
   │   │       └─> Completed packaging training
   │   └─> Lead time (days to prepare) - dropdown: 1-3, 3-7, 7-14
   │
   ├─> Section 4: Media
   │   ├─> Product images - min 1, max 8
   │   │   ├─> Drag-and-drop upload
   │   │   ├─> Auto-compress to 1200px max width
   │   │   ├─> Set primary image
   │   │   ├─> Reorder images
   │   │   └─> Guidelines: white background, multiple angles, use infographics
   │   │
   │   └─> Product video (optional)
   │       ├─> Upload or YouTube/Vimeo link
   │       ├─> Max 2 minutes
   │       └─> Recommended: show making process
   │
   ├─> Section 5: Product Story & Attributes
   │   ├─> Materials used - multi-select + text (e.g., "Cotton thread, natural dye")
   │   ├─> Sustainability tags - checkboxes:
   │   │   ├─> Eco-friendly
   │   │   ├─> Jute/Natural fiber
   │   │   ├─> Natural dyes
   │   │   ├─> Recycled materials
   │   │   ├─> Biodegradable packaging
   │   │   └─> Zero waste production
   │   │
   │   ├─> Craft heritage - text area (optional):
   │   │   └─> "This Nakshi Kantha style originated in Jessore and has been passed down for 5 generations..."
   │   │
   │   ├─> Time to make - dropdown (hours/days)
   │   ├─> Customization available - checkbox
   │   │   └─> IF checked: show custom order instructions
   │   └─> Care instructions - text area
   │
   └─> Actions:
       ├─> Save as Draft - saves without submitting
       ├─> Preview - opens preview modal
       └─> Submit for Review - submits to admin approval queue

2. AUTO-VALIDATIONS (Before Submit)
   ├─> Title not empty and < 100 chars
   ├─> Category selected
   ├─> Price >= 50 BDT
   ├─> Stock >= 0
   ├─> Weight and dimensions provided
   ├─> At least 1 product image uploaded
   ├─> Description >= 100 chars
   └─> IF export-ready: training completion verified

3. SUBMISSION
   ├─> System creates products record:
   │   ├─> status = 'pending_approval'
   │   ├─> artisan_id = current user
   │   ├─> created_at = NOW()
   │   └─> All form data saved
   │
   ├─> Create product_images records
   ├─> Create product_videos record (if any)
   ├─> Notification sent to admin dashboard
   ├─> Email to admin: "New product pending approval"
   └─> Artisan sees: "Product submitted! We'll review within 24-48 hours."

4. ADMIN APPROVAL PROCESS
   ├─> Admin opens /admin/products/pending
   ├─> Sorted by submission date (oldest first)
   ├─> Admin clicks product to review
   │
   ├─> Review checklist:
   │   ├─> Images quality (clear, well-lit, professional)
   │   ├─> Description quality (detailed, accurate, no spam)
   │   ├─> Pricing reasonable (not too low/high vs category avg)
   │   ├─> Category correct
   │   ├─> Handmade claim credible (check artisan samples, profile)
   │   ├─> No prohibited items (weapons, explicit, etc.)
   │   ├─> No contact info in description (email, phone)
   │   └─> Sustainability tags accurate
   │
   ├─> DECISION:
   │   ├─> APPROVE:
   │   │   ├─> Click "Approve & Publish"
   │   │   ├─> System updates: status = 'active', approved_at = NOW(), approved_by = admin.id
   │   │   ├─> Product now visible in public catalog
   │   │   ├─> Send notification to artisan: "Your product [name] is now live!"
   │   │   ├─> Send push notification (mobile)
   │   │   └─> If artisan's first product: send congratulations email with tips
   │   │
   │   ├─> REJECT:
   │   │   ├─> Select rejection reason (dropdown):
   │   │   │   ├─> Poor image quality
   │   │   │   ├─> Insufficient description
   │   │   │   ├─> Not handmade
   │   │   │   ├─> Wrong category
   │   │   │   ├─> Prohibited item
   │   │   │   ├─> Duplicate product
   │   │   │   └─> Other (specify)
   │   │   │
   │   │   ├─> Add detailed feedback (text area)
   │   │   ├─> System updates: status = 'rejected', rejection_reason, rejected_by
   │   │   ├─> Send notification with feedback
   │   │   └─> Artisan can edit and resubmit
   │   │
   │   └─> REQUEST CHANGES (middle option):
   │       ├─> Add notes on what to fix
   │       ├─> Status = 'needs_revision'
   │       ├─> Artisan gets notification with specific requests
   │       └─> Auto-opens product in edit mode with admin comments visible

5. POST-APPROVAL (Artisan Side)
   ├─> Product appears in /artisan/products with "Live" badge
   ├─> Visible in public catalog at /explore and /products/[id]
   ├─> Artisan can:
   │   ├─> Edit product (updates go live immediately for minor changes)
   │   ├─> Major changes (price > 20%, category) → re-approval
   │   ├─> Pause product (status = 'paused', removes from catalog)
   │   ├─> Archive product (status = 'archived', hidden)
   │   └─> View analytics (views, favorites, purchases)
   │
   └─> Product appears in search, category pages, recommendations

┌─────────────────────────────────────────────────────────────┐
│ EDGE CASES & BUSINESS RULES                                 │
├─────────────────────────────────────────────────────────────┤
│ • Unverified artisan → can create drafts but not submit     │
│ • Product pending > 48 hours → auto-escalate to senior admin│
│ • Rejected 3+ times → flag artisan for manual review        │
│ • Artisan editing live product → minor changes instant,     │
│   major changes (price, title) need re-approval             │
│ • Out of stock → product stays live but shows "Out of Stock"│
│ • Seasonal products → allow scheduling publish/unpublish    │
└─────────────────────────────────────────────────────────────┘
```

---

### 3.3 Order Placement to Fulfillment Workflow

```
┌─────────────────────────────────────────────────────────────┐
│ END-TO-END ORDER FLOW (Buyer → Artisan → Delivery)         │
└─────────────────────────────────────────────────────────────┘

PART 1: BUYER ORDERING (Local Bangladesh Example)
────────────────────────────────────────────────────────────

1. DISCOVERY & ADD TO CART
   ├─> Buyer browses /explore or searches
   ├─> Clicks product card → /products/[id]
   ├─> Reviews:
   │   ├─> Product images/videos
   │   ├─> Description and story
   │   ├─> Artisan profile (mini-card)
   │   ├─> Price in BDT
   │   ├─> Reviews/ratings
   │   └─> Shipping estimate to their location
   │
   ├─> Selects variant (if applicable)
   ├─> Clicks "Add to Cart"
   ├─> Cart updated (persisted in DB if logged in, localStorage if guest)
   ├─> Toast notification: "Added to cart! (2 items)"
   └─> Option: "Continue shopping" or "Go to cart"

2. CART REVIEW
   ├─> Buyer navigates to /cart
   ├─> Sees cart items grouped by artisan:
   │   ┌─────────────────────────────────────┐
   │   │ From: Rina's Nokshi Katha Studio    │
   │   ├─────────────────────────────────────┤
   │   │ • Nokshi Kantha Bedspread (Red)     │
   │   │   1 × ৳2,500                         │
   │   │ • Cushion Cover Set                 │
   │   │   2 × ৳350                           │
   │   └─────────────────────────────────────┘
   │   Subtotal from this artisan: ৳3,200
   │
   ├─> Update quantities or remove items
   ├─> Apply promo code (optional)
   ├─> See preliminary shipping estimate
   └─> Click "Proceed to Checkout"

3. CHECKOUT - STEP 1: SHIPPING ADDRESS
   ├─> IF logged in: show saved addresses with "Deliver here" buttons
   ├─> OR add new address:
   │   ├─> Full name
   │   ├─> Phone number (Bangladesh format validation)
   │   ├─> Address line 1
   │   ├─> Address line 2 (optional)
   │   ├─> District (dropdown)
   │   ├─> Area/Thana (dropdown, dependent on district)
   │   ├─> Postal code (optional)
   │   ├─> Set as default (checkbox)
   │   └─> Save address
   │
   └─> System calculates exact shipping cost based on:
       ├─> Destination district
       ├─> Total weight
       ├─> Package dimensions
       └─> Selected courier (Sundarban / Pathao)

4. CHECKOUT - STEP 2: SHIPPING METHOD
   ├─> Show available options:
   │   ┌─────────────────────────────────────┐
   │   │ ○ Sundarban Courier                 │
   │   │   ৳120 • 3-5 business days          │
   │   ├─────────────────────────────────────┤
   │   │ ○ Pathao Express                    │
   │   │   ৳150 • 1-2 business days          │
   │   └─────────────────────────────────────┘
   │
   └─> Buyer selects preferred method

5. CHECKOUT - STEP 3: PAYMENT
   ├─> Order summary:
   │   ├─> Items subtotal: ৳3,200
   │   ├─> Shipping: ৳120
   │   ├─> Discount (if promo): -৳200
   │   ├─> Platform fee: (included, transparent)
   │   └─> TOTAL: ৳3,120
   │
   ├─> Fair trade breakdown (expandable):
   │   ├─> Artisan earns: ৳2,720 (85%)
   │   ├─> Platform fee: ৳480 (15%)
   │   └─> "Your purchase directly supports rural artisans"
   │
   ├─> Payment method selection:
   │   ┌─────────────────────────────────────┐
   │   │ ○ bKash                             │
   │   │ ○ Nagad                             │
   │   │ ○ Credit/Debit Card (SSLCommerz)   │
   │   │ ○ Cash on Delivery (COD)            │
   │   └─────────────────────────────────────┘
   │
   └─> Click "Place Order"

6. PAYMENT PROCESSING
   ├─> System creates order record:
   │   ├─> orders table: status = 'pending_payment', total, buyer, address
   │   ├─> order_items table: one row per product with artisan_id, price, commission
   │   └─> order_id generated (e.g., CRB202501170001)
   │
   ├─> IF bKash/Nagad:
   │   ├─> Redirect to payment gateway
   │   ├─> Buyer enters mobile number + PIN
   │   ├─> Payment gateway callback to /api/webhooks/bkash
   │   ├─> Verify transaction
   │   └─> Update order status = 'paid'
   │
   ├─> IF SSLCommerz (card):
   │   ├─> Redirect to SSL checkout
   │   ├─> Card entry & 3D Secure
   │   ├─> Success callback
   │   └─> Update status = 'paid'
   │
   └─> IF COD:
       └─> Directly set status = 'confirmed' (payment collected on delivery)

7. ORDER CONFIRMATION
   ├─> Buyer redirected to /orders/[order_id]/success
   ├─> Confirmation page shows:
   │   ├─> "Order confirmed! Order #CRB202501170001"
   │   ├─> Estimated delivery: Jan 22-24
   │   ├─> Order summary
   │   ├─> Delivery address
   │   └─> "Track your order" link
   │
   ├─> Email sent to buyer with order details
   ├─> SMS: "Your order #CRB202501170001 is confirmed. Track: [link]"
   └─> WhatsApp notification (optional, if enabled)

────────────────────────────────────────────────────────────
PART 2: ARTISAN ORDER PROCESSING
────────────────────────────────────────────────────────────

8. ORDER NOTIFICATION (Artisan Side)
   ├─> IMMEDIATELY after payment:
   │   ├─> Push notification (mobile app): "New order! ৳2,720 earning"
   │   ├─> SMS: "You have a new order #CRB202501170001. Check your dashboard."
   │   ├─> Email with order details
   │   └─> In-app notification badge
   │
   └─> Artisan opens app/dashboard

9. ORDER REVIEW & ACCEPTANCE
   ├─> Artisan navigates to /artisan/orders
   ├─> Sees new order with "Action Required" badge
   ├─> Clicks to view order details:
   │   ├─> Order ID
   │   ├─> Order date
   │   ├─> Items ordered (with quantities, variants)
   │   ├─> Customer name (first name only, privacy)
   │   ├─> Delivery address (for shipping label)
   │   ├─> Total earning (after commission)
   │   ├─> Payment status: "Paid"
   │   └─> Action buttons: "Accept Order" or "Reject Order"
   │
   ├─> ACCEPT:
   │   ├─> Click "Accept Order"
   │   ├─> System updates: order_items.status = 'confirmed'
   │   ├─> Notification to buyer: "Great news! [Artisan] confirmed your order."
   │   ├─> Timeline updated: "Order confirmed by artisan"
   │   └─> Artisan sees "Preparing" status, with "Mark as Ready" button
   │
   └─> REJECT (rare, e.g., out of stock):
       ├─> Click "Reject Order"
       ├─> Enter reason (required)
       ├─> System:
       │   ├─> Updates order_items.status = 'rejected'
       │   ├─> Initiates refund process
       │   ├─> Notification to buyer with reason
       │   ├─> Option to reorder or cancel entire order
       │   └─> Flag artisan if rejection rate > 10%

10. ORDER PREPARATION
    ├─> Artisan prepares product (offline)
    ├─> Packages according to guidelines
    ├─> When ready:
    │   ├─> Opens order in app/dashboard
    │   ├─> Clicks "Mark as Ready for Pickup"
    │   ├─> System updates: order_items.status = 'ready'
    │   ├─> Timeline updated
    │   └─> Notification sent to courier partner

11. SHIPPING LABEL & COURIER PICKUP
    ├─> System auto-generates shipping label (PDF)
    ├─> Label contains:
    │   ├─> Order barcode/QR
    │   ├─> Buyer name & address
    │   ├─> Artisan return address
    │   ├─> Package weight & dimensions
    │   ├─> COD amount (if applicable)
    │   └─> Special handling (fragile, etc.)
    │
    ├─> Artisan downloads/prints label
    ├─> Attaches to package
    │
    ├─> Courier pickup options:
    │   ├─> AUTO: Platform schedules pickup with Sundarban/Pathao API
    │   │   └─> Courier collects from artisan address (or hub)
    │   │
    │   └─> MANUAL: Artisan drops at courier office
    │       └─> Uploads receipt photo
    │
    └─> When courier scans package:
        ├─> Webhook from courier API
        ├─> System updates: order_items.status = 'shipped', tracking_number saved
        ├─> Notification to buyer: "Your order is on the way! Track: [link]"
        └─> Tracking page activated

────────────────────────────────────────────────────────────
PART 3: DELIVERY & COMPLETION
────────────────────────────────────────────────────────────

12. IN-TRANSIT TRACKING
    ├─> Buyer visits /orders/[order_id]
    ├─> Sees real-time tracking:
    │   ├─> Order confirmed ✓
    │   ├─> Preparing ✓
    │   ├─> Shipped ✓ (Jan 18, 2:30 PM)
    │   ├─> In transit → (current, live updates from courier)
    │   └─> Delivered (pending)
    │
    ├─> Courier tracking integration:
    │   ├─> Fetch tracking events from Pathao/Sundarban API
    │   ├─> Display location updates (city-level)
    │   ├─> Estimated delivery date
    │   └─> Courier phone number (for direct contact)
    │
    └─> Buyer can:
        ├─> Message artisan (if questions)
        ├─> Request cancellation (before shipped only)
        └─> Report issue

13. DELIVERY
    ├─> Courier delivers package to buyer
    ├─> Courier updates system → webhook received
    ├─> System updates: order.status = 'delivered', delivered_at = NOW()
    ├─> Notification to buyer: "Delivered! How was your experience?"
    ├─> Notification to artisan: "Order delivered. Funds will be in your next payout."
    └─> Timeline marked complete

14. POST-DELIVERY
    ├─> Buyer receives email/push: "Review your purchase"
    ├─> Opens /orders/[order_id]
    ├─> Sees "Rate & Review" button
    ├─> Clicks → modal/page opens:
    │   ├─> 5-star rating (required)
    │   ├─> Review title (optional)
    │   ├─> Review text (optional, min 20 chars)
    │   ├─> Upload photos (optional, up to 5)
    │   └─> Submit review
    │
    ├─> Review saved to reviews table
    ├─> Updates products.rating_avg and artisan_profiles.rating_avg
    ├─> Notification to artisan: "You got a new 5-star review!"
    └─> Review displayed on product page

15. PAYOUT TO ARTISAN
    ├─> Platform runs weekly/bi-weekly payout cycle
    ├─> System aggregates earnings:
    │   ├─> All order_items with status = 'delivered'
    │   ├─> delivered_at within payout period
    │   ├─> Not yet paid out
    │   └─> Sum artisan_earnings per artisan
    │
    ├─> Creates payouts record:
    │   ├─> artisan_id
    │   ├─> total_amount (e.g., ৳15,420)
    │   ├─> period_start, period_end
    │   ├─> status = 'pending'
    │   └─> line_items (references to order_items)
    │
    ├─> Admin reviews and approves in /admin/payouts
    ├─> PAYOUT EXECUTION:
    │   ├─> IF bKash: use bKash Merchant API to transfer
    │   ├─> IF Bank: export CSV for bank transfer
    │   ├─> IF Stripe Connect: automatic transfer via Stripe
    │   └─> Mark payouts.status = 'paid', paid_at = NOW()
    │
    ├─> Notification to artisan: "Payout processed! ৳15,420 sent to your bKash."
    └─> Artisan sees updated balance in dashboard

┌─────────────────────────────────────────────────────────────┐
│ INTERNATIONAL ORDER DIFFERENCES                             │
├─────────────────────────────────────────────────────────────┤
│ • Payment via Stripe (USD/EUR/GBP)                          │
│ • Commission split at payment (Stripe Connect)              │
│ • Shipping via DHL/FedEx (7-14 days)                        │
│ • Customs invoice auto-generated                            │
│ • Duty estimate shown at checkout                           │
│ • Export-ready products only                                │
│ • Artisan earnings in BDT (Stripe handles conversion)       │
└─────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────┐
│ EDGE CASES & SAFEGUARDS                                     │
├─────────────────────────────────────────────────────────────┤
│ • Payment fails → order expires after 15 min, stock released│
│ • Artisan doesn't accept within 24h → auto-reject, refund   │
│ • Package lost in transit → insurance claim, full refund    │
│ • Buyer disputes quality → return/refund workflow initiated │
│ • Multiple artisans in one order → split shipment tracking  │
│ • Artisan out of stock after order → partial refund option  │
│ • Delivery failed (address wrong) → re-attempt or cancel    │
└─────────────────────────────────────────────────────────────┘
```

---

### 3.4 Messaging Workflow (Buyer ↔ Artisan)

```
┌─────────────────────────────────────────────────────────────┐
│ MESSAGING SYSTEM FLOW                                       │
└─────────────────────────────────────────────────────────────┘

CONTEXT TYPES:
1. Product Inquiry (pre-purchase)
2. Order Communication (post-purchase)
3. Custom Order Request
4. General Inquiry

────────────────────────────────────────────────────────────
SCENARIO 1: PRODUCT INQUIRY (Pre-Purchase)
────────────────────────────────────────────────────────────

1. INITIATION (Buyer Side)
   ├─> Buyer viewing product page: /products/nokshi-kantha-bedspread-123
   ├─> Clicks "Message Artisan" button (below Add to Cart)
   ├─> System checks:
   │   ├─> Is buyer logged in?
   │   │   ├─> NO → redirect to /sign-in with returnUrl
   │   │   └─> YES → proceed
   │   │
   │   └─> Does conversation already exist?
   │       ├─> Query: conversations where created_by = buyer.id, context_type = 'product', context_id = product.id
   │       ├─> IF exists → open existing conversation
   │       └─> IF not → create new conversation
   │
   ├─> CREATE CONVERSATION:
   │   ├─> INSERT INTO conversations:
   │   │   ├─> created_by_user_id = buyer.id
   │   │   ├─> context_type = 'product'
   │   │   ├─> context_id = product.id
   │   │   └─> last_message_at = NOW()
   │   │
   │   └─> INSERT INTO conversation_participants (2 rows):
   │       ├─> Row 1: buyer (role = 'buyer')
   │       └─> Row 2: artisan (role = 'artisan')
   │
   └─> Redirect to /messages/[conversation_id]

2. CHAT INTERFACE
   ├─> Top bar shows:
   │   ├─> Artisan profile photo + name
   │   ├─> Product thumbnail + title
   │   ├─> "View Product" link
   │   └─> "Report" button (3-dot menu)
   │
   ├─> Message thread (center):
   │   ├─> System message (auto-inserted):
   │   │   "You're asking about: Nokshi Kantha Bedspread (Red)"
   │   │   [Product thumbnail]
   │   │
   │   └─> Chat bubbles (buyer left-aligned, artisan right-aligned)
   │
   └─> Input area (bottom):
       ├─> Text input (placeholder: "Ask about size, customization, shipping...")
       ├─> Attachment button (image/document)
       └─> Send button

3. SENDING MESSAGE (Buyer)
   ├─> Buyer types: "Can you make this in blue color?"
   ├─> Clicks Send
   ├─> POST /api/messages/send
   │   Body: { conversation_id, content, sender_id }
   │
   ├─> System:
   │   ├─> Validates: sender is participant
   │   ├─> INSERT INTO messages (conversation_id, sender_id, content, message_type='text')
   │   ├─> UPDATE conversations SET last_message_at = NOW()
   │   └─> Real-time: push to conversation via WebSocket/polling
   │
   └─> NOTIFICATIONS:
       ├─> Push notification to artisan (mobile app)
       ├─> Email to artisan (if push not read within 5 min)
       ├─> SMS (if critical and no response in 1 hour)
       └─> In-app badge count increment

4. ARTISAN RESPONSE
   ├─> Artisan receives notification, opens app
   ├─> Navigates to /artisan/messages/[conversation_id]
   ├─> Sees buyer question
   ├─> Types reply: "Yes! I can make it in blue. It will take 5 days. Price same."
   ├─> Sends message (same API flow)
   ├─> Buyer receives notification
   └─> Conversation continues until buyer decides to purchase or not

5. CONVERSATION ACTIONS
   ├─> Buyer: "Great! I'll order now."
   ├─> Buyer adds to cart and completes purchase
   ├─> System auto-posts system message:
   │   "🎉 Order placed! Order #CRB202501170001. Continue conversation for order questions."
   │
   └─> Conversation stays active, context remains 'product' but linked to order

────────────────────────────────────────────────────────────
SCENARIO 2: ORDER COMMUNICATION (Post-Purchase)
────────────────────────────────────────────────────────────

1. INITIATION
   ├─> Buyer has placed order #CRB202501170001
   ├─> Goes to /orders/[order_id]
   ├─> Clicks "Message Artisan about this order"
   │
   ├─> System creates conversation:
   │   ├─> context_type = 'order'
   │   ├─> context_id = order.id
   │   └─> Participants: buyer + artisan (from order_items.artisan_id)
   │
   └─> Opens /messages/[conversation_id]

2. CHAT INTERFACE (Order Context)
   ├─> Top bar shows:
   │   ├─> Artisan info
   │   ├─> Order #CRB202501170001
   │   ├─> Order status badge (e.g., "Shipped")
   │   └─> "View Order" link
   │
   ├─> System message (auto):
   │   "This conversation is about Order #CRB202501170001"
   │   [Order summary card: items, total, status]
   │
   └─> Use cases:
       ├─> "When will this ship?"
       ├─> "Can you change the address?"
       ├─> "Package arrived damaged"
       └─> "Thank you! It's beautiful!"

3. STATUS UPDATES (Auto-Messages)
   ├─> When order status changes, system posts message:
   │   ├─> "✓ Order confirmed by artisan"
   │   ├─> "📦 Order shipped via Pathao. Tracking: [link]"
   │   ├─> "✓ Order delivered. Please review!"
   │   └─> These are message_type = 'system', read-only

────────────────────────────────────────────────────────────
SCENARIO 3: CUSTOM ORDER REQUEST
────────────────────────────────────────────────────────────

1. INITIATION
   ├─> Buyer on artisan profile page: /artisans/rinas-nokshi-katha
   ├─> Clicks "Request Custom Order"
   ├─> Modal opens with form:
   │   ├─> What do you want made? (text area)
   │   ├─> Reference images (upload up to 3)
   │   ├─> Preferred deadline (date picker)
   │   ├─> Budget range (optional)
   │   └─> Submit
   │
   ├─> System creates:
   │   ├─> custom_order_requests record (status = 'pending')
   │   ├─> conversation (context_type = 'custom', context_id = custom_order_request.id)
   │   └─> Initial message with request details
   │
   └─> Notification to artisan: "New custom order request!"

2. NEGOTIATION IN CHAT
   ├─> Artisan opens conversation
   ├─> Sees request details in first message (structured card)
   ├─> Responds with quote:
   │   ├─> "I can make this for ৳5,000. It will take 10 days."
   │   ├─> Attaches design sketch (optional)
   │   └─> Clicks "Send Quote" (special button)
   │
   ├─> System updates custom_order_requests:
   │   ├─> status = 'quoted'
   │   ├─> quoted_price = 5000
   │   └─> Posts system message with quote card
   │
   ├─> Buyer sees quote card with "Accept Quote" button
   ├─> IF accepted:
   │   ├─> System creates special product (unlisted, custom)
   │   ├─> Buyer proceeds to checkout
   │   └─> Rest of flow same as regular order
   │
   └─> IF rejected: buyer can negotiate or close request

────────────────────────────────────────────────────────────
MESSAGING FEATURES & SAFEGUARDS
────────────────────────────────────────────────────────────

FEATURES:
├─> Rich text (bold, italic, links)
├─> Image attachments (auto-compressed)
├─> Document attachments (PDF, max 5MB)
├─> Quick replies (templates for artisans):
│   ├─> "Thank you for your interest!"
│   ├─> "I can customize this for you."
│   ├─> "Shipping will take 3-5 days."
│   └─> Artisan can save custom templates
│
├─> Read receipts (optional, privacy setting)
├─> Typing indicators
├─> Message search within conversation
├─> Archive conversation
└─> Mute notifications per conversation

SAFEGUARDS:
├─> Auto-detect contact info (phone, email, WhatsApp) → warning:
│   "We noticed you're sharing contact info. For your protection, keep communication on CraftBangla."
│
├─> Spam detection:
│   ├─> Rate limit: max 20 messages per hour per user
│   ├─> Duplicate message detection
│   └─> Auto-flag if same message sent to 5+ artisans
│
├─> Report & Block:
│   ├─> "Report conversation" → select reason (spam, harassment, fraud)
│   ├─> Admin reviews reported conversations
│   ├─> Can block user from messaging
│   └─> Automatic block if 3+ reports
│
├─> Conversation timeout:
│   ├─> If no reply from artisan in 48 hours → reminder notification
│   ├─> If no activity for 30 days → auto-archive
│   └─> Archived conversations searchable but hidden from inbox
│
└─> Admin monitoring:
    ├─> Can view any conversation (with audit log)
    ├─> Can join as moderator
    ├─> Can post official messages
    └─> Can close/block abusive conversations

────────────────────────────────────────────────────────────
NOTIFICATION STRATEGY
────────────────────────────────────────────────────────────

PRIORITY LEVELS:
├─> HIGH (instant push + SMS if no read in 5 min):
│   ├─> New order message
│   ├─> Payment issue message
│   └─> Dispute/complaint message
│
├─> MEDIUM (push only):
│   ├─> Product inquiry
│   ├─> Custom order request
│   └─> General message
│
└─> LOW (in-app badge only):
    ├─> System messages (auto-updates)
    └─> Marketing messages

USER PREFERENCES:
├─> Settings page: /settings/notifications
├─> Toggle per channel:
│   ├─> Push notifications (mobile)
│   ├─> Email notifications
│   ├─> SMS notifications
│   └─> Mute all (DND mode)
│
└─> Granular controls:
    ├─> New messages
    ├─> Order updates
    ├─> Promotions
    └─> Platform announcements
```

---

### 3.5 Review & Rating Workflow

```
┌─────────────────────────────────────────────────────────────┐
│ REVIEW & RATING SYSTEM FLOW                                 │
└─────────────────────────────────────────────────────────────┘

BUSINESS RULES:
✓ Only verified purchases can be reviewed
✓ 1 review per order_item (can edit later)
✓ Review unlocked after delivery
✓ Rating required (1-5 stars), text optional
✓ Photos optional (up to 5)
✓ Reviews are public by default
✓ Artisan can respond once to each review
✓ Buyers/artisans can report inappropriate reviews
✓ Admin can hide/remove reviews

────────────────────────────────────────────────────────────
PART 1: LEAVING A REVIEW
────────────────────────────────────────────────────────────

1. TRIGGER
   ├─> Order status changes to 'delivered'
   ├─> System waits 24 hours (grace period)
   ├─> Sends notification:
   │   ├─> Email: "How was your order? Leave a review"
   │   ├─> Push: "Rate your purchase from [Artisan Name]"
   │   └─> SMS (optional): "Review your order: [link]"
   │
   └─> Notification contains deep link to review page

2. REVIEW ENTRY POINTS
   ├─> Option 1: From email/SMS link
   │   └─> Direct to /orders/[order_id]/review?item=[order_item_id]
   │
   ├─> Option 2: From order history
   │   ├─> Buyer goes to /orders
   │   ├─> Clicks on delivered order
   │   ├─> Sees "Leave a Review" button next to each product
   │   └─> Clicks → opens review modal/page
   │
   ├─> Option 3: From product page (if purchased)
   │   ├─> Buyer revisits product page
   │   ├─> System detects: "You purchased this on Jan 15"
   │   ├─> Shows banner: "Share your experience - Write a review"
   │   └─> Clicks → opens review form
   │
   └─> Option 4: From prompt after delivery
       └─> In-app modal after first login post-delivery

3. REVIEW FORM
   ├─> Page/Modal title: "Review: [Product Name]"
   ├─> Product thumbnail + artisan name
   │
   ├─> Section 1: Rating (REQUIRED)
   │   ├─> 5 stars (clickable, hover effects)
   │   ├─> Labels: 1=Poor, 2=Fair, 3=Good, 4=Very Good, 5=Excellent
   │   └─> Cannot submit without rating
   │
   ├─> Section 2: Review Title (OPTIONAL)
   │   ├─> Text input, max 100 chars
   │   └─> Placeholder: "Sum up your experience"
   │
   ├─> Section 3: Review Text (OPTIONAL but encouraged)
   │   ├─> Textarea, max 1000 chars
   │   ├─> Placeholder: "What did you like or dislike? How was the quality, packaging, and artisan communication?"
   │   └─> Character counter
   │
   ├─> Section 4: Photos (OPTIONAL)
   │   ├─> Upload up to 5 images
   │   ├─> Shows product in use (encouraged)
   │   ├─> Auto-compress to max 1200px
   │   └─> Preview thumbnails with remove option
   │
   ├─> Section 5: Recommendations (OPTIONAL)
   │   ├─> Checkboxes (multi-select):
   │   │   ├─> ✓ True to description
   │   │   ├─> ✓ High quality
   │   │   ├─> ✓ Great packaging
   │   │   ├─> ✓ Fast shipping
   │   │   └─> ✓ Would buy again
   │   └─> These become filter tags on product page
   │
   └─> Actions:
       ├─> "Submit Review" (disabled until rating selected)
       └─> "Cancel"

4. SUBMISSION & VALIDATION
   ├─> Frontend validation:
   │   ├─> Rating selected (1-5)
   │   ├─> If text provided, min 20 chars (optional enforcement)
   │   └─> Images under 5MB each
   │
   ├─> POST /api/reviews/create
   │   Body: {
   │     order_item_id,
   │     rating,
   │     title,
   │     comment,
   │     images: [url1, url2],
   │     recommendations: ['true_to_description', 'high_quality']
   │   }
   │
   ├─> Backend checks:
   │   ├─> order_item belongs to authenticated buyer ✓
   │   ├─> order_item status is 'delivered' ✓
   │   ├─> No existing review for this order_item ✓
   │   ├─> Rating between 1-5 ✓
   │   └─> Content moderation (basic profanity filter)
   │
   ├─> INSERT INTO reviews:
   │   ├─> All form data
   │   ├─> buyer_id, artisan_id, product_id (from order_item)
   │   ├─> status = 'visible'
   │   └─> created_at = NOW()
   │
   └─> UPDATE aggregate ratings:
       ├─> Recalculate products.rating_avg and rating_count
       ├─> Recalculate artisan_profiles.rating_avg and rating_count
       └─> Use SQL trigger or async job

5. POST-SUBMISSION
   ├─> Success message: "Thank you for your review! It's now live."
   ├─> Redirect to product page (review visible)
   │
   ├─> NOTIFICATIONS:
   │   ├─> To artisan: "You got a new [5-star] review!"
   │   ├─> Push notification with review snippet
   │   └─> Email with full review + link
   │
   ├─> INCENTIVES (optional future):
   │   ├─> "You earned 50 loyalty points!"
   │   ├─> Badge: "Helpful Reviewer" (after 5 reviews)
   │   └─> Entry into monthly giveaway
   │
   └─> Review appears:
       ├─> On product page (sorted by newest/helpful)
       ├─> On artisan profile (latest reviews section)
       └─> In buyer's profile under "My Reviews"

────────────────────────────────────────────────────────────
PART 2: DISPLAYING REVIEWS
────────────────────────────────────────────────────────────

6. ON PRODUCT PAGE
   ├─> Section: "Customer Reviews"
   ├─> Summary card (top):
   │   ┌─────────────────────────────────────┐
   │   │ ★★★★☆ 4.6 out of 5                  │
   │   │ Based on 127 reviews                │
   │   │                                     │
   │   │ 5 stars: ████████░░ 82 (65%)        │
   │   │ 4 stars: ███░░░░░░░ 30 (24%)        │
   │   │ 3 stars: █░░░░░░░░░ 10 (8%)         │
   │   │ 2 stars: ░░░░░░░░░░ 3 (2%)          │
   │   │ 1 star:  ░░░░░░░░░░ 2 (1%)          │
   │   └─────────────────────────────────────┘
   │
   ├─> Filter/Sort controls:
   │   ├─> Sort by: Most recent | Highest rating | Lowest rating | Most helpful
   │   ├─> Filter by: All ratings | 5 stars | 4 stars | With photos | Verified purchase
   │   └─> Search reviews (text input)
   │
   ├─> Review list:
   │   └─> Each review card:
   │       ┌─────────────────────────────────────┐
   │       │ ★★★★★ 5 stars                       │
   │       │ "Beautiful craftsmanship!"          │ ← title
   │       │                                     │
   │       │ by Ayesha K. • Verified Purchase    │
   │       │ Jan 10, 2025                        │
   │       │                                     │
   │       │ The detail on this Nakshi Kantha is │
   │       │ incredible. My mother loved it. The │
   │       │ colors are vibrant and exactly as   │
   │       │ shown. Great packaging too!         │
   │       │                                     │
   │       │ [Photo] [Photo] [Photo]             │ ← review images (clickable)
   │       │                                     │
   │       │ ✓ True to description               │
   │       │ ✓ High quality                      │
   │       │ ✓ Would buy again                   │
   │       │                                     │
   │       │ Helpful? 👍 12  |  Report           │
   │       │                                     │
   │       │ ↪ Response from Rina's Studio:      │ ← artisan response
   │       │   "Thank you so much Ayesha! ..."   │
   │       └─────────────────────────────────────┘
   │
   └─> Pagination (10 reviews per page) or infinite scroll

7. ON ARTISAN PROFILE PAGE
   ├─> Overall rating badge:
   │   ★★★★☆ 4.7 (543 reviews)
   │
   ├─> "Latest Reviews" section (top 5 recent)
   ├─> "View All Reviews" link → filter product list by this artisan
   └─> Distribution chart (same as product page)

8. ON BUYER'S PROFILE (Private)
   ├─> "My Reviews" page
   ├─> List of all reviews left by buyer
   ├─> Actions per review:
   │   ├─> Edit review
   │   ├─> Delete review (within 30 days)
   │   └─> View product
   └─> Stats: Total reviews, avg rating given, helpful votes received

────────────────────────────────────────────────────────────
PART 3: ARTISAN RESPONSE
────────────────────────────────────────────────────────────

9. ARTISAN SEES REVIEW
   ├─> Notification received (as described)
   ├─> Opens /artisan/reviews
   ├─> List of all reviews for their products
   │   ├─> Sort by: Newest | Awaiting response | Rating (low to high)
   │   └─> Filter: Responded | Not responded | Reported
   │
   └─> Clicks review → detail view

10. RESPOND TO REVIEW
    ├─> Review detail shows:
    │   ├─> Full review content
    │   ├─> Buyer name (first name only)
    │   ├─> Purchase date
    │   └─> "Respond to this review" button (if not yet responded)
    │
    ├─> Clicks "Respond"
    ├─> Text area opens (max 500 chars)
    ├─> Placeholder: "Thank you for your feedback! We're glad you loved it..."
    ├─> Artisan types response
    ├─> Clicks "Post Response"
    │
    ├─> System:
    │   ├─> Saves response in reviews table (artisan_response, artisan_responded_at)
    │   ├─> Notification to buyer: "[Artisan] responded to your review"
    │   └─> Response appears publicly under review
    │
    └─> RULES:
        ├─> Only 1 response allowed (no back-and-forth)
        ├─> Cannot edit response after posting (prevents abuse)
        └─> Admin can remove inappropriate responses

────────────────────────────────────────────────────────────
PART 4: MODERATION & REPORTING
────────────────────────────────────────────────────────────

11. BUYER/ARTISAN REPORTS REVIEW
    ├─> "Report" link on each review
    ├─> Modal: "Why are you reporting this review?"
    │   ├─> Options (radio):
    │   │   ├─> Spam or fake
    │   │   ├─> Offensive language
    │   │   ├─> Not about the product
    │   │   ├─> Conflict of interest (competitor)
    │   │   └─> Other (text field)
    │   └─> Submit
    │
    ├─> System:
    │   ├─> UPDATE reviews SET is_reported = TRUE, report_reason
    │   ├─> Notification to admin
    │   └─> Review stays visible pending admin review
    │
    └─> Confirmation: "Thank you. We'll review this within 24 hours."

12. ADMIN REVIEW MODERATION
    ├─> Admin opens /admin/reviews/reported
    ├─> Queue of flagged reviews
    ├─> Admin reads review + reason
    │
    ├─> DECISION:
    │   ├─> KEEP VISIBLE:
    │   │   ├─> Mark is_reported = FALSE
    │   │   └─> Notify reporter: "After review, we found no violation."
    │   │
    │   ├─> HIDE REVIEW:
    │   │   ├─> SET status = 'hidden'
    │   │   ├─> Review no longer public but stored
    │   │   ├─> Rating still counts in averages (or optionally exclude)
    │   │   └─> Notify buyer: "Your review was hidden: [reason]"
    │   │
    │   └─> REMOVE REVIEW:
    │       ├─> SET status = 'removed'
    │       ├─> Exclude from rating calculations
    │       ├─> Notify buyer with violation details
    │       └─> Strike against buyer (3 strikes = review ban)
    │
    └─> Admin can also:
        ├─> Edit review (emergency typo fix)
        ├─> Respond officially as "CraftBangla Team"
        └─> Contact buyer/artisan for clarification

────────────────────────────────────────────────────────────
ADDITIONAL FEATURES
────────────────────────────────────────────────────────────

HELPFUL VOTES:
├─> Buyers can mark reviews as "Helpful" (thumbs up)
├─> Count displayed: "12 people found this helpful"
├─> Sorting option: "Most helpful" (high vote count + recent)
└─> Limit: 1 vote per user per review

VERIFIED PURCHASE BADGE:
├─> All reviews auto-tagged "Verified Purchase" (since only buyers can review purchased items)
├─> Badge increases trust vs platforms that allow any review
└─> Displayed prominently on each review

REVIEW INCENTIVES:
├─> Gamification (future phase):
│   ├─> Review badges: First Review, Photographer (5+ photos), Detailed Reviewer
│   ├─> Loyalty points: 50 points per review
│   └─> Monthly raffle: all reviewers entered, win ৳1000 credit
│
└─> Reminder campaigns:
    ├─> Email 3 days after delivery if no review
    ├─> Email 7 days after delivery (last reminder)
    └─> In-app banner on next visit

ANALYTICS (Artisan Dashboard):
├─> /artisan/analytics/reviews
├─> Metrics:
│   ├─> Avg rating (trend over time)
│   ├─> Total reviews
│   ├─> Response rate
│   ├─> Rating distribution
│   ├─> Most mentioned keywords (NLP, future)
│   └─> Comparison to category average
│
└─> Insights:
    ├─> "Your 'fast shipping' score is 4.8 - above category average!"
    ├─> "Consider improving packaging - 12% mention damaged items"
    └─> Actionable recommendations
```

---

### 3.6 Payment & Commission Flow (Detailed)

```
┌─────────────────────────────────────────────────────────────┐
│ PAYMENT & COMMISSION ARCHITECTURE                           │
└─────────────────────────────────────────────────────────────┘

OBJECTIVES:
✓ Secure payment processing (PCI compliant for cards, bKash for local)
✓ Automated commission split (platform takes 15%, artisan gets 85%)
✓ Support local (BDT) and international (USD/EUR/GBP) payments
✓ Transparent fee breakdown for buyers and artisans
✓ Reliable payout system to artisans (weekly/bi-weekly cycles)
✓ Fraud prevention and dispute handling

────────────────────────────────────────────────────────────
PART 1: LOCAL PAYMENTS (Bangladesh)
────────────────────────────────────────────────────────────

PAYMENT METHODS:
1. bKash (most popular mobile wallet)
2. Nagad (second mobile wallet)
3. Credit/Debit Cards (via SSLCommerz)
4. Cash on Delivery (COD) - optional, higher risk

────────────────────────────────────────────────────────────
SCENARIO A: bKash Payment Flow
────────────────────────────────────────────────────────────

1. CHECKOUT
   ├─> Buyer at checkout page
   ├─> Order total: ৳3,500
   ├─> Selects payment method: "bKash"
   ├─> Clicks "Place Order & Pay"
   │
   ├─> Frontend:
   │   ├─> POST /api/orders/create
   │   └─> Body: { cart_items, address_id, payment_method: 'bkash' }
   │
   └─> Backend (API route):
       ├─> Validate cart (stock, prices)
       ├─> Calculate commission:
       │   ├─> Subtotal: ৳3,200 (products)
       │   ├─> Shipping: ৳300
       │   ├─> Total: ৳3,500
       │   ├─> Platform commission: ৳480 (15% of product subtotal)
       │   ├─> Artisan earnings: ৳2,720 (85%)
       │   └─> Store in order_items.artisan_earnings
       │
       ├─> Create order record:
       │   ├─> orders table:
       │   │   ├─> buyer_id, total_amount=3500, currency='BDT'
       │   │   ├─> status='pending_payment'
       │   │   ├─> payment_provider='bkash'
       │   │   └─> order_id generated (e.g., CRB202501170001)
       │   │
       │   └─> order_items table (one per product):
       │       ├─> product_id, artisan_id, quantity, unit_price
       │       ├─> commission_rate=0.15
       │       └─> artisan_earnings (calculated)
       │
       └─> Initiate bKash payment:
           ├─> Call bKash Merchant API: createPayment
           ├─> Params:
           │   ├─> amount: 3500
           │   ├─> merchantInvoiceNumber: order_id
           │   ├─> intent: 'sale'
           │   └─> callbackURL: 'https://craftbangla.com/api/webhooks/bkash/callback'
           │
           ├─> bKash returns:
           │   ├─> paymentID
           │   ├─> bkashURL (buyer redirect URL)
           │   └─> Store paymentID in orders.payment_intent_id
           │
           └─> Return to frontend: { redirectURL: bkashURL }

2. BUYER REDIRECTED TO bKASH
   ├─> Buyer lands on bKash payment page
   ├─> Enters bKash account number
   ├─> Receives OTP on phone
   ├─> Enters OTP + PIN
   ├─> bKash processes payment
   │
   └─> Payment outcome:
       ├─> SUCCESS → bKash redirects to callbackURL?status=success&paymentID=xxx
       └─> FAILURE → redirects to callbackURL?status=failure&paymentID=xxx

3. WEBHOOK/CALLBACK HANDLING
   ├─> Backend route: /api/webhooks/bkash/callback
   ├─> Query params: { status, paymentID }
   │
   ├─> IF status === 'success':
   │   ├─> Call bKash API: executePayment(paymentID) to finalize
   │   ├─> bKash returns:
   │   │   ├─> trxID (transaction ID)
   │   │   ├─> transactionStatus: 'Completed'
   │   │   └─> amount
   │   │
   │   ├─> UPDATE orders:
   │   │   ├─> status = 'paid'
   │   │   ├─> payment_transaction_id = trxID
   │   │   ├─> paid_at = NOW()
   │   │   └─> Trigger order fulfillment workflow
   │   │
   │   ├─> Notifications:
   │   │   ├─> Buyer: "Payment successful! Order confirmed."
   │   │   └─> Artisan: "New order! Prepare to ship."
   │   │
   │   └─> Redirect buyer to: /orders/[order_id]/success
   │
   └─> IF status === 'failure':
       ├─> UPDATE orders.status = 'payment_failed'
       ├─> Release stock (if was reserved)
       ├─> Redirect buyer to: /checkout?error=payment_failed
       └─> Show retry option

4. COMMISSION HANDLING (Local Payments)
   ├─> bKash payment goes to platform's bKash Merchant account (full ৳3,500)
   ├─> Platform holds funds temporarily
   │
   ├─> Commission split NOT automatic (bKash doesn't support split)
   │
   └─> Payout handled separately (see PAYOUT section below)

────────────────────────────────────────────────────────────
SCENARIO B: SSLCommerz (Card) Payment Flow
────────────────────────────────────────────────────────────

Similar to bKash but:
├─> Use SSLCommerz API instead
├─> Buyer enters card details on SSL gateway
├─> 3D Secure authentication
├─> Callback to /api/webhooks/sslcommerz
├─> Verify transaction via SSL IPN (Instant Payment Notification)
└─> Same commission logic applies

────────────────────────────────────────────────────────────
PART 2: INTERNATIONAL PAYMENTS (Stripe Connect)
────────────────────────────────────────────────────────────

OBJECTIVE: Auto-split payment at transaction level
- Buyer pays in USD/EUR/GBP
- Stripe holds platform commission
- Artisan portion auto-transferred to their Stripe Connect account (in BDT)

────────────────────────────────────────────────────────────
SCENARIO C: Stripe Connect Payment Flow
────────────────────────────────────────────────────────────

1. ARTISAN ONBOARDING (Stripe Connect)
   ├─> During artisan registration (or later in dashboard)
   ├─> Artisan clicks "Connect Stripe for International Sales"
   │
   ├─> Backend:
   │   ├─> POST to Stripe API: Create Connected Account
   │   ├─> Type: 'express' (easiest for small sellers)
   │   ├─> Country: 'BD'
   │   ├─> Capabilities: ['card_payments', 'transfers']
   │   ├─> Stripe returns: account_id (e.g., acct_ABC123)
   │   └─> Store in payment_methods_artisan.stripe_connect_account_id
   │
   ├─> Generate Stripe onboarding link:
   │   ├─> accountLinks.create()
   │   ├─> return_url: 'https://craftbangla.com/artisan/stripe/success'
   │   ├─> refresh_url: 'https://craftbangla.com/artisan/stripe/retry'
   │   └─> Redirect artisan to Stripe's onboarding flow
   │
   ├─> Artisan completes Stripe onboarding:
   │   ├─> Provides business info (name, address)
   │   ├─> Bank account details (for BDT payout)
   │   ├─> ID verification (passport/NID)
   │   └─> Stripe verifies and activates account
   │
   └─> Webhook: account.updated
       ├─> Stripe notifies platform when account fully verified
       ├─> Update artisan_profiles: stripe_onboarding_complete = TRUE
       └─> Artisan's products now eligible for international sales

2. INTERNATIONAL BUYER CHECKOUT
   ├─> Buyer (from USA) views product priced at ৳3,200
   ├─> System converts to USD (using live exchange rate + margin):
   │   ├─> Exchange rate: 1 USD = 110 BDT (example)
   │   ├─> Base price in USD: 3200/110 = $29.09
   │   ├─> Markup (optional, 5%): $29.09 * 1.05 = $30.55
   │   └─> Display price: $30.55 USD
   │
   ├─> Buyer adds to cart
   ├─> At checkout:
   │   ├─> Subtotal: $30.55
   │   ├─> Shipping (DHL): $25.00
   │   ├─> Total: $55.55 USD
   │   └─> Platform fee (15%): embedded, not shown separately
   │
   └─> Selects "Pay with Credit Card" (Stripe)

3. PAYMENT INTENT CREATION (Backend)
   ├─> POST /api/orders/create
   ├─> Backend logic:
   │   ├─> Validate cart, calculate totals
   │   ├─> Get artisan's stripe_connect_account_id from order_items
   │   │
   │   ├─> Calculate commission split:
   │   │   ├─> Product subtotal in USD: $30.55
   │   │   ├─> Platform commission (15%): $4.58
   │   │   ├─> Artisan earning: $25.97 (85%)
   │   │   ├─> Shipping: $25.00 (goes to platform or shipping partner)
   │   │   └─> Total charge: $55.55
   │   │
   │   ├─> Create Stripe PaymentIntent:
   │       stripe.paymentIntents.create({
   │         amount: 5555,  // in cents
   │         currency: 'usd',
   │         application_fee_amount: 458,  // platform commission in cents
   │         transfer_data: {
   │           destination: artisan_stripe_account_id,  // artisan's connect account
   │           amount: 2597  // artisan portion in cents (auto-transferred)
   │         },
   │         metadata: {
   │           order_id: 'CRB202501170001',
   │           artisan_id: '...'
   │         }
   │       })
   │   │
   │   ├─> Stripe returns: { clientSecret, id: pi_xxx }
   │   ├─> Store in orders.payment_intent_id
   │   └─> Return clientSecret to frontend
   │
   └─> Frontend: Initialize Stripe Elements with clientSecret

4. BUYER PAYMENT (Frontend)
   ├─> Stripe card element embedded in checkout page
   ├─> Buyer enters card details (Stripe.js handles securely, never touches our server)
   ├─> Clicks "Pay $55.55"
   ├─> Stripe.confirmCardPayment(clientSecret)
   │
   ├─> Stripe processes:
   │   ├─> Validates card
   │   ├─> 3D Secure (if required)
   │   ├─> Charges $55.55 from buyer
   │   ├─> Deducts $4.58 as platform fee (held in platform Stripe account)
   │   ├─> Transfers $25.97 to artisan's Connect account (converted to BDT automatically)
   │   └─> Returns success
   │
   └─> Frontend receives payment success event

5. WEBHOOK CONFIRMATION
   ├─> Stripe sends webhook: payment_intent.succeeded
   ├─> Received at: /api/webhooks/stripe
   ├─> Verify signature (Stripe-Signature header)
   │
   ├─> Extract data:
   │   ├─> payment_intent_id
   │   ├─> amount_received
   │   ├─> application_fee_amount
   │   └─> metadata.order_id
   │
   ├─> UPDATE orders:
   │   ├─> status = 'paid'
   │   ├─> payment_transaction_id = payment_intent_id
   │   ├─> paid_at = NOW()
   │   └─> Trigger fulfillment workflow
   │
   └─> Notifications sent (same as local flow)

6. ARTISAN PAYOUT (Automatic via Stripe)
   ├─> Artisan's $25.97 auto-transferred to their Connect account
   ├─> Stripe converts USD → BDT at their exchange rate
   ├─> Artisan receives ~৳2,856 BDT (25.97 * 110)
   │
   ├─> Stripe payouts to artisan's bank account:
   │   ├─> Schedule: weekly or instant (depending on Stripe settings)
   │   ├─> Stripe deducts their processing fee (~2.9% + 30¢)
   │   └─> Artisan sees payout in bank within 2-7 days
   │
   └─> Platform tracks this in payouts table for transparency:
       ├─> payout_method = 'stripe_connect'
       ├─> status = 'paid' (synced via Stripe webhook)
       └─> Artisan can view in dashboard: "Payout via Stripe: ৳2,856"

────────────────────────────────────────────────────────────
PART 3: PAYOUT MANAGEMENT (For Local Payments)
────────────────────────────────────────────────────────────

Since bKash/SSLCommerz don't auto-split, platform must manually payout:

1. EARNINGS ACCUMULATION
   ├─> After each completed order (status = 'delivered'):
   │   ├─> order_items.artisan_earnings is calculated
   │   └─> These are "pending payout"
   │
   └─> Artisan dashboard shows:
       ├─> "Pending Earnings": ৳8,450 (sum of unpaid order_items)
       ├─> "Next Payout": Jan 20 (every Monday, for example)
       └─> "Lifetime Earnings": ৳125,000

2. PAYOUT CYCLE (Weekly/Bi-weekly)
   ├─> Every Monday (automated cron job or manual admin trigger)
   │
   ├─> System runs payout generation:
   │   ├─> FOR EACH artisan WITH pending_earnings > threshold (e.g., ৳500):
   │   │   ├─> Calculate total pending: SUM(order_items.artisan_earnings WHERE status='delivered' AND payout_id IS NULL)
   │   │   ├─> CREATE payouts record:
   │   │   │   ├─> artisan_id
   │   │   │   ├─> total_amount (e.g., ৳8,450)
   │   │   │   ├─> period_start: 2025-01-13
   │   │   │   ├─> period_end: 2025-01-19
   │   │   │   ├─> status: 'pending'
   │   │   │   └─> payment_method_id (artisan's preferred: bKash or bank)
   │   │   │
   │   │   └─> Link order_items to this payout (UPDATE order_items SET payout_id)
   │   │
   │   └─> Notification to artisan: "Your payout of ৳8,450 is being processed."
   │
   └─> Payouts now in admin queue: /admin/payouts/pending

3. ADMIN PAYOUT APPROVAL
   ├─> Admin reviews pending payouts
   ├─> Checks for:
   │   ├─> Fraud flags (unusual patterns)
   │   ├─> Artisan account status (not suspended)
   │   └─> Balance availability in platform account
   │
   ├─> APPROVE:
   │   ├─> Click "Approve Payout"
   │   ├─> IF bKash:
   │   │   ├─> Use bKash B2C Payment API (wallet to wallet)
   │   │   ├─> Transfer ৳8,450 to artisan's bKash number
   │   │   ├─> Store transaction ID
   │   │   └─> Mark payouts.status = 'processing'
   │   │
   │   ├─> IF Bank Transfer:
   │   │   ├─> Export CSV with bank details
   │   │   ├─> Upload to bank portal (manual first, API integration later)
   │   │   ├─> Mark payouts.status = 'processing'
   │   │   └─> After bank confirms (2-3 days): mark 'paid'
   │   │
   │   └─> Notification to artisan: "Payout sent! Check your bKash/bank."
   │
   └─> UPDATE payouts:
       ├─> status = 'paid'
       ├─> paid_at = NOW()
       └─> Update artisan dashboard: "Paid Earnings": ৳8,450 added

4. PAYOUT FAILURE HANDLING
   ├─> IF bKash transfer fails (invalid number, limit exceeded):
   │   ├─> Mark payouts.status = 'failed'
   │   ├─> notes = failure reason
   │   ├─> Notification to artisan: "Payout failed: [reason]. Please update your bKash number."
   │   └─> Admin can retry after artisan fixes info
   │
   └─> Artisan updates payment method → admin retries

────────────────────────────────────────────────────────────
PART 4: TRANSPARENCY & BUYER/ARTISAN VIEW
────────────────────────────────────────────────────────────

BUYER VIEW (Checkout Page):
┌─────────────────────────────────────────────────────────┐
│ Order Summary                                           │
├─────────────────────────────────────────────────────────┤
│ Nokshi Kantha Bedspread        ৳3,200                   │
│ Shipping (Pathao)              ৳300                     │
│ ─────────────────────────────────────                   │
│ Total                          ৳3,500                   │
│                                                         │
│ ℹ️ Fair Trade Breakdown (view details)                  │
│   └─> Artisan earns ৳2,720 (85%)                        │
│       Platform fee ৳480 (covers payment, hosting, etc.) │
└─────────────────────────────────────────────────────────┘

ARTISAN VIEW (Dashboard):
┌─────────────────────────────────────────────────────────┐
│ Earnings Overview                                       │
├─────────────────────────────────────────────────────────┤
│ Pending Earnings        ৳8,450                          │
│   (from 12 delivered orders)                            │
│                                                         │
│ Next Payout             Jan 20, 2025                    │
│                                                         │
│ Last Payout             ৳15,200 (Jan 13)                │
│   Status: Paid to bKash 01712XXXXXX                     │
│                                                         │
│ Lifetime Earnings       ৳125,000                        │
│   Commission paid       ৳22,058 (platform fee)          │
│   Net received          ৳102,942                        │
│                                                         │
│ [View Payout History] [Update Payment Method]          │
└─────────────────────────────────────────────────────────┘

PAYOUT HISTORY (Artisan):
Table showing:
├─> Payout date
├─> Period
├─> Amount
├─> Method (bKash/Bank/Stripe)
├─> Status (Pending/Processing/Paid/Failed)
└─> Download invoice (PDF)

────────────────────────────────────────────────────────────
EDGE CASES & SAFEGUARDS
────────────────────────────────────────────────────────────

1. REFUNDS & RETURNS
   ├─> Buyer requests refund after delivery
   ├─> Admin approves
   ├─> IF paid via Stripe:
   │   ├─> Issue Stripe refund (auto-reverses transfer to artisan)
   │   └─> Artisan's Stripe balance debited
   │
   ├─> IF paid via bKash:
   │   ├─> Platform refunds buyer from merchant account
   │   ├─> Deduct from artisan's next payout OR request repayment
   │   └─> UPDATE order_items.artisan_earnings = 0 (or negative balance)
   │
   └─> Notification to artisan: "Order refunded. ৳2,720 deducted from next payout."

2. CHARGEBACKS (International Cards)
   ├─> Buyer disputes charge with bank
   ├─> Stripe notifies via webhook: charge.dispute.created
   ├─> Platform handles:
   │   ├─> Hold artisan payout until resolved
   │   ├─> Provide evidence to Stripe (tracking, delivery confirmation)
   │   ├─> IF chargeback lost: deduct from artisan (if goods not delivered) or platform absorbs (if fraud)
   │   └─> IF won: release payout
   │
   └─> 3-month hold on new artisan payouts if chargeback rate > 1%

3. MULTI-ARTISAN ORDERS
   ├─> Buyer orders from 3 different artisans in one cart:
   │   ├─> Product A from Artisan 1: ৳1,000
   │   ├─> Product B from Artisan 2: ৳800
   │   └─> Product C from Artisan 3: ৳1,200
   │
   ├─> Total: ৳3,000 + ৳300 shipping = ৳3,300
   │
   ├─> Commission split per artisan:
   │   ├─> Artisan 1 earns: ৳850 (85% of ৳1,000)
   │   ├─> Artisan 2 earns: ৳680 (85% of ৳800)
   │   ├─> Artisan 3 earns: ৳1,020 (85% of ৳1,200)
   │   └─> Platform: ৳450 total commission + ৳300 shipping
   │
   ├─> FOR Stripe (international):
   │   ├─> LIMITATION: PaymentIntent supports only ONE destination (Stripe Connect account)
   │   ├─> SOLUTION:
   │   │   ├─> Option A: Create separate transactions per artisan (bad UX, multiple charges)
   │   │   ├─> Option B: Platform receives full payment, manually transfer to artisans via Stripe Transfers API
   │   │   └─> **RECOMMENDED**: Option B
   │   │
   │   └─> Implementation:
   │       ├─> Create PaymentIntent WITHOUT transfer_data (platform receives all)
   │       ├─> After payment success, loop through artisans:
   │       │   FOR EACH artisan IN order_items:
   │       │     stripe.transfers.create({
   │       │       amount: artisan_earnings_in_cents,
   │       │       currency: 'usd',
   │       │       destination: artisan_stripe_account_id,
   │       │       transfer_group: order_id  // groups related transfers
   │       │     })
   │       │
   │       └─> Each artisan gets their portion, platform keeps commission
   │
   └─> Track each transfer in database for reconciliation

4. MINIMUM PAYOUT THRESHOLD
   ├─> Artisan must reach ৳500 to receive payout (avoids processing fees for tiny amounts)
   ├─> IF below threshold:
   │   └─> Earnings roll over to next payout cycle
   │
   └─> Artisan can request manual payout if waiting > 30 days (admin approval)

5. TAX & COMPLIANCE (Future)
   ├─> Platform collects 15% commission
   ├─> Platform responsible for VAT (if applicable in BD)
   ├─> Artisans responsible for their own income tax
   ├─> Platform provides:
   │   ├─> Annual earnings statement (PDF download)
   │   ├─> Transaction history export (CSV)
   │   └─> 1099-equivalent for international sellers (if selling to US buyers)
   │
   └─> Integrate with accounting software (future): QuickBooks, Wave

6. FRAUD PREVENTION
   ├─> Stripe Radar (automatic fraud detection for cards)
   ├─> Velocity checks:
   │   ├─> Flag artisan if >5% refund rate
   │   ├─> Flag buyer if >3 failed payments in 24 hours
   │   └─> Require manual review for orders >$500
   │
   ├─> Bank/bKash verification:
   │   ├─> Test micro-deposit (send ৳1, ask to confirm)
   │   └─> Verify artisan's bKash number matches NID name
   │
   └─> Admin alerts for suspicious patterns:
       ├─> Same buyer ordering from same artisan repeatedly (potential fake reviews)
       ├─> High-value orders to new addresses
       └─> Artisan with sudden spike in sales (possible compromised account)
```

This payment and commission architecture ensures:
✅ **Security** - PCI compliance via Stripe/SSL, no card data stored
✅ **Transparency** - Buyers and artisans see exact breakdowns
✅ **Automation** - International splits via Stripe Connect, local via scheduled payouts
✅ **Reliability** - Webhook redundancy, manual admin oversight, fraud detection
✅ **Scalability** - Supports multi-artisan orders, multi-currency, high volume

---

## 4. Complete Tech Stack Specification

I'll continue with the complete tech stack and database schema next. Should I proceed?

