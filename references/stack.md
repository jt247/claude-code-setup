# Production Stack Reference

Full stack for a solo builder shipping web apps and mobile products to real users.

Every tool here was chosen to be best-in-class for someone working alone — minimal DevOps overhead, generous free tiers, great developer experience, and MCPs that let Claude work with them directly.

---

## Design

### Stitch by Google
- **URL:** https://stitch.withgoogle.com
- **What it does:** Describe a screen in plain English, it generates a visual design you can export and hand to Claude
- **Cost:** Free
- **Start here** before writing any code. Design → export → `design-to-code` skill → working UI.

### Figma
- **URL:** https://figma.com
- **What it does:** Industry-standard design tool for design systems, component libraries, and team handoff
- **Cost:** Free tier (3 projects), $15/month for unlimited
- **Use when:** You need a design system or are working with a designer

---

## Web Frontend

### Next.js
- **URL:** https://nextjs.org
- **What it does:** React framework for production web apps. Handles routing, server-side rendering, API routes, image optimisation, and Vercel deployment
- **Cost:** Free (open source)
- **Why:** The most production-ready React framework. Zero config deploys to Vercel. App Router is the modern standard.

### Tailwind CSS
- **URL:** https://tailwindcss.com
- **What it does:** CSS framework using utility classes. No writing custom CSS — compose styles in your HTML
- **Cost:** Free (open source)
- **Why:** Pairs perfectly with Next.js. Claude is extremely good at Tailwind.

### TypeScript
- **URL:** https://typescriptlang.org
- **What it does:** JavaScript with types. Catches bugs before they reach users
- **Cost:** Free (open source)
- **Why:** Required for every project. The type system is Claude's map — it makes the AI significantly more accurate.

---

## Mobile

### Flutter
- **URL:** https://flutter.dev
- **What it does:** Build one app that runs natively on iOS and Android (and web and desktop)
- **Cost:** Free (open source)
- **Why:** The best cross-platform mobile framework for solo builders. One codebase = two app store submissions. Used by Google, BMW, eBay.

### Dart
- **URL:** https://dart.dev
- **What it does:** The language Flutter is written in. Fast, type-safe, easy to learn
- **Cost:** Free (open source)
- **Note:** You don't need to learn Dart separately — the `flutter-expert` agent handles it

---

## Backend

### NestJS
- **URL:** https://nestjs.com
- **What it does:** Structured Node.js backend framework. Handles routing, auth, validation, queues, and dependency injection with a clear, opinionated pattern
- **Cost:** Free (open source)
- **Why:** Think of it as "Next.js for APIs". Scales from prototype to production without rewriting everything.

### Railway
- **URL:** https://railway.app
- **What it does:** Deploy your NestJS backend. Connect GitHub, add env vars, click deploy. Managed databases available too.
- **Cost:** $5/month Hobby plan, usage-based pricing
- **Why:** Zero DevOps experience needed. Far simpler than AWS or GCP for a solo builder.

---

## Database & Storage

### Supabase
- **URL:** https://supabase.com
- **What it does:** PostgreSQL database + authentication + file storage + real-time subscriptions + edge functions, all in one dashboard
- **Cost:** Free tier (500MB database, 1GB storage), $25/month Pro
- **Why:** The best starting point for most products. One account replaces a database server, an auth provider, and a storage bucket.

### PostgreSQL
- **URL:** https://postgresql.org
- **What it does:** The database that powers Supabase (and most of the world's web applications)
- **Cost:** Free (open source)
- **Note:** Supabase manages it in production. Run it locally with Homebrew for development.

### DigitalOcean Spaces
- **URL:** https://digitalocean.com/products/spaces
- **What it does:** Object storage (like AWS S3) for user uploads, images, videos, documents. S3-compatible API.
- **Cost:** $5/month for 250GB + outbound transfer
- **Use when:** You need more control over storage pricing or already use DigitalOcean

---

## Authentication

### Auth0
- **URL:** https://auth0.com
- **What it does:** Authentication as a service. Login, signup, social logins (Google, Apple, etc.), MFA, enterprise SSO
- **Cost:** Free up to 7,500 monthly active users, then $23+/month
- **Use when:** You need enterprise SSO, or you're authenticating users across multiple apps

### Supabase Auth
- **URL:** https://supabase.com/auth
- **What it does:** Auth built into Supabase. Email/password, magic links, social logins (Google, GitHub, etc.)
- **Cost:** Included with Supabase
- **Use when:** Starting out, or when your app lives entirely within one Supabase project

**Recommendation:** Start with Supabase Auth. Move to Auth0 if you need enterprise SSO or multi-app identity.

---

## Payments

### Paystack
- **URL:** https://paystack.com
- **What it does:** Payment gateway for Africa. Cards, bank transfers, USSD, mobile money. Available in Nigeria, Ghana, Kenya, South Africa, and expanding.
- **Cost:** 1.5% per transaction + ₦100 cap (Nigeria)
- **Use for:** Any product with African users

### Paddle
- **URL:** https://paddle.com
- **What it does:** Global payments + subscription management + tax compliance. Handles VAT, GST, and sales tax automatically across 200+ countries.
- **Cost:** 5% + $0.50 per transaction
- **Use for:** Global SaaS with recurring subscriptions, especially when you don't want to deal with international tax

---

## Email & SMS

### Resend
- **URL:** https://resend.com
- **What it does:** Transactional email API. Send receipts, password resets, notifications. React email templates. Excellent deliverability.
- **Cost:** Free up to 3,000 emails/month, $20/month for 50,000
- **Why:** The best developer experience in email. Claude can write React email components directly.

### Twilio
- **URL:** https://twilio.com
- **What it does:** SMS, WhatsApp, and voice. OTPs, alerts, transactional messages.
- **Cost:** ~$0.0079/SMS (US), varies by country. No monthly fee.
- **Why:** The industry standard. Available in every country.

---

## Analytics & Feature Flags

### PostHog
- **URL:** https://posthog.com
- **What it does:** Product analytics — track events, build funnels, watch session recordings, run A/B tests. Open source and self-hostable.
- **Cost:** Free up to 1 million events/month (very generous), then usage-based
- **Why:** Replaces Mixpanel, Hotjar, and LaunchDarkly in one tool. The MCP lets Claude read your analytics directly.

### GrowthBook
- **URL:** https://growthbook.io
- **What it does:** Feature flags and A/B testing. Roll a feature to 10% of users, run a statistical test, then decide to ship or kill.
- **Cost:** Free open source, $19+/month cloud
- **Why:** Never ship to 100% of users on day one. GrowthBook gates every new feature.

---

## Performance Infrastructure

### Upstash Redis
- **URL:** https://upstash.com
- **What it does:** Serverless Redis. Caching, rate limiting, queues. Pay per request — zero idle cost.
- **Cost:** Free tier (10,000 requests/day), then $0.20 per 100K requests
- **Why:** Redis without managing a server. Perfect for serverless/edge architectures.

### Meilisearch
- **URL:** https://meilisearch.com
- **What it does:** Fast, typo-tolerant search. Add a real search bar to your app in hours. Open source.
- **Cost:** Free open source (self-host), $30+/month cloud
- **When to use:** When users need to search through your content — products, articles, users, anything.
- **Start with:** PostgreSQL full-text search. Migrate to Meilisearch when you need more.

---

## Infrastructure & DevOps

### Vercel
- **URL:** https://vercel.com
- **What it does:** Deploy Next.js frontends. Push to GitHub → automatic deploy. Preview URLs for every PR.
- **Cost:** Free tier (hobby), $20/month Pro (custom domains + more)
- **Why:** Made by the Next.js team. Zero-config deployment. The easiest way to ship a web app.

### Cloudflare
- **URL:** https://cloudflare.com
- **What it does:** CDN, DDoS protection, DNS management, edge computing, Web Application Firewall
- **Cost:** Free tier covers most needs. $20/month Pro for advanced WAF.
- **Rule:** Put Cloudflare in front of everything you ship.

### DigitalOcean
- **URL:** https://digitalocean.com
- **What it does:** Cloud VMs (Droplets), managed databases, Kubernetes, container registry
- **Cost:** $6/month smallest Droplet, $15/month managed PostgreSQL starter
- **Use when:** You've outgrown Railway, need a dedicated server, or want managed infrastructure

---

## Secrets & Observability

### Doppler
- **URL:** https://doppler.com
- **What it does:** Secrets manager. One place for all API keys. Syncs to every environment automatically. Never copy-paste API keys into Slack.
- **Cost:** Free up to 5 projects, $10/month for teams
- **Why:** The alternative (`.env` files in Slack) gets someone fired eventually.

### Sentry
- **URL:** https://sentry.io
- **What it does:** Error tracking. When your app breaks in production, Sentry captures the exact error, stack trace, user session, and breadcrumbs.
- **Cost:** Free up to 5,000 errors/month
- **Why:** You will never know your app is broken without this. Required for production.

### UptimeRobot
- **URL:** https://uptimerobot.com
- **What it does:** Pings your URLs every 5 minutes. Sends you an alert the moment your site goes down.
- **Cost:** Free up to 50 monitors
- **Set up:** Day one. Before any users.

### BetterStack / Logtail
- **URL:** https://betterstack.com
- **What it does:** Log aggregation + uptime monitoring. Search logs, set alert conditions, on-call schedules.
- **Cost:** Free tier available, $29+/month for production use
- **Use when:** You need to search logs or set up on-call alerting

---

## AI in Your Products

### Google Gemini API
- **URL:** https://aistudio.google.com
- **What it does:** Access Gemini models via API. Summarisation, classification, generation, multimodal (text + images + audio)
- **Cost:** Free tier (15 requests/min, 1M tokens/day for Gemini 1.5 Flash), then very cheap
- **Why:** Cheapest capable LLM to integrate into your products. Great for features that don't need Claude's reasoning depth.
- **Setup:** Get an API key at aistudio.google.com, add to `.env` as `GEMINI_API_KEY`

### Anthropic API
- **URL:** https://console.anthropic.com
- **What it does:** Claude models via API (Haiku, Sonnet, Opus). Use when your product needs deep reasoning.
- **Cost:** Pay-per-token. Haiku is cheapest, Opus is most capable.
- **Use when:** Your product feature genuinely needs Claude's quality — complex analysis, multi-step reasoning, nuanced writing.

---

## Stack Decision Guide

| Situation | Recommendation |
|-----------|---------------|
| First product, any market | Next.js + Supabase + Vercel + Railway |
| Mobile app | Flutter + same backend |
| African users paying | Add Paystack |
| Global SaaS subscription | Add Paddle |
| Need enterprise auth (SSO) | Replace Supabase Auth with Auth0 |
| Need search | Start with PostgreSQL FTS, then Meilisearch |
| Need AI in product | Start with Gemini Flash (cheapest), upgrade as needed |
| Outgrowing Vercel free tier | Upgrade to Pro ($20/month) — worth it |
| Outgrowing Railway | Move to DigitalOcean App Platform or managed k8s |
