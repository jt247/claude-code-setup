# MCP Reference

All 24 MCPs installed by this setup. MCPs marked **Ready** work immediately after install. MCPs marked **Needs key** require a real API key added per project.

## Ready After Install

| MCP | What it connects | How Claude uses it |
|-----|-----------------|-------------------|
| `memory` | Claude's persistent knowledge graph | Remembers facts, relationships, and context across sessions |
| `sequential-thinking` | Multi-step reasoning engine | Breaks complex problems into structured chains of thought |
| `fetch` | Any URL on the internet | Fetches pages, APIs, and documentation in real time |
| `playwright` | A real browser (Chromium) | Clicks, fills forms, takes screenshots, runs E2E tests |
| `sqlite` | A local SQLite database file | Reads and writes a lightweight local database |
| `postgres` | Your local PostgreSQL | Queries your local dev database, explains queries, writes migrations |
| `context7` | Library documentation (via Upstash) | Fetches up-to-date docs for any framework or library |
| `stitch` | Google Stitch design tool | Generates UI designs, reads components, feeds directly into design-to-code workflow |

## Needs API Key (add per project)

| MCP | What it connects | Where to get key | Command |
|-----|-----------------|-----------------|---------|
| `stitch` | Google Stitch design tool | [aistudio.google.com/stitch](https://aistudio.google.com/stitch) → Get API Key | `claude mcp add stitch https://stitch.googleapis.com/mcp --scope user --transport http -H "X-Goog-Api-Key: YOUR_KEY"` |
| `github` | Your GitHub repos | github.com/settings/tokens | `claude mcp add github --scope project --env GITHUB_PERSONAL_ACCESS_TOKEN="ghp_..."` |
| `supabase` | Your Supabase project | supabase.com → Settings → API | `claude mcp add supabase --scope project --env SUPABASE_URL="..." --env SUPABASE_SERVICE_ROLE_KEY="..."` |
| `auth0` | Your Auth0 tenant | manage.auth0.com → Applications | `claude mcp add auth0 --scope project --env AUTH0_DOMAIN="..." --env AUTH0_CLIENT_ID="..." --env AUTH0_CLIENT_SECRET="..."` |
| `resend` | Your Resend account | resend.com → API Keys | `claude mcp add resend --scope project --env RESEND_API_KEY="re_..."` |
| `paystack` | Your Paystack account | dashboard.paystack.com → Settings → API | `claude mcp add paystack --scope project --env PAYSTACK_SECRET_KEY="sk_live_..."` |
| `paddle` | Your Paddle account | vendors.paddle.com → Developer Tools | `claude mcp add paddle --scope project --env PADDLE_API_KEY="..." --env PADDLE_ENVIRONMENT="production"` |
| `posthog` | Your PostHog project | app.posthog.com → Project Settings → API Keys | `claude mcp add posthog --scope project --env POSTHOG_API_KEY="phc_..."` |
| `twilio` | Your Twilio account | console.twilio.com → Account Info | `claude mcp add twilio --scope project --env TWILIO_ACCOUNT_SID="AC..." --env TWILIO_AUTH_TOKEN="..." --env TWILIO_PHONE_NUMBER="+1..."` |
| `upstash` | Your Upstash Redis | console.upstash.com → your database → REST API | `claude mcp add upstash --scope project --env UPSTASH_REDIS_REST_URL="..." --env UPSTASH_REDIS_REST_TOKEN="..."` |
| `cloudflare` | Your Cloudflare account | dash.cloudflare.com → My Profile → API Tokens | `claude mcp add cloudflare --scope project --env CLOUDFLARE_API_TOKEN="..." --env CLOUDFLARE_ACCOUNT_ID="..."` |
| `digitalocean` | Your DigitalOcean account | cloud.digitalocean.com → API → Tokens | `claude mcp add digitalocean --scope project --env DIGITALOCEAN_API_TOKEN="..."` |
| `growthbook` | Your GrowthBook account | app.growthbook.io → Settings → API Keys | `claude mcp add growthbook --scope project --env GROWTHBOOK_API_KEY="..."` |
| `meilisearch` | Your Meilisearch instance | Your Meilisearch dashboard | `claude mcp add meilisearch --scope project --env MEILISEARCH_HOST="https://..." --env MEILISEARCH_API_KEY="..."` |
| `doppler` | Your Doppler project | dashboard.doppler.com → your project → Access → Service Tokens | `claude mcp add doppler --scope project --env DOPPLER_TOKEN="dp.st..."` |
| `brave-search` | Brave Search index | api.search.brave.com → API Keys | `claude mcp add brave-search --scope project --env BRAVE_API_KEY="..."` |

## What Each MCP Unlocks for You

### supabase
Claude can: create tables, write RLS policies, check edge functions, manage storage buckets, query your data, debug auth issues — all against your real project.

### paystack
Claude can: list transactions, verify payments, manage customers, check webhook logs, write integration code that matches your actual Paystack setup.

### resend
Claude can: build email templates, create automations, check delivery status, manage contacts and audiences, test email flows end-to-end.

### github
Claude can: create branches, open pull requests, review diffs, search your code, create issues — all without you leaving the terminal.

### postgres
Claude can: run `EXPLAIN ANALYZE` on real queries, spot slow indexes, write and test migrations, check table sizes and stats.

### playwright
Claude can: open a real browser, navigate your app, fill forms, click buttons, take screenshots, run full E2E test suites — all automated.

### context7
Claude can: fetch the current docs for Next.js, Supabase, Flutter, NestJS, or any other library — even when its training data is out of date.

### stitch
Claude can: generate UI screens from a text description, iterate on designs, read your existing Stitch components, and hand them directly to the `design-to-code` skill — all without opening a browser. This closes the loop between design and code in a single Claude Code session.
