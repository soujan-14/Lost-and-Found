# Foundly — Lost & Found

A responsive campus lost-and-found application built with Next.js, TypeScript, Tailwind CSS and Supabase.

## Included in this first version

- Responsive landing page and navigation
- Browse page with keyword, category and Lost/Found filters (sample records for preview)
- Supabase email/password sign up and login
- Lost/found report form with optional image upload
- PostgreSQL schema for items and claims
- Row Level Security policies and item photo storage policies

## Run locally

1. Install Node.js 20.9 or newer.
2. Run `npm install`.
3. Copy `.env.example` to `.env.local` and add your Supabase Project URL and anon/publishable key.
4. Run `supabase/schema.sql` in the Supabase SQL Editor.
5. Run `npm run dev` and open http://localhost:3000.

## Supabase configuration

Create a project at https://supabase.com. Copy the Project URL and anon/publishable key into `.env.local`. Run the SQL schema in the Supabase SQL Editor. Configure Auth email confirmation and redirect URLs for local and production app domains.

Never expose or commit the Supabase service-role key.

## Deploy to Vercel

Import this repository at https://vercel.com/new. Configure `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY` in Project Settings → Environment Variables, then deploy. Add your Vercel domain to Supabase Auth's Site URL and redirect URL allow-list.

## Known next steps

- Replace the browse page's preview records with a live Supabase query.
- Add item detail pages and claim-request UI.
- Add a user dashboard and admin moderation workflow.
- Add auth middleware/session refresh and production smoke tests.
