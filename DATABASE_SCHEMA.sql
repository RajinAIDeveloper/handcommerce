-- ============================================================================
-- CRAFTBANGLA DATABASE SCHEMA
-- Supabase PostgreSQL Schema with Row Level Security (RLS)
-- ============================================================================

-- ============================================================================
-- EXTENSIONS
-- ============================================================================

CREATE EXTENSION IF NOT EXISTS "uuid-ossp";
CREATE EXTENSION IF NOT EXISTS "pgcrypto";
CREATE EXTENSION IF NOT EXISTS "pg_trgm"; -- For fuzzy search

-- ============================================================================
-- CUSTOM TYPES (ENUMS)
-- ============================================================================

CREATE TYPE user_role AS ENUM ('artisan', 'buyer_local', 'buyer_international', 'admin');
CREATE TYPE kyc_status AS ENUM ('pending', 'approved', 'rejected');
CREATE TYPE product_status AS ENUM ('draft', 'pending_approval', 'active', 'paused', 'rejected', 'archived');
CREATE TYPE order_status AS ENUM ('pending_payment', 'paid', 'processing', 'shipped', 'delivered', 'completed', 'cancelled', 'refunded');
CREATE TYPE order_item_status AS ENUM ('pending', 'confirmed', 'preparing', 'ready', 'shipped', 'delivered', 'cancelled', 'refunded');
CREATE TYPE payment_provider AS ENUM ('bkash', 'nagad', 'sslcommerz', 'stripe', 'cod');
CREATE TYPE payout_status AS ENUM ('pending', 'processing', 'paid', 'failed');
CREATE TYPE payout_method_type AS ENUM ('bkash', 'bank', 'stripe_connect');
CREATE TYPE conversation_context_type AS ENUM ('product', 'order', 'custom', 'general');
CREATE TYPE message_type AS ENUM ('text', 'system', 'image', 'document');
CREATE TYPE review_status AS ENUM ('visible', 'hidden', 'removed');
CREATE TYPE custom_order_status AS ENUM ('pending', 'quoted', 'accepted', 'rejected', 'in_progress', 'completed', 'cancelled');
CREATE TYPE shipping_provider AS ENUM ('sundarban', 'pathao', 'dhl', 'fedex', 'steadfast', 'platform_managed');

-- ============================================================================
-- TABLES
-- ============================================================================

-- ----------------------------------------------------------------------------
-- USERS & PROFILES
-- ----------------------------------------------------------------------------

-- Users table (extends Supabase auth.users)
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    auth_user_id UUID UNIQUE REFERENCES auth.users(id) ON DELETE CASCADE,
    role user_role NOT NULL DEFAULT 'buyer_local',
    full_name TEXT NOT NULL,
    email TEXT UNIQUE,
    phone TEXT UNIQUE,
    country TEXT DEFAULT 'BD',
    is_active BOOLEAN DEFAULT TRUE,
    is_verified BOOLEAN DEFAULT FALSE,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Artisan profiles
CREATE TABLE artisan_profiles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID UNIQUE NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    studio_name TEXT NOT NULL,
    bio TEXT,
    district TEXT,
    upazila TEXT,
    village TEXT,
    full_address TEXT,
    profile_image_url TEXT,
    cover_image_url TEXT,
    workshop_images JSONB DEFAULT '[]', -- Array of image URLs
    craft_specializations TEXT[] DEFAULT '{}', -- Array of craft types
    kyc_status kyc_status DEFAULT 'pending',
    kyc_reviewer_id UUID REFERENCES users(id),
    kyc_rejected_reason TEXT,
    verified_at TIMESTAMPTZ,
    rating_avg NUMERIC(3,2) DEFAULT 0 CHECK (rating_avg >= 0 AND rating_avg <= 5),
    rating_count INTEGER DEFAULT 0,
    total_sales INTEGER DEFAULT 0,
    total_revenue_bdt NUMERIC(12,2) DEFAULT 0,
    is_export_certified BOOLEAN DEFAULT FALSE,
    stripe_onboarding_complete BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Artisan verification documents
CREATE TABLE artisan_verification_documents (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    artisan_id UUID NOT NULL REFERENCES artisan_profiles(id) ON DELETE CASCADE,
    document_type TEXT NOT NULL, -- 'nid_front', 'nid_back', 'trade_license', 'craft_sample', 'other'
    file_url TEXT NOT NULL,
    status kyc_status DEFAULT 'pending',
    reviewer_id UUID REFERENCES users(id),
    review_notes TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Payment methods for artisans
CREATE TABLE payment_methods_artisan (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    artisan_id UUID NOT NULL REFERENCES artisan_profiles(id) ON DELETE CASCADE,
    method_type payout_method_type NOT NULL,
    is_default BOOLEAN DEFAULT FALSE,

    -- bKash fields
    bkash_number TEXT,
    bkash_account_name TEXT,

    -- Bank fields
    bank_name TEXT,
    bank_branch TEXT,
    account_name TEXT,
    account_number TEXT,
    routing_number TEXT,

    -- Stripe Connect fields
    stripe_connect_account_id TEXT UNIQUE,
    stripe_account_status TEXT, -- 'pending', 'active', 'restricted'

    is_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),

    CONSTRAINT only_one_default_per_artisan UNIQUE NULLS NOT DISTINCT (artisan_id, is_default)
);

-- ----------------------------------------------------------------------------
-- CATALOG: CATEGORIES & PRODUCTS
-- ----------------------------------------------------------------------------

-- Categories (hierarchical)
CREATE TABLE categories (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    slug TEXT UNIQUE NOT NULL,
    name_en TEXT NOT NULL,
    name_bn TEXT,
    description_en TEXT,
    description_bn TEXT,
    parent_id UUID REFERENCES categories(id) ON DELETE SET NULL,
    icon_url TEXT,
    banner_url TEXT,
    sort_order INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    product_count INTEGER DEFAULT 0, -- Denormalized for performance
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Products
CREATE TABLE products (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    artisan_id UUID NOT NULL REFERENCES artisan_profiles(id) ON DELETE CASCADE,
    category_id UUID NOT NULL REFERENCES categories(id),

    -- Basic info
    title_en TEXT NOT NULL,
    title_bn TEXT,
    slug TEXT NOT NULL, -- Generated from title + random suffix
    short_description_en TEXT,
    short_description_bn TEXT,
    description_en TEXT NOT NULL,
    description_bn TEXT,

    -- Pricing
    base_price_bdt NUMERIC(10,2) NOT NULL CHECK (base_price_bdt >= 0),
    compare_at_price_bdt NUMERIC(10,2) CHECK (compare_at_price_bdt >= base_price_bdt),
    currency TEXT DEFAULT 'BDT',

    -- Inventory
    sku TEXT,
    stock_qty INTEGER DEFAULT 0 CHECK (stock_qty >= 0),
    track_inventory BOOLEAN DEFAULT TRUE,
    allow_backorder BOOLEAN DEFAULT FALSE,

    -- Shipping
    weight_grams INTEGER,
    dimension_length_cm NUMERIC(6,2),
    dimension_width_cm NUMERIC(6,2),
    dimension_height_cm NUMERIC(6,2),
    is_fragile BOOLEAN DEFAULT FALSE,
    lead_time_days INTEGER DEFAULT 3, -- Days to prepare

    -- Export readiness
    is_export_ready BOOLEAN DEFAULT FALSE,
    hs_code TEXT, -- Harmonized System code for customs

    -- Product attributes
    materials TEXT[], -- Array of materials
    sustainability_tags TEXT[] DEFAULT '{}', -- eco-friendly, jute, natural_dye, etc.
    is_customizable BOOLEAN DEFAULT FALSE,
    customization_instructions TEXT,
    care_instructions TEXT,
    craft_heritage TEXT, -- Story of the craft tradition
    time_to_make_hours INTEGER, -- How long to create one unit

    -- Status & approval
    status product_status DEFAULT 'draft',
    admin_reviewer_id UUID REFERENCES users(id),
    reviewed_at TIMESTAMPTZ,
    rejection_reason TEXT,
    published_at TIMESTAMPTZ,

    -- Metrics (denormalized for performance)
    view_count INTEGER DEFAULT 0,
    favorite_count INTEGER DEFAULT 0,
    sale_count INTEGER DEFAULT 0,
    rating_avg NUMERIC(3,2) DEFAULT 0 CHECK (rating_avg >= 0 AND rating_avg <= 5),
    rating_count INTEGER DEFAULT 0,

    -- SEO
    meta_title TEXT,
    meta_description TEXT,

    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),

    CONSTRAINT unique_slug UNIQUE (slug)
);

-- Product images
CREATE TABLE product_images (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    product_id UUID NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    image_url TEXT NOT NULL,
    thumbnail_url TEXT, -- Optimized small version
    alt_text TEXT,
    is_primary BOOLEAN DEFAULT FALSE,
    sort_order INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW(),

    CONSTRAINT only_one_primary_per_product UNIQUE NULLS NOT DISTINCT (product_id, is_primary)
);

-- Product videos
CREATE TABLE product_videos (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    product_id UUID NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    video_url TEXT NOT NULL, -- Can be uploaded file or YouTube/Vimeo embed
    thumbnail_url TEXT,
    caption TEXT,
    duration_seconds INTEGER,
    sort_order INTEGER DEFAULT 0,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Product variants (optional, for size/color variations)
CREATE TABLE product_variants (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    product_id UUID NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    variant_name TEXT NOT NULL, -- e.g., "Red / Large"
    sku TEXT,
    price_adjustment_bdt NUMERIC(10,2) DEFAULT 0, -- +/- from base price
    stock_qty INTEGER DEFAULT 0 CHECK (stock_qty >= 0),
    image_url TEXT,
    sort_order INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- ADDRESSES
-- ----------------------------------------------------------------------------

CREATE TABLE addresses (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    full_name TEXT NOT NULL,
    phone TEXT NOT NULL,
    email TEXT,
    address_line1 TEXT NOT NULL,
    address_line2 TEXT,
    city TEXT,
    district TEXT,
    area TEXT, -- Thana/Upazila
    postal_code TEXT,
    country TEXT DEFAULT 'BD',
    is_default BOOLEAN DEFAULT FALSE,
    address_type TEXT, -- 'shipping', 'billing', 'both'
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),

    CONSTRAINT only_one_default_per_user UNIQUE NULLS NOT DISTINCT (user_id, is_default)
);

-- ----------------------------------------------------------------------------
-- ORDERS & TRANSACTIONS
-- ----------------------------------------------------------------------------

-- Orders
CREATE TABLE orders (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    order_number TEXT UNIQUE NOT NULL, -- Human-readable: CRB202501170001
    buyer_id UUID NOT NULL REFERENCES users(id) ON DELETE RESTRICT,

    -- Amounts
    currency TEXT DEFAULT 'BDT',
    subtotal_amount NUMERIC(12,2) NOT NULL, -- Sum of product prices
    shipping_amount NUMERIC(10,2) DEFAULT 0,
    tax_amount NUMERIC(10,2) DEFAULT 0,
    discount_amount NUMERIC(10,2) DEFAULT 0,
    platform_fee_amount NUMERIC(10,2) DEFAULT 0, -- Our commission
    total_amount NUMERIC(12,2) NOT NULL,

    -- Status
    status order_status DEFAULT 'pending_payment',

    -- Payment
    payment_provider payment_provider,
    payment_intent_id TEXT, -- Stripe PaymentIntent ID or bKash payment ID
    payment_transaction_id TEXT, -- Final transaction ID from gateway
    paid_at TIMESTAMPTZ,

    -- Shipping
    shipping_address_id UUID REFERENCES addresses(id),
    shipping_provider shipping_provider,
    shipping_tracking_number TEXT,
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    estimated_delivery_date DATE,

    -- Notes
    buyer_notes TEXT,
    admin_notes TEXT,
    cancellation_reason TEXT,

    -- Timestamps
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Order items (one per product, can have multiple artisans per order)
CREATE TABLE order_items (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    order_id UUID NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    product_id UUID NOT NULL REFERENCES products(id),
    variant_id UUID REFERENCES product_variants(id),
    artisan_id UUID NOT NULL REFERENCES artisan_profiles(id),

    -- Snapshot of product at time of purchase
    product_title TEXT NOT NULL,
    product_image_url TEXT,
    variant_name TEXT,

    -- Pricing
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL, -- In order currency
    line_subtotal NUMERIC(10,2) NOT NULL, -- quantity * unit_price
    commission_rate NUMERIC(5,4) DEFAULT 0.15, -- Platform commission (e.g., 0.15 = 15%)
    artisan_earnings NUMERIC(10,2), -- Calculated: line_subtotal * (1 - commission_rate)

    -- Status (can differ from order status for multi-artisan orders)
    status order_item_status DEFAULT 'pending',

    -- Fulfillment
    accepted_at TIMESTAMPTZ,
    rejected_at TIMESTAMPTZ,
    rejection_reason TEXT,
    prepared_at TIMESTAMPTZ,
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,

    -- Link to payout
    payout_id UUID REFERENCES payouts(id),

    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Order timeline events (for tracking)
CREATE TABLE order_events (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    order_id UUID NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    order_item_id UUID REFERENCES order_items(id),
    event_type TEXT NOT NULL, -- 'created', 'paid', 'confirmed', 'shipped', 'delivered', 'cancelled'
    event_data JSONB, -- Additional context
    actor_id UUID REFERENCES users(id), -- Who triggered the event
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- PAYOUTS
-- ----------------------------------------------------------------------------

-- Payouts to artisans
CREATE TABLE payouts (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    artisan_id UUID NOT NULL REFERENCES artisan_profiles(id) ON DELETE RESTRICT,

    -- Amount
    total_amount NUMERIC(12,2) NOT NULL,
    currency TEXT DEFAULT 'BDT',

    -- Period
    period_start DATE NOT NULL,
    period_end DATE NOT NULL,

    -- Status
    status payout_status DEFAULT 'pending',

    -- Payment method
    payment_method_id UUID REFERENCES payment_methods_artisan(id),

    -- Transaction details
    transaction_id TEXT, -- bKash trxID, Stripe transfer ID, or bank reference
    transaction_receipt_url TEXT,

    -- Admin
    approved_by UUID REFERENCES users(id),
    approved_at TIMESTAMPTZ,
    paid_at TIMESTAMPTZ,
    failed_at TIMESTAMPTZ,
    failure_reason TEXT,

    notes TEXT,

    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- REVIEWS & RATINGS
-- ----------------------------------------------------------------------------

CREATE TABLE reviews (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    order_item_id UUID UNIQUE NOT NULL REFERENCES order_items(id) ON DELETE CASCADE, -- One review per purchase
    buyer_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    artisan_id UUID NOT NULL REFERENCES artisan_profiles(id) ON DELETE CASCADE,
    product_id UUID NOT NULL REFERENCES products(id) ON DELETE CASCADE,

    -- Review content
    rating INTEGER NOT NULL CHECK (rating >= 1 AND rating <= 5),
    title TEXT,
    comment TEXT,
    review_images TEXT[] DEFAULT '{}', -- Array of image URLs
    recommendations TEXT[] DEFAULT '{}', -- ['true_to_description', 'high_quality', etc.]

    -- Status
    status review_status DEFAULT 'visible',
    is_edited BOOLEAN DEFAULT FALSE,
    is_reported BOOLEAN DEFAULT FALSE,
    report_reason TEXT,

    -- Artisan response
    artisan_response TEXT,
    artisan_responded_at TIMESTAMPTZ,

    -- Moderation
    moderator_id UUID REFERENCES users(id),
    moderated_at TIMESTAMPTZ,
    moderation_notes TEXT,

    -- Helpfulness
    helpful_count INTEGER DEFAULT 0,

    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Review helpfulness votes (to prevent duplicate votes)
CREATE TABLE review_votes (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    review_id UUID NOT NULL REFERENCES reviews(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    is_helpful BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW(),

    CONSTRAINT unique_vote_per_user UNIQUE (review_id, user_id)
);

-- ----------------------------------------------------------------------------
-- MESSAGING
-- ----------------------------------------------------------------------------

-- Conversations
CREATE TABLE conversations (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    created_by_user_id UUID NOT NULL REFERENCES users(id),
    context_type conversation_context_type DEFAULT 'general',
    context_id UUID, -- product_id, order_id, or custom_order_request_id

    -- Metadata
    last_message_at TIMESTAMPTZ,
    last_message_preview TEXT,

    -- Status
    is_blocked BOOLEAN DEFAULT FALSE,
    blocked_reason TEXT,
    blocked_by UUID REFERENCES users(id),
    blocked_at TIMESTAMPTZ,

    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Conversation participants (many-to-many: users <-> conversations)
CREATE TABLE conversation_participants (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    conversation_id UUID NOT NULL REFERENCES conversations(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    role user_role, -- Denormalized for easy filtering

    -- Read tracking
    last_read_at TIMESTAMPTZ,
    unread_count INTEGER DEFAULT 0,

    -- Notifications
    is_muted BOOLEAN DEFAULT FALSE,

    created_at TIMESTAMPTZ DEFAULT NOW(),

    CONSTRAINT unique_participant UNIQUE (conversation_id, user_id)
);

-- Messages
CREATE TABLE messages (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    conversation_id UUID NOT NULL REFERENCES conversations(id) ON DELETE CASCADE,
    sender_id UUID REFERENCES users(id) ON DELETE SET NULL, -- NULL for system messages

    -- Content
    content TEXT NOT NULL,
    message_type message_type DEFAULT 'text',
    attachment_url TEXT,
    attachment_type TEXT, -- 'image', 'document', 'video'
    attachment_filename TEXT,

    -- Metadata
    metadata JSONB, -- For structured data (e.g., quote details, product links)

    -- Read status (handled via last_read_at in participants)

    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- CUSTOM ORDERS
-- ----------------------------------------------------------------------------

CREATE TABLE custom_order_requests (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    buyer_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    artisan_id UUID NOT NULL REFERENCES artisan_profiles(id) ON DELETE CASCADE,
    product_id UUID REFERENCES products(id), -- Optional: based on existing product

    -- Request details
    description TEXT NOT NULL,
    reference_images TEXT[] DEFAULT '{}',
    preferred_deadline DATE,
    budget_min NUMERIC(10,2),
    budget_max NUMERIC(10,2),

    -- Status
    status custom_order_status DEFAULT 'pending',

    -- Quote from artisan
    quoted_price NUMERIC(10,2),
    quoted_currency TEXT DEFAULT 'BDT',
    quote_notes TEXT,
    quoted_at TIMESTAMPTZ,

    -- Acceptance
    accepted_at TIMESTAMPTZ,
    rejected_at TIMESTAMPTZ,
    rejection_reason TEXT,

    -- Linked to order if accepted
    order_id UUID REFERENCES orders(id),

    -- Conversation
    conversation_id UUID REFERENCES conversations(id),

    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- STORIES & CONTENT
-- ----------------------------------------------------------------------------

-- Artisan stories (blog-like content)
CREATE TABLE artisan_stories (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    artisan_id UUID NOT NULL REFERENCES artisan_profiles(id) ON DELETE CASCADE,
    slug TEXT UNIQUE NOT NULL,
    title TEXT NOT NULL,
    subtitle TEXT,
    content_markdown TEXT NOT NULL,
    hero_image_url TEXT,
    video_url TEXT,

    -- SEO
    meta_title TEXT,
    meta_description TEXT,

    -- Status
    is_published BOOLEAN DEFAULT FALSE,
    published_at TIMESTAMPTZ,

    -- Metrics
    view_count INTEGER DEFAULT 0,

    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Craft heritage articles (educational content)
CREATE TABLE craft_heritage_articles (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    slug TEXT UNIQUE NOT NULL,
    title_en TEXT NOT NULL,
    title_bn TEXT,
    content_markdown_en TEXT NOT NULL,
    content_markdown_bn TEXT,
    hero_image_url TEXT,
    category_id UUID REFERENCES categories(id), -- Link to craft category

    -- Author
    author_id UUID REFERENCES users(id),

    -- SEO
    meta_title TEXT,
    meta_description TEXT,

    -- Status
    is_published BOOLEAN DEFAULT FALSE,
    published_at TIMESTAMPTZ,

    -- Metrics
    view_count INTEGER DEFAULT 0,

    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- WISHLISTS & FAVORITES
-- ----------------------------------------------------------------------------

CREATE TABLE wishlists (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    product_id UUID NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ DEFAULT NOW(),

    CONSTRAINT unique_wishlist_item UNIQUE (user_id, product_id)
);

-- ----------------------------------------------------------------------------
-- SHIPPING
-- ----------------------------------------------------------------------------

-- Shipping zones (for rate calculation)
CREATE TABLE shipping_zones (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    name TEXT NOT NULL,
    zone_type TEXT NOT NULL, -- 'local', 'international'
    countries TEXT[], -- Array of ISO country codes
    districts TEXT[], -- For Bangladesh districts
    provider shipping_provider NOT NULL,

    -- Rates
    base_rate NUMERIC(10,2) NOT NULL,
    rate_per_kg NUMERIC(10,2) DEFAULT 0,
    rate_per_km NUMERIC(10,2) DEFAULT 0,
    free_shipping_threshold NUMERIC(10,2), -- Free if order > this amount

    -- Delivery estimates
    min_delivery_days INTEGER,
    max_delivery_days INTEGER,

    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- NOTIFICATIONS
-- ----------------------------------------------------------------------------

CREATE TABLE notifications (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,

    -- Notification content
    title TEXT NOT NULL,
    message TEXT NOT NULL,
    notification_type TEXT, -- 'order', 'message', 'review', 'payout', 'system'

    -- Action link
    action_url TEXT,
    action_label TEXT,

    -- Status
    is_read BOOLEAN DEFAULT FALSE,
    read_at TIMESTAMPTZ,

    -- Channel tracking
    sent_via_push BOOLEAN DEFAULT FALSE,
    sent_via_email BOOLEAN DEFAULT FALSE,
    sent_via_sms BOOLEAN DEFAULT FALSE,

    -- Metadata
    metadata JSONB,

    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ----------------------------------------------------------------------------
-- ADMIN & PLATFORM
-- ----------------------------------------------------------------------------

-- Platform settings (key-value store)
CREATE TABLE platform_settings (
    key TEXT PRIMARY KEY,
    value JSONB NOT NULL,
    description TEXT,
    updated_by UUID REFERENCES users(id),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Audit log (for admin actions)
CREATE TABLE audit_logs (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    user_id UUID REFERENCES users(id),
    action TEXT NOT NULL, -- 'approve_artisan', 'reject_product', 'process_refund', etc.
    entity_type TEXT, -- 'artisan', 'product', 'order', etc.
    entity_id UUID,
    old_values JSONB,
    new_values JSONB,
    ip_address INET,
    user_agent TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Feature flags
CREATE TABLE feature_flags (
    id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
    flag_key TEXT UNIQUE NOT NULL,
    is_enabled BOOLEAN DEFAULT FALSE,
    description TEXT,
    rollout_percentage INTEGER DEFAULT 0 CHECK (rollout_percentage >= 0 AND rollout_percentage <= 100),
    user_whitelist UUID[], -- Array of user IDs
    updated_by UUID REFERENCES users(id),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ============================================================================
-- INDEXES FOR PERFORMANCE
-- ============================================================================

-- Users
CREATE INDEX idx_users_auth_user_id ON users(auth_user_id);
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_phone ON users(phone);

-- Artisan profiles
CREATE INDEX idx_artisan_profiles_user_id ON artisan_profiles(user_id);
CREATE INDEX idx_artisan_profiles_kyc_status ON artisan_profiles(kyc_status);
CREATE INDEX idx_artisan_profiles_district ON artisan_profiles(district);
CREATE INDEX idx_artisan_profiles_rating ON artisan_profiles(rating_avg DESC);

-- Products
CREATE INDEX idx_products_artisan_id ON products(artisan_id);
CREATE INDEX idx_products_category_id ON products(category_id);
CREATE INDEX idx_products_status ON products(status);
CREATE INDEX idx_products_slug ON products(slug);
CREATE INDEX idx_products_rating ON products(rating_avg DESC);
CREATE INDEX idx_products_sale_count ON products(sale_count DESC);
CREATE INDEX idx_products_created_at ON products(created_at DESC);
CREATE INDEX idx_products_price ON products(base_price_bdt);

-- Full-text search on products
CREATE INDEX idx_products_title_search ON products USING gin(to_tsvector('english', title_en));
CREATE INDEX idx_products_description_search ON products USING gin(to_tsvector('english', description_en));

-- Fuzzy search on products (trigram)
CREATE INDEX idx_products_title_trigram ON products USING gin(title_en gin_trgm_ops);

-- Orders
CREATE INDEX idx_orders_buyer_id ON orders(buyer_id);
CREATE INDEX idx_orders_order_number ON orders(order_number);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_orders_created_at ON orders(created_at DESC);
CREATE INDEX idx_orders_payment_intent_id ON orders(payment_intent_id);

-- Order items
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_artisan_id ON order_items(artisan_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_order_items_status ON order_items(status);
CREATE INDEX idx_order_items_payout_id ON order_items(payout_id);

-- Payouts
CREATE INDEX idx_payouts_artisan_id ON payouts(artisan_id);
CREATE INDEX idx_payouts_status ON payouts(status);
CREATE INDEX idx_payouts_period ON payouts(period_start, period_end);

-- Reviews
CREATE INDEX idx_reviews_product_id ON reviews(product_id);
CREATE INDEX idx_reviews_artisan_id ON reviews(artisan_id);
CREATE INDEX idx_reviews_buyer_id ON reviews(buyer_id);
CREATE INDEX idx_reviews_status ON reviews(status);
CREATE INDEX idx_reviews_created_at ON reviews(created_at DESC);
CREATE INDEX idx_reviews_rating ON reviews(rating DESC);

-- Conversations
CREATE INDEX idx_conversations_context ON conversations(context_type, context_id);
CREATE INDEX idx_conversations_created_by ON conversations(created_by_user_id);

-- Conversation participants
CREATE INDEX idx_conversation_participants_user_id ON conversation_participants(user_id);
CREATE INDEX idx_conversation_participants_conversation_id ON conversation_participants(conversation_id);

-- Messages
CREATE INDEX idx_messages_conversation_id ON messages(conversation_id);
CREATE INDEX idx_messages_sender_id ON messages(sender_id);
CREATE INDEX idx_messages_created_at ON messages(created_at DESC);

-- Notifications
CREATE INDEX idx_notifications_user_id ON notifications(user_id);
CREATE INDEX idx_notifications_is_read ON notifications(is_read);
CREATE INDEX idx_notifications_created_at ON notifications(created_at DESC);

-- Wishlists
CREATE INDEX idx_wishlists_user_id ON wishlists(user_id);
CREATE INDEX idx_wishlists_product_id ON wishlists(product_id);

-- ============================================================================
-- TRIGGERS & FUNCTIONS
-- ============================================================================

-- Function: Update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Apply updated_at trigger to all relevant tables
CREATE TRIGGER update_users_updated_at BEFORE UPDATE ON users FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_artisan_profiles_updated_at BEFORE UPDATE ON artisan_profiles FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_products_updated_at BEFORE UPDATE ON products FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_orders_updated_at BEFORE UPDATE ON orders FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();
CREATE TRIGGER update_reviews_updated_at BEFORE UPDATE ON reviews FOR EACH ROW EXECUTE FUNCTION update_updated_at_column();

-- Function: Generate order number
CREATE OR REPLACE FUNCTION generate_order_number()
RETURNS TRIGGER AS $$
BEGIN
    NEW.order_number := 'CRB' || TO_CHAR(NOW(), 'YYYYMMDD') || LPAD(NEXTVAL('order_number_seq')::TEXT, 4, '0');
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Sequence for order numbers
CREATE SEQUENCE order_number_seq START 1;

-- Trigger: Auto-generate order number
CREATE TRIGGER generate_order_number_trigger
BEFORE INSERT ON orders
FOR EACH ROW
WHEN (NEW.order_number IS NULL)
EXECUTE FUNCTION generate_order_number();

-- Function: Update product rating when review is added/updated
CREATE OR REPLACE FUNCTION update_product_rating()
RETURNS TRIGGER AS $$
DECLARE
    avg_rating NUMERIC;
    total_reviews INTEGER;
BEGIN
    -- Calculate average rating for the product
    SELECT AVG(rating), COUNT(*)
    INTO avg_rating, total_reviews
    FROM reviews
    WHERE product_id = NEW.product_id AND status = 'visible';

    -- Update product
    UPDATE products
    SET rating_avg = COALESCE(avg_rating, 0),
        rating_count = total_reviews
    WHERE id = NEW.product_id;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger: Update product rating on review insert/update
CREATE TRIGGER update_product_rating_on_review
AFTER INSERT OR UPDATE ON reviews
FOR EACH ROW
EXECUTE FUNCTION update_product_rating();

-- Function: Update artisan rating when review is added
CREATE OR REPLACE FUNCTION update_artisan_rating()
RETURNS TRIGGER AS $$
DECLARE
    avg_rating NUMERIC;
    total_reviews INTEGER;
BEGIN
    -- Calculate average rating for artisan across all products
    SELECT AVG(rating), COUNT(*)
    INTO avg_rating, total_reviews
    FROM reviews
    WHERE artisan_id = NEW.artisan_id AND status = 'visible';

    -- Update artisan profile
    UPDATE artisan_profiles
    SET rating_avg = COALESCE(avg_rating, 0),
        rating_count = total_reviews
    WHERE id = NEW.artisan_id;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger: Update artisan rating on review
CREATE TRIGGER update_artisan_rating_on_review
AFTER INSERT OR UPDATE ON reviews
FOR EACH ROW
EXECUTE FUNCTION update_artisan_rating();

-- Function: Update conversation last_message
CREATE OR REPLACE FUNCTION update_conversation_last_message()
RETURNS TRIGGER AS $$
BEGIN
    UPDATE conversations
    SET last_message_at = NEW.created_at,
        last_message_preview = LEFT(NEW.content, 100)
    WHERE id = NEW.conversation_id;

    -- Update unread count for participants (except sender)
    UPDATE conversation_participants
    SET unread_count = unread_count + 1
    WHERE conversation_id = NEW.conversation_id
      AND user_id != NEW.sender_id;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger: Update conversation on new message
CREATE TRIGGER update_conversation_on_message
AFTER INSERT ON messages
FOR EACH ROW
EXECUTE FUNCTION update_conversation_last_message();

-- Function: Update product stock on order
CREATE OR REPLACE FUNCTION decrement_product_stock()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.status = 'paid' THEN
        -- Decrement stock for all items in this order
        UPDATE products p
        SET stock_qty = stock_qty - oi.quantity
        FROM order_items oi
        WHERE oi.order_id = NEW.id
          AND oi.product_id = p.id
          AND p.track_inventory = TRUE;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- Trigger: Decrement stock when order is paid
CREATE TRIGGER decrement_stock_on_order_paid
AFTER UPDATE ON orders
FOR EACH ROW
WHEN (NEW.status = 'paid' AND OLD.status != 'paid')
EXECUTE FUNCTION decrement_product_stock();

-- ============================================================================
-- ROW LEVEL SECURITY (RLS) POLICIES
-- ============================================================================

-- Enable RLS on all tables
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE artisan_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE artisan_verification_documents ENABLE ROW LEVEL SECURITY;
ALTER TABLE payment_methods_artisan ENABLE ROW LEVEL SECURITY;
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE products ENABLE ROW LEVEL SECURITY;
ALTER TABLE product_images ENABLE ROW LEVEL SECURITY;
ALTER TABLE product_videos ENABLE ROW LEVEL SECURITY;
ALTER TABLE product_variants ENABLE ROW LEVEL SECURITY;
ALTER TABLE addresses ENABLE ROW LEVEL SECURITY;
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE order_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE payouts ENABLE ROW LEVEL SECURITY;
ALTER TABLE reviews ENABLE ROW LEVEL SECURITY;
ALTER TABLE review_votes ENABLE ROW LEVEL SECURITY;
ALTER TABLE conversations ENABLE ROW LEVEL SECURITY;
ALTER TABLE conversation_participants ENABLE ROW LEVEL SECURITY;
ALTER TABLE messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE custom_order_requests ENABLE ROW LEVEL SECURITY;
ALTER TABLE artisan_stories ENABLE ROW LEVEL SECURITY;
ALTER TABLE craft_heritage_articles ENABLE ROW LEVEL SECURITY;
ALTER TABLE wishlists ENABLE ROW LEVEL SECURITY;
ALTER TABLE notifications ENABLE ROW LEVEL SECURITY;

-- ----------------------------------------------------------------------------
-- USERS POLICIES
-- ----------------------------------------------------------------------------

-- Users can view own record
CREATE POLICY users_select_own ON users
FOR SELECT USING (auth.uid() = auth_user_id);

-- Users can update own record
CREATE POLICY users_update_own ON users
FOR UPDATE USING (auth.uid() = auth_user_id);

-- Admins can view all users
CREATE POLICY users_select_admin ON users
FOR SELECT USING (
    EXISTS (
        SELECT 1 FROM users
        WHERE auth_user_id = auth.uid() AND role = 'admin'
    )
);

-- ----------------------------------------------------------------------------
-- ARTISAN PROFILES POLICIES
-- ----------------------------------------------------------------------------

-- Anyone can view approved artisan profiles (public)
CREATE POLICY artisan_profiles_select_public ON artisan_profiles
FOR SELECT USING (kyc_status = 'approved');

-- Artisan can view/update own profile
CREATE POLICY artisan_profiles_select_own ON artisan_profiles
FOR SELECT USING (
    user_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
);

CREATE POLICY artisan_profiles_update_own ON artisan_profiles
FOR UPDATE USING (
    user_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
);

-- Admins can view/update all
CREATE POLICY artisan_profiles_admin ON artisan_profiles
FOR ALL USING (
    EXISTS (
        SELECT 1 FROM users
        WHERE auth_user_id = auth.uid() AND role = 'admin'
    )
);

-- ----------------------------------------------------------------------------
-- PRODUCTS POLICIES
-- ----------------------------------------------------------------------------

-- Anyone can view active products (public catalog)
CREATE POLICY products_select_public ON products
FOR SELECT USING (status = 'active');

-- Artisan can view/manage own products
CREATE POLICY products_select_own ON products
FOR SELECT USING (
    artisan_id IN (
        SELECT id FROM artisan_profiles
        WHERE user_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
    )
);

CREATE POLICY products_insert_own ON products
FOR INSERT WITH CHECK (
    artisan_id IN (
        SELECT id FROM artisan_profiles
        WHERE user_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
        AND kyc_status = 'approved'
    )
);

CREATE POLICY products_update_own ON products
FOR UPDATE USING (
    artisan_id IN (
        SELECT id FROM artisan_profiles
        WHERE user_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
    )
);

-- Admins can do everything
CREATE POLICY products_admin ON products
FOR ALL USING (
    EXISTS (
        SELECT 1 FROM users
        WHERE auth_user_id = auth.uid() AND role = 'admin'
    )
);

-- ----------------------------------------------------------------------------
-- ORDERS POLICIES
-- ----------------------------------------------------------------------------

-- Buyers can view own orders
CREATE POLICY orders_select_buyer ON orders
FOR SELECT USING (
    buyer_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
);

-- Artisans can view orders containing their products
CREATE POLICY orders_select_artisan ON orders
FOR SELECT USING (
    EXISTS (
        SELECT 1 FROM order_items oi
        JOIN artisan_profiles ap ON oi.artisan_id = ap.id
        JOIN users u ON ap.user_id = u.id
        WHERE oi.order_id = orders.id
        AND u.auth_user_id = auth.uid()
    )
);

-- Admins can view all orders
CREATE POLICY orders_admin ON orders
FOR ALL USING (
    EXISTS (
        SELECT 1 FROM users
        WHERE auth_user_id = auth.uid() AND role = 'admin'
    )
);

-- ----------------------------------------------------------------------------
-- ORDER ITEMS POLICIES
-- ----------------------------------------------------------------------------

-- Similar to orders
CREATE POLICY order_items_select_buyer ON order_items
FOR SELECT USING (
    order_id IN (
        SELECT id FROM orders
        WHERE buyer_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
    )
);

CREATE POLICY order_items_select_artisan ON order_items
FOR SELECT USING (
    artisan_id IN (
        SELECT id FROM artisan_profiles
        WHERE user_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
    )
);

CREATE POLICY order_items_update_artisan ON order_items
FOR UPDATE USING (
    artisan_id IN (
        SELECT id FROM artisan_profiles
        WHERE user_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
    )
);

CREATE POLICY order_items_admin ON order_items
FOR ALL USING (
    EXISTS (
        SELECT 1 FROM users
        WHERE auth_user_id = auth.uid() AND role = 'admin'
    )
);

-- ----------------------------------------------------------------------------
-- REVIEWS POLICIES
-- ----------------------------------------------------------------------------

-- Anyone can view visible reviews (public)
CREATE POLICY reviews_select_public ON reviews
FOR SELECT USING (status = 'visible');

-- Buyer can insert review for own purchases
CREATE POLICY reviews_insert_buyer ON reviews
FOR INSERT WITH CHECK (
    buyer_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
    AND order_item_id IN (
        SELECT oi.id FROM order_items oi
        JOIN orders o ON oi.order_id = o.id
        WHERE o.buyer_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
        AND oi.status = 'delivered'
    )
);

-- Buyer can update own reviews
CREATE POLICY reviews_update_buyer ON reviews
FOR UPDATE USING (
    buyer_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
);

-- Artisan can respond to reviews for their products
CREATE POLICY reviews_respond_artisan ON reviews
FOR UPDATE USING (
    artisan_id IN (
        SELECT id FROM artisan_profiles
        WHERE user_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
    )
)
WITH CHECK (
    -- Only allow updating artisan_response field
    artisan_id IN (
        SELECT id FROM artisan_profiles
        WHERE user_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
    )
);

-- Admins can moderate all reviews
CREATE POLICY reviews_admin ON reviews
FOR ALL USING (
    EXISTS (
        SELECT 1 FROM users
        WHERE auth_user_id = auth.uid() AND role = 'admin'
    )
);

-- ----------------------------------------------------------------------------
-- MESSAGING POLICIES
-- ----------------------------------------------------------------------------

-- Users can view conversations they're part of
CREATE POLICY conversations_select_participant ON conversations
FOR SELECT USING (
    id IN (
        SELECT conversation_id FROM conversation_participants
        WHERE user_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
    )
);

-- Participants can view messages in their conversations
CREATE POLICY messages_select_participant ON messages
FOR SELECT USING (
    conversation_id IN (
        SELECT conversation_id FROM conversation_participants
        WHERE user_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
    )
);

-- Participants can insert messages in their conversations
CREATE POLICY messages_insert_participant ON messages
FOR INSERT WITH CHECK (
    sender_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
    AND conversation_id IN (
        SELECT conversation_id FROM conversation_participants
        WHERE user_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
    )
);

-- Admins can view all conversations and messages (moderation)
CREATE POLICY conversations_admin ON conversations
FOR ALL USING (
    EXISTS (
        SELECT 1 FROM users
        WHERE auth_user_id = auth.uid() AND role = 'admin'
    )
);

CREATE POLICY messages_admin ON messages
FOR ALL USING (
    EXISTS (
        SELECT 1 FROM users
        WHERE auth_user_id = auth.uid() AND role = 'admin'
    )
);

-- ----------------------------------------------------------------------------
-- PAYOUTS POLICIES
-- ----------------------------------------------------------------------------

-- Artisan can view own payouts
CREATE POLICY payouts_select_artisan ON payouts
FOR SELECT USING (
    artisan_id IN (
        SELECT id FROM artisan_profiles
        WHERE user_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
    )
);

-- Admins can manage all payouts
CREATE POLICY payouts_admin ON payouts
FOR ALL USING (
    EXISTS (
        SELECT 1 FROM users
        WHERE auth_user_id = auth.uid() AND role = 'admin'
    )
);

-- ----------------------------------------------------------------------------
-- NOTIFICATIONS POLICIES
-- ----------------------------------------------------------------------------

-- Users can view own notifications
CREATE POLICY notifications_select_own ON notifications
FOR SELECT USING (
    user_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
);

-- Users can update own notifications (mark as read)
CREATE POLICY notifications_update_own ON notifications
FOR UPDATE USING (
    user_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
);

-- ----------------------------------------------------------------------------
-- WISHLISTS POLICIES
-- ----------------------------------------------------------------------------

-- Users can manage own wishlist
CREATE POLICY wishlists_own ON wishlists
FOR ALL USING (
    user_id IN (SELECT id FROM users WHERE auth_user_id = auth.uid())
);

-- ============================================================================
-- SEED DATA
-- ============================================================================

-- Insert categories
INSERT INTO categories (slug, name_en, name_bn, description_en, sort_order) VALUES
('nokshi-katha', 'Nokshi Katha', 'নকশি কাঁথা', 'Traditional Bengali embroidered quilts with intricate designs', 1),
('jute-products', 'Jute Products', 'পাট পণ্য', 'Eco-friendly products made from golden fiber of Bangladesh', 2),
('leather-goods', 'Leather Goods', 'চামড়া পণ্য', 'Handcrafted leather bags, wallets, and accessories', 3),
('pottery-ceramics', 'Pottery & Ceramics', 'মৃৎশিল্প', 'Traditional clay pottery and modern ceramics', 4),
('bamboo-crafts', 'Bamboo Crafts', 'বাঁশের কারুশিল্প', 'Sustainable bamboo furniture and decorative items', 5),
('textiles', 'Textiles & Fabrics', 'বস্ত্র', 'Handwoven fabrics, jamdani, and traditional textiles', 6),
('jewelry', 'Jewelry & Accessories', 'গহনা', 'Traditional and contemporary handmade jewelry', 7),
('home-decor', 'Home Décor', 'গৃহসজ্জা', 'Decorative items for home beautification', 8);

-- Insert platform settings
INSERT INTO platform_settings (key, value, description) VALUES
('commission_rate', '{"local": 0.15, "international": 0.15}'::jsonb, 'Platform commission rates'),
('min_payout_threshold_bdt', '500'::jsonb, 'Minimum earnings required for payout'),
('payout_schedule', '{"frequency": "weekly", "day": "monday"}'::jsonb, 'Payout schedule configuration'),
('currency_exchange_markup', '0.05'::jsonb, 'Markup on currency conversion (5%)'),
('free_shipping_threshold_bdt', '2000'::jsonb, 'Free shipping for local orders above this amount'),
('max_product_images', '8'::jsonb, 'Maximum images per product'),
('review_enabled_after_days', '1'::jsonb, 'Days after delivery before review is enabled');

-- ============================================================================
-- VIEWS (for convenience)
-- ============================================================================

-- View: Active products with artisan info (for catalog)
CREATE OR REPLACE VIEW active_products_with_artisan AS
SELECT
    p.*,
    ap.studio_name,
    ap.district,
    ap.profile_image_url AS artisan_image,
    ap.rating_avg AS artisan_rating,
    u.full_name AS artisan_name
FROM products p
JOIN artisan_profiles ap ON p.artisan_id = ap.id
JOIN users u ON ap.user_id = u.id
WHERE p.status = 'active' AND ap.kyc_status = 'approved';

-- View: Order summary for artisans
CREATE OR REPLACE VIEW artisan_order_summary AS
SELECT
    ap.id AS artisan_id,
    ap.studio_name,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    SUM(oi.artisan_earnings) FILTER (WHERE oi.status = 'delivered' AND oi.payout_id IS NULL) AS pending_earnings,
    SUM(oi.artisan_earnings) FILTER (WHERE oi.payout_id IS NOT NULL) AS paid_earnings,
    SUM(oi.artisan_earnings) AS lifetime_earnings
FROM artisan_profiles ap
LEFT JOIN order_items oi ON ap.id = oi.artisan_id
GROUP BY ap.id, ap.studio_name;

-- View: Buyer order history with items
CREATE OR REPLACE VIEW buyer_order_history AS
SELECT
    o.id AS order_id,
    o.order_number,
    o.buyer_id,
    o.status,
    o.total_amount,
    o.currency,
    o.created_at,
    o.delivered_at,
    jsonb_agg(
        jsonb_build_object(
            'product_title', oi.product_title,
            'quantity', oi.quantity,
            'unit_price', oi.unit_price,
            'artisan_id', oi.artisan_id,
            'status', oi.status
        )
    ) AS items
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
GROUP BY o.id;

-- ============================================================================
-- FUNCTIONS FOR COMPLEX QUERIES
-- ============================================================================

-- Function: Search products (full-text + filters)
CREATE OR REPLACE FUNCTION search_products(
    search_query TEXT DEFAULT NULL,
    category_filter UUID DEFAULT NULL,
    min_price NUMERIC DEFAULT NULL,
    max_price NUMERIC DEFAULT NULL,
    sustainability_filter TEXT[] DEFAULT NULL,
    sort_by TEXT DEFAULT 'relevance', -- 'relevance', 'price_asc', 'price_desc', 'rating', 'newest'
    limit_count INTEGER DEFAULT 20,
    offset_count INTEGER DEFAULT 0
)
RETURNS TABLE (
    product_id UUID,
    title TEXT,
    slug TEXT,
    price NUMERIC,
    rating_avg NUMERIC,
    artisan_name TEXT,
    primary_image TEXT
) AS $$
BEGIN
    RETURN QUERY
    SELECT
        p.id,
        p.title_en,
        p.slug,
        p.base_price_bdt,
        p.rating_avg,
        ap.studio_name,
        (SELECT image_url FROM product_images WHERE product_id = p.id AND is_primary = TRUE LIMIT 1)
    FROM products p
    JOIN artisan_profiles ap ON p.artisan_id = ap.id
    WHERE p.status = 'active'
        AND (search_query IS NULL OR p.title_en ILIKE '%' || search_query || '%' OR p.description_en ILIKE '%' || search_query || '%')
        AND (category_filter IS NULL OR p.category_id = category_filter)
        AND (min_price IS NULL OR p.base_price_bdt >= min_price)
        AND (max_price IS NULL OR p.base_price_bdt <= max_price)
        AND (sustainability_filter IS NULL OR p.sustainability_tags && sustainability_filter)
    ORDER BY
        CASE WHEN sort_by = 'price_asc' THEN p.base_price_bdt END ASC,
        CASE WHEN sort_by = 'price_desc' THEN p.base_price_bdt END DESC,
        CASE WHEN sort_by = 'rating' THEN p.rating_avg END DESC,
        CASE WHEN sort_by = 'newest' THEN p.created_at END DESC,
        CASE WHEN sort_by = 'relevance' THEN ts_rank(to_tsvector('english', p.title_en || ' ' || p.description_en), plainto_tsquery(search_query)) END DESC
    LIMIT limit_count
    OFFSET offset_count;
END;
$$ LANGUAGE plpgsql;

-- ============================================================================
-- COMPLETE
-- ============================================================================
