# Supabase Setup Guide for CraftBangla

## Overview

This guide will help you set up Supabase for the CraftBangla platform. Supabase provides the backend infrastructure including PostgreSQL database, authentication, storage, and real-time functionality.

---

## Step 1: Create Supabase Account

1. Go to [https://supabase.com](https://supabase.com)
2. Click "Start your project"
3. Sign up with GitHub, Google, or email
4. Verify your email if required

---

## Step 2: Create New Project

1. Click "New Project"
2. Fill in project details:
   - **Name:** `craftbangla` (or your preferred name)
   - **Database Password:** Generate a strong password (save this securely!)
   - **Region:** Choose closest to Bangladesh (Singapore or Mumbai recommended)
   - **Pricing Plan:** Free tier is sufficient for development

3. Click "Create new project"
4. Wait 2-3 minutes for project provisioning

---

## Step 3: Get API Credentials

1. Once project is ready, go to **Project Settings** (gear icon in sidebar)
2. Navigate to **API** section
3. Copy the following values:

   - **Project URL:** `https://xxxxxxxxxxx.supabase.co`
   - **anon public key:** `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...`
   - **service_role key:** `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...` (keep this SECRET!)

4. Update `.env.local` in your project:

```env
NEXT_PUBLIC_SUPABASE_URL=https://your-project-id.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-anon-key-here
SUPABASE_SERVICE_ROLE_KEY=your-service-role-key-here
```

---

## Step 4: Run Database Migrations

### Option A: Using SQL Editor (Recommended for First Time)

1. In Supabase Dashboard, go to **SQL Editor** (left sidebar)
2. Click **New Query**
3. Open `DATABASE_SCHEMA.sql` from the project root
4. Copy the ENTIRE contents
5. Paste into the SQL Editor
6. Click **Run** (bottom right)
7. Wait for execution (may take 30-60 seconds)
8. Check for errors in the **Results** panel
9. If successful, you'll see "Success. No rows returned"

### Option B: Using Supabase CLI (Advanced)

```bash
# Install Supabase CLI
npm install -g supabase

# Login to Supabase
supabase login

# Link to your project
supabase link --project-ref your-project-id

# Push schema
supabase db push
```

---

## Step 5: Verify Database Setup

1. Go to **Table Editor** in Supabase Dashboard
2. You should see the following tables:
   - `users`
   - `artisan_profiles`
   - `categories`
   - `products`
   - `product_images`
   - `orders`
   - `order_items`
   - `reviews`
   - `conversations`
   - `messages`
   - `payouts`
   - And 20+ more tables

3. Click on `categories` table
4. You should see 8 seeded categories:
   - Nokshi Katha
   - Jute Products
   - Leather Goods
   - Pottery & Ceramics
   - Bamboo Crafts
   - Textiles & Fabrics
   - Jewelry & Accessories
   - Home Décor

---

## Step 6: Configure Authentication

1. Go to **Authentication** → **Providers**
2. Enable the following providers:
   - **Email** (already enabled by default)
   - **Phone** (optional, for Bangladesh OTP)

3. Go to **Authentication** → **URL Configuration**
4. Set **Site URL:** `http://localhost:3000` (for development)
5. Add **Redirect URLs:**
   - `http://localhost:3000/auth/callback`
   - `https://your-production-domain.com/auth/callback` (when deploying)

6. Go to **Authentication** → **Email Templates**
7. Customize email templates (optional):
   - Confirm signup
   - Reset password
   - Magic link

---

## Step 7: Configure Storage

1. Go to **Storage** (left sidebar)
2. Create the following buckets:

   **a. product-images** (Public)
   - Click "New bucket"
   - Name: `product-images`
   - Public: ✅ (checked)
   - Click "Create bucket"

   **b. artisan-documents** (Private)
   - Name: `artisan-documents`
   - Public: ❌ (unchecked)
   - Click "Create bucket"

   **c. review-images** (Public)
   - Name: `review-images`
   - Public: ✅ (checked)
   - Click "Create bucket"

   **d. message-attachments** (Private)
   - Name: `message-attachments`
   - Public: ❌ (unchecked)
   - Click "Create bucket"

3. Set up Storage Policies (RLS):
   - Go to **Policies** tab for each bucket
   - For `product-images`:
     - Allow: Authenticated users can upload
     - Allow: Anyone can read
   - For `artisan-documents`:
     - Allow: Artisans can upload own documents
     - Allow: Admins can read all
   - (Detailed policies are in DATABASE_SCHEMA.sql)

---

## Step 8: Enable Row Level Security (RLS)

This was done automatically when you ran `DATABASE_SCHEMA.sql`, but to verify:

1. Go to **Table Editor**
2. Click on `users` table
3. Click **RLS** tab
4. You should see policies like:
   - "Users can view own record"
   - "Users can update own record"
   - "Admins can view all users"

5. Repeat for other tables (`products`, `orders`, etc.)

---

## Step 9: Test Connection

1. In your project, start the dev server:
   ```bash
   npm run dev
   ```

2. Visit `http://localhost:3000`

3. Click "Get Started" → "Sign up"

4. Fill in the form:
   - Full Name: Test User
   - Email: test@example.com
   - Password: testpassword123
   - Confirm Password: testpassword123
   - Role: Buyer

5. Click "Create Account"

6. Check for success toast: "Account created successfully!"

7. Go to Supabase Dashboard → **Authentication** → **Users**

8. You should see your test user listed

9. Go to **Table Editor** → `users` table

10. You should see a new row with your user data

11. **Success!** ✅ Supabase is connected and working

---

## Step 10: Set Up Realtime (for Messaging)

1. Go to **Database** → **Replication**
2. Enable replication for these tables:
   - `messages`
   - `conversations`
   - `order_items` (for real-time order updates)
   - `notifications`

3. Click "Enable" for each table

---

## Common Issues & Troubleshooting

### Issue: "Failed to create account" error

**Solution:**
- Check browser console for errors
- Verify `.env.local` has correct Supabase URL and keys
- Ensure `users` table exists in database
- Check Supabase logs: Dashboard → **Logs** → **Postgres Logs**

### Issue: "Row Level Security policy violation"

**Solution:**
- Policies might not be set correctly
- Re-run `DATABASE_SCHEMA.sql` to ensure RLS policies are created
- Check table policies in Table Editor → **RLS** tab

### Issue: Image upload fails

**Solution:**
- Verify storage bucket exists and is public (for product-images)
- Check storage policies allow authenticated users to upload
- Ensure file size < 5MB

### Issue: Email confirmation not received

**Solution:**
- Check spam folder
- Go to Supabase Dashboard → **Authentication** → **Users**
- Manually confirm user email by clicking "..." → "Send confirmation email"
- Or disable email confirmation (not recommended for production):
  - **Authentication** → **Settings** → **Email Auth** → Disable "Enable email confirmations"

---

## Production Checklist

Before deploying to production:

- [ ] Change database password to a strong, unique password
- [ ] Update Site URL to production domain
- [ ] Set up custom SMTP (SendGrid, Postmark) for emails
- [ ] Enable database backups (Settings → Database → Point-in-Time Recovery)
- [ ] Set up database connection pooling (for high traffic)
- [ ] Review and tighten RLS policies
- [ ] Enable database extensions if needed (pg_trgm for fuzzy search)
- [ ] Set up monitoring (Settings → Integrations)
- [ ] Configure rate limiting for auth endpoints
- [ ] Review storage bucket policies

---

## Useful Supabase Commands

### Generate TypeScript Types

```bash
npx supabase gen types typescript --project-id your-project-id > src/types/database.ts
```

### Run Migrations (when updating schema)

```bash
# Create new migration
npx supabase migration new add_feature_name

# Edit the generated SQL file in supabase/migrations/

# Apply migration
npx supabase db push
```

### Reset Database (⚠️ Deletes all data)

```bash
npx supabase db reset
```

---

## Next Steps

After Supabase is set up:

1. **Test Phase 1:**
   - Sign up as artisan
   - Sign up as buyer
   - Test authentication
   - Verify dashboards load

2. **Proceed to Phase 2:**
   - Build product catalog
   - Implement image upload to Supabase Storage
   - Create search and filters

3. **Continue development** following `DEVELOPMENT_PHASES.md`

---

## Resources

- **Supabase Docs:** https://supabase.com/docs
- **Supabase Auth Guide:** https://supabase.com/docs/guides/auth
- **Supabase Storage Guide:** https://supabase.com/docs/guides/storage
- **RLS Policies Guide:** https://supabase.com/docs/guides/auth/row-level-security
- **Supabase Community:** https://github.com/supabase/supabase/discussions

---

**Setup Complete!** ✅

You now have a fully configured Supabase backend for CraftBangla. Proceed with development and testing.
