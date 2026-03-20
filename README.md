# Practical Travel

Fast, unbiased city facts for travelers. No ads, no fluff.

## Stack
- Next.js 14 (App Router)
- TypeScript + Tailwind CSS
- Supabase (Postgres)
- Anthropic Claude (AI content generation)
- Vercel (hosting)

## Setup

1. Copy `.env.local.example` to `.env.local` and fill in your keys
2. In Supabase SQL editor, run: `supabase/migrations/001_initial_schema.sql`
3. In Supabase SQL editor, run: `supabase/seed/001_topics.sql`
4. `npm run dev`

## Adding a City

Add rows to the `locations` table following the hierarchy: continent → country → state/region → city

Content is generated on-demand when a user clicks "Generate with AI" on any topic.
