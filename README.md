# Foundly — Lost & Found

A responsive campus lost-and-found application built with Next.js, TypeScript, Tailwind CSS and Supabase.

## Setup

1. Install Node.js 20.9+.
2. Run `npm install`.
3. Copy `.env.example` to `.env.local` and add your Supabase URL and anon/publishable key.
4. Run `supabase/schema.sql` in Supabase SQL Editor.
5. Run `npm run dev` and open http://localhost:3000.

## Deploy

Import this repository into Vercel. Add `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY` as environment variables. Set Supabase Auth Site URL and redirect URLs to your deployed domain.

Never commit `.env.local` or service-role keys.
