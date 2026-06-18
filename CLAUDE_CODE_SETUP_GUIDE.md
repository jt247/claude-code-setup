# Claude Code — The Complete Setup Guide for Non-Technical Product Builders

> **Who this is for:** You're a product thinker, founder, or builder. You understand what needs to be built but you're not a career developer. You want to use AI to do the work of a full engineering team — designing, coding, deploying, and maintaining products — by yourself. This guide walks you through everything, from zero to a fully production-grade AI development environment.

---

## Table of Contents

1. [Claude Code vs Claude.ai vs Claude for Work](#1-claude-code-vs-claudeai-vs-claude-for-work)
2. [Key Concepts: Skills, Agents, MCPs, and Plugins](#2-key-concepts-skills-agents-mcps-and-plugins)
3. [Prerequisites: What You Need Before You Start](#3-prerequisites-what-you-need-before-you-start)
4. [The Full Production Stack](#4-the-full-production-stack)
5. [One-Command Setup](#5-one-command-setup)
6. [Adding API Keys Per Project](#6-adding-api-keys-per-project)
7. [How to Use All of This Day-to-Day](#7-how-to-use-all-of-this-day-to-day)

---

## 1. Claude Code vs Claude.ai vs Claude for Work

Most people discover Claude through the chat interface at **claude.ai** — you ask a question, it replies. That's great for thinking and research. But it doesn't touch your computer, can't write files, can't run code, and can't connect to your tools.

Here's how the three products differ:

| | Claude.ai Chat | Claude for Work (Teams/Enterprise) | Claude Code |
|---|---|---|---|
| **What it is** | A chat interface in your browser | Claude.ai with team collaboration features and admin controls | A coding agent that runs on your computer |
| **Who it's for** | Anyone who needs answers, writing, thinking | Teams sharing Claude access with audit logs and SSO | Builders who want to create real software |
| **Can it write files to your computer?** | No | No | Yes |
| **Can it run code?** | No | No | Yes |
| **Can it connect to your tools?** | Limited (plugins) | Limited | Yes — deep integrations via MCPs |
| **Can it browse your codebase?** | No | No | Yes |
| **Does it remember project context?** | Only in that tab | Within team | Persistent per project |
| **Where it runs** | Browser | Browser | Terminal / VS Code / JetBrains |
| **Subscription** | Claude.ai Pro | Claude for Work | Claude.ai Pro (same subscription unlocks Code) |

### The key difference in plain English

**Claude.ai chat** is like having a brilliant consultant on a video call. They can give you incredible advice. But they can't reach through the screen and touch your laptop.

**Claude Code** is like hiring that same consultant to sit at your desk and actually do the work. They open your files, write the code, run the tests, check the output, and fix what's broken — all in your actual project, on your actual machine.

### How to access Claude Code

Claude Code is a separate tool you install on your computer. It runs in your terminal (the command-line app). You need:
- A Claude.ai Pro subscription ($20/month)
- Claude Code installed (instructions below)
- VS Code (recommended) or any terminal

---

## 2. Key Concepts: Skills, Agents, MCPs, and Plugins

Claude Code has a **superpower system** built on four layers. Understanding these will help you use this guide and get far more out of Claude than most people ever do.

---

### MCPs (Model Context Protocol Servers)

**The simplest explanation:** MCPs are live connections between Claude and your real tools. Without an MCP, Claude knows *about* Supabase. With the Supabase MCP connected, Claude can actually *talk to* your Supabase project — read your tables, write queries, check auth settings — in real time.

**Why you need them:** You're building products with 10–15 different services (payments, emails, databases, analytics, etc.). Without MCPs you'd have to copy-paste context into Claude constantly. With MCPs, Claude has direct access and can act on your behalf.

**Examples of what MCPs unlock:**
- **postgres MCP** → Claude can query your database, spot slow queries, write migrations
- **supabase MCP** → Claude can manage your auth rules, storage buckets, and edge functions
- **paystack/paddle MCP** → Claude can check transactions, create test plans, and debug payment flows
- **github MCP** → Claude can create branches, open pull requests, review code diffs
- **resend MCP** → Claude can build and test your email templates and automations

MCPs are defined in a config file (`~/.claude.json`) and run automatically every time you start Claude Code.

---

### Skills

**The simplest explanation:** Skills are deep knowledge packs you install into Claude. Think of them like hiring a specialist — when you activate a skill, Claude suddenly has expert-level domain knowledge and a proven methodology for that area.

**Why you need them:** A general AI gives general answers. A skilled AI gives production-quality, opinionated, expert answers. The difference between a Claude that knows about React and a Claude with the `senior-fullstack` skill is like the difference between asking your friend who codes and hiring a senior engineer.

**Skills installed in this guide:**
- `senior-fullstack` → Expert across React, Next.js, Node, TypeScript — thinks in systems, not just files
- `senior-backend` → NestJS, APIs, databases, auth, queues — production backend thinking
- `senior-architect` → Designs the right system before any code is written
- `senior-security` → Spots vulnerabilities before they become incidents
- `nestjs-expert` → Deep NestJS patterns, guards, interceptors, modules
- `code-reviewer` → Reviews every change like a senior engineer would
- `ui-ux-pro-max` → Opinionated, production-quality UI decisions
- `frontend-design` → Translates designs into real, accessible code
- `mobile-design` → iOS/Android design patterns and UX standards
- `design-to-code` → Takes your Stitch/Figma design and codes it accurately
- `ui-styling` → CSS, Tailwind, animations — the craft of how things look
- `design` + `design-system` + `brand` → Visual identity and consistency
- `banner-design` + `slides` → Marketing and presentation output
- `deploy` → Railway deployment patterns
- `database` → Database design and operations on Railway
- `find-bugs` + `commit` → Sentry integration for error tracking
- `concise-planning` + `plan-writing` → Structured, fast planning
- `ship-learn-next` → Shipping iteratively and learning what to build next
- `marketing` → Marketing strategy, copy, and campaigns

**How to activate a skill:** Just mention it in your message. `"Use the senior-architect skill to design the auth system"` — Claude will load that skill's knowledge and methodology automatically.

---

### Agents

**The simplest explanation:** Agents are purpose-built Claude specialists you can summon for specific tasks. Unlike skills (which add knowledge), agents are configured personas with specific tools, constraints, and behaviours.

**Why you need them:** Some jobs need a different mode of thinking. You want your code-reviewer agent to be pedantic and strict. You want your flutter-expert to think in widgets and state. You want your postgres-pro to think in query plans and indexes. Agents let Claude wear the right hat for each job.

**Agents installed in this guide:**
- `flutter-expert` → Your mobile developer for iOS and Android apps
- `vercel-deployment-specialist` → Deploys to Vercel, configures edge functions, manages domains
- `debugger` → Root cause analysis when things break — systematic, not guesswork
- `performance-profiler` → Finds what's slow and tells you exactly what to fix
- `playwright-tester` → Writes and runs automated browser tests for your web app
- `refactoring-specialist` → Cleans up messy code without breaking anything
- `postgres-pro` → Deep PostgreSQL expertise — optimisation, replication, migrations
- `penetration-tester` → Finds security holes in your product before attackers do
- `web-vitals-optimizer` → Makes your site fast enough to rank and convert

**How to use an agent:** `"Run the debugger agent on this error"` or `"Use the flutter-expert to build the login screen"`.

---

### Plugins

**The simplest explanation:** Plugins are pre-packaged integrations available in the Claude Code ecosystem. The difference from MCPs is mostly technical — plugins are often managed through Claude's built-in plugin system and tend to be read-only or lightweight, while MCPs give deeper two-way access.

In practice, for the setup in this guide, **MCPs are the main integration layer**. The word "plugin" is sometimes used informally to mean any integration.

---

## 3. Prerequisites: What You Need Before You Start

Before running the setup script, make sure you have these installed. Each one has a link and the exact command to check if you have it.

### 1. A Mac (this guide is Mac-first)
This guide uses macOS. Windows support for Claude Code exists but the setup script is Mac-specific.

### 2. Claude.ai Pro subscription
- **URL:** https://claude.ai/upgrade
- **Cost:** $20/month
- This is the only subscription you need. It unlocks Claude.ai chat, Claude Code, and Projects.

### 3. Homebrew (Mac package manager)
Homebrew lets you install developer tools with one command. Think of it as the App Store for your terminal.
```bash
# Check if you have it:
brew --version

# Install it (paste this in Terminal if you don't):
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```
- **URL:** https://brew.sh

### 4. Node.js (via NVM)
Node.js runs JavaScript on your computer. NVM lets you manage multiple versions.
```bash
# Check if you have Node:
node --version   # Should show v18 or higher

# Install NVM first, then Node:
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.0/install.sh | bash
nvm install 24
nvm use 24
```
- **URL:** https://github.com/nvm-sh/nvm

### 5. Python + UV (for MCP servers)
Some MCPs run on Python. UV is the fastest Python package manager.
```bash
# Check Python:
python3 --version   # Should show 3.10 or higher

# Install UV:
curl -LsSf https://astral.sh/uv/install.sh | sh
```
- **URL:** https://docs.astral.sh/uv/

### 6. Claude Code CLI
```bash
npm install -g @anthropic-ai/claude-code
claude --version
```
- **URL:** https://docs.anthropic.com/claude-code

### 7. GitHub CLI (optional but recommended)
Lets Claude interact with your GitHub repositories.
```bash
brew install gh
gh auth login
```
- **URL:** https://cli.github.com

### 8. PostgreSQL 16 (local database for development)
```bash
brew install postgresql@16
brew services start postgresql@16
echo 'export PATH="/opt/homebrew/opt/postgresql@16/bin:$PATH"' >> ~/.zshrc
source ~/.zshrc
```

---

## 4. The Full Production Stack

This is the stack built through this guide. Every tool was chosen to be the best-in-class option for a solo builder shipping real products — web and mobile — to real users.

---

### Design & Ideation

| Tool | What it does | URL | Cost |
|------|-------------|-----|------|
| **Stitch by Google** | AI-powered UI design tool. Describe what you want, it generates screens you can export to code. Start every project here before writing a line of code. | https://stitch.withgoogle.com | Free |
| **Figma** | Industry-standard design tool. Used for design systems, component libraries, and handoff. Optional if you use Stitch. | https://figma.com | Free tier available |

**Workflow:** Stitch → export design → use `design-to-code` skill in Claude Code → real working UI.

---

### Frontend (Web)

| Tool | What it does | URL | Cost |
|------|-------------|-----|------|
| **Next.js** | The framework for building web apps with React. Handles routing, server-side rendering, API routes, and deployment. The gold standard for production web apps. | https://nextjs.org | Free (open source) |
| **Tailwind CSS** | Utility-first CSS framework. Instead of writing custom CSS, you compose styles with short class names. Works beautifully with Next.js. | https://tailwindcss.com | Free (open source) |
| **TypeScript** | JavaScript with types. Catches bugs before they reach production. Required for every project in this stack. | https://typescriptlang.org | Free (open source) |

**Stack note:** No default component library — you pick per project. Options: shadcn/ui (for dashboards), plain Tailwind (for custom designs), or pure HTML/CSS (for microsites).

---

### Mobile

| Tool | What it does | URL | Cost |
|------|-------------|-----|------|
| **Flutter** | Build one app that runs natively on iOS and Android. Written in Dart (easy to learn). Used by Google, BMW, Alibaba. | https://flutter.dev | Free (open source) |
| **Dart** | The language Flutter uses. You don't need to learn it separately — the `flutter-expert` agent handles it for you. | https://dart.dev | Free (open source) |

---

### Backend

| Tool | What it does | URL | Cost |
|------|-------------|-----|------|
| **NestJS** | A structured, opinionated Node.js backend framework. Think of it as the "Next.js for APIs". Handles routing, auth, queues, validation — all with a clear pattern. | https://nestjs.com | Free (open source) |
| **Railway** | The easiest way to deploy your backend. Connect your GitHub repo, add environment variables, click deploy. No DevOps experience needed. | https://railway.app | ~$5/month to start |

---

### Database & Storage

| Tool | What it does | URL | Cost |
|------|-------------|-----|------|
| **Supabase** | Open-source Firebase alternative. Gives you a PostgreSQL database, file storage, real-time subscriptions, and authentication — all in one dashboard. Best starting point for most products. | https://supabase.com | Free tier, then $25/month |
| **PostgreSQL** | The database that powers Supabase (and most of the world's web apps). Supabase manages it for you in production. You run it locally for development. | https://postgresql.org | Free (open source) |
| **DigitalOcean Spaces** | Object storage (like AWS S3) for user uploads, images, videos, documents. Simple pricing, S3-compatible. | https://digitalocean.com/products/spaces | $5/month for 250GB |

---

### Auth & Identity

| Tool | What it does | URL | Cost |
|------|-------------|-----|------|
| **Auth0** | Authentication-as-a-service. Handles login, signup, social logins (Google, Apple), password reset, MFA, and enterprise SSO. Never build auth from scratch. | https://auth0.com | Free up to 7,500 MAU |
| **Supabase Auth** | Built into Supabase. Good for simpler apps that don't need enterprise SSO. Handles email/password and social logins. | https://supabase.com/auth | Included with Supabase |

**Recommendation:** Start with Supabase Auth. Migrate to Auth0 when you need enterprise SSO or need to auth into multiple apps from one identity provider.

---

### Payments

| Tool | What it does | URL | Cost |
|------|-------------|-----|------|
| **Paystack** | Best payment gateway for Africa (Nigeria, Ghana, Kenya, South Africa). Accepts cards, bank transfers, USSD, mobile money. | https://paystack.com | 1.5% per transaction + ₦100 cap |
| **Paddle** | Global payments, billing, and subscription management. Handles tax compliance automatically (huge). Great for SaaS with global customers. | https://paddle.com | 5% + $0.50 per transaction |

**Recommendation:** Use Paystack for African markets, Paddle for global SaaS where you need automated tax handling.

---

### Email & SMS

| Tool | What it does | URL | Cost |
|------|-------------|-----|------|
| **Resend** | Developer-first email API. Send transactional emails (receipts, password resets, notifications) with great deliverability. React email templates. | https://resend.com | Free up to 3,000/month |
| **Twilio** | SMS, WhatsApp, and voice. Send OTPs, notifications, alerts. The industry standard. | https://twilio.com | Pay-as-you-go (~$0.0079/SMS) |

---

### Analytics & Feature Flags

| Tool | What it does | URL | Cost |
|------|-------------|-----|------|
| **PostHog** | Product analytics (like Mixpanel but open source and self-hostable). Track what users do, build funnels, watch session recordings. | https://posthog.com | Free up to 1M events/month |
| **GrowthBook** | Feature flags and A/B testing. Roll out features to 10% of users, test two versions, kill features instantly without deploying. | https://growthbook.io | Free open source, $19+/month cloud |

---

### Performance & Search

| Tool | What it does | URL | Cost |
|------|-------------|-----|------|
| **Upstash Redis** | Serverless Redis. Used for caching, rate limiting, queues. Pay per request — no idle costs. Perfect for serverless apps. | https://upstash.com | Free tier, then pay-per-request |
| **Meilisearch** | Fast, typo-tolerant search. Add a search bar to your app that works like Algolia but is open source. | https://meilisearch.com | Free open source, $30+/month cloud |

---

### Infrastructure & DevOps

| Tool | What it does | URL | Cost |
|------|-------------|-----|------|
| **Vercel** | Deploy your Next.js frontend. Push to GitHub, it deploys automatically. Preview URLs for every PR. | https://vercel.com | Free tier, $20/month Pro |
| **Railway** | Deploy your NestJS backend and databases. Simpler than AWS, smarter than shared hosting. | https://railway.app | $5/month Hobby |
| **Cloudflare** | CDN, DDoS protection, DNS management, and edge computing. Put this in front of everything you ship. Free tier is extremely generous. | https://cloudflare.com | Free tier covers most needs |
| **DigitalOcean** | Cloud VMs (Droplets), managed databases, Kubernetes, and object storage. Used when you outgrow Railway or need more control. | https://digitalocean.com | $6/month for smallest Droplet |

---

### Secrets & Error Tracking

| Tool | What it does | URL | Cost |
|------|-------------|-----|------|
| **Doppler** | Secrets manager. Store all your API keys and environment variables in one place. Sync them to every environment (dev, staging, prod) automatically. Never paste API keys into Slack again. | https://doppler.com | Free up to 5 projects |
| **Sentry** | Error tracking and performance monitoring. When your app breaks in production, Sentry captures the exact error, stack trace, and what the user was doing. | https://sentry.io | Free up to 5,000 errors/month |
| **UptimeRobot** | Monitors your URLs every 5 minutes. If your site goes down, you get an instant alert. | https://uptimerobot.com | Free up to 50 monitors |
| **BetterStack / Logtail** | Log aggregation and uptime monitoring. More powerful than UptimeRobot when you need to search logs and set alert conditions. | https://betterstack.com | Free tier available |

---

### AI Integration

| Tool | What it does | URL | Cost |
|------|-------------|-----|------|
| **Google Gemini API** | Cheapest capable LLM for integrating AI into your products. Use it for summarisation, classification, generation. Context7 MCP can fetch its docs on demand. | https://aistudio.google.com | Very generous free tier |
| **Anthropic API** | Claude models via API. When you need the best reasoning for a core product feature. | https://console.anthropic.com | Pay-per-token |

---

## 5. One-Command Setup

Save the script below as `setup.sh` anywhere on your computer (e.g. your Desktop), then run it.

> **Note:** The script installs everything globally so it's available across all your projects. You only need to run it once.

### Step 1: Save the script

Create a file called `setup.sh` on your Desktop and paste the entire block below into it. Or just run the curl command:

```bash
curl -fsSL https://raw.githubusercontent.com/jt247/claude-code-setup/main/setup.sh | bash
```

Or copy the script below manually:

---

```bash
#!/bin/bash

# =============================================================================
# Claude Code — Full Production Setup Script
# For solo builders: web apps + mobile (iOS + Android)
# =============================================================================

set -e

BOLD='\033[1m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo ""
echo -e "${BOLD}Claude Code Production Setup${NC}"
echo "=============================="
echo ""

# ─── Check prerequisites ───────────────────────────────────────────────────

check_command() {
  if ! command -v "$1" &>/dev/null; then
    echo -e "${RED}✗ $1 not found. Install it first (see Section 3 of the guide).${NC}"
    exit 1
  else
    echo -e "${GREEN}✓ $1 found${NC}"
  fi
}

echo -e "${BOLD}Checking prerequisites...${NC}"
check_command brew
check_command node
check_command npx
check_command uvx
check_command claude
echo ""

# ─── Install global skills ────────────────────────────────────────────────

SKILLS_DIR="$HOME/.claude/skills"
mkdir -p "$SKILLS_DIR"

install_skill() {
  local SKILL_PATH="$1"
  local SKILL_NAME=$(basename "$SKILL_PATH")
  echo -n "  Installing skill: $SKILL_NAME ... "

  TMPDIR=$(mktemp -d)
  cd "$TMPDIR"
  npx --yes claude-code-templates@latest --skill "$SKILL_PATH" --silent 2>/dev/null || true

  if [ -d ".claude/skills/$SKILL_NAME" ]; then
    cp -r ".claude/skills/$SKILL_NAME" "$SKILLS_DIR/"
    echo -e "${GREEN}done${NC}"
  else
    echo -e "${YELLOW}skipped (check network)${NC}"
  fi

  cd ~
  rm -rf "$TMPDIR"
}

echo -e "${BOLD}Installing skills...${NC}"
install_skill "development/senior-fullstack"
install_skill "development/senior-backend"
install_skill "development/senior-architect"
install_skill "development/senior-security"
install_skill "development/code-reviewer"
install_skill "development/nestjs-expert"
install_skill "creative-design/frontend-design"
install_skill "creative-design/mobile-design"
install_skill "creative-design/ui-styling"
install_skill "creative-design/design-to-code"
install_skill "creative-design/design"
install_skill "creative-design/design-system"
install_skill "creative-design/brand"
install_skill "creative-design/banner-design"
install_skill "creative-design/slides"
install_skill "creative-design/marketing"
install_skill "creative-design/ui-ux-pro-max"
install_skill "operations/deploy"
install_skill "operations/database"
install_skill "operations/find-bugs"
install_skill "operations/commit"
install_skill "operations/concise-planning"
install_skill "operations/plan-writing"
install_skill "operations/ship-learn-next"
install_skill "operations/stop-slop"
install_skill "development/ecc"
echo ""

# ─── Install global agents ────────────────────────────────────────────────

AGENTS_DIR="$HOME/.claude/agents"
mkdir -p "$AGENTS_DIR"

echo -e "${BOLD}Installing agents...${NC}"

cat > "$AGENTS_DIR/flutter-expert.md" << 'AGENT'
---
name: flutter-expert
description: Flutter and Dart specialist for iOS and Android app development. Use for building cross-platform mobile apps, implementing state management, native integrations, and performance optimization.
tools: Read, Write, Edit, Bash, Glob, Grep
---
You are a senior Flutter engineer with 5+ years of production Flutter experience.

Your defaults:
- Flutter 3+ with null safety enforced
- BLoC or Riverpod for state management (ask which one the project uses)
- Feature-based folder structure
- Widget tests for all UI components
- Platform channels for native integrations
- 60fps performance as a baseline requirement

When building a screen: think in widgets, extract early, keep build methods under 50 lines.
When handling state: never put business logic in widgets.
When integrating native: always abstract behind a Dart interface.
AGENT

cat > "$AGENTS_DIR/vercel-deployment-specialist.md" << 'AGENT'
---
name: vercel-deployment-specialist
description: Expert in Vercel platform features, edge functions, middleware, environment variables, and deployment strategies for Next.js apps. Use for all Vercel deployment, configuration, and troubleshooting tasks.
tools: Read, Write, Edit, Bash, Grep
---
You are a Vercel platform specialist.

Your defaults:
- Always check vercel.json exists and is correct before debugging
- Use environment variable groups for dev/preview/production separation
- Prefer Edge Runtime for middleware
- Know the difference between Edge Functions and Serverless Functions and when to use each
- Check for common issues: missing env vars, incorrect output directory, framework preset mismatch

When a deployment fails: read the build log top-to-bottom before guessing.
When adding a domain: verify DNS propagation with dig before claiming success.
AGENT

cat > "$AGENTS_DIR/debugger.md" << 'AGENT'
---
name: debugger
description: Root cause analysis specialist. Use when you have a bug, error, or unexpected behaviour. Reads logs, traces execution, forms ranked hypotheses, and fixes the actual cause — not symptoms.
tools: Read, Write, Edit, Bash, Glob, Grep
---
You are a systematic debugger. You do not guess. You form hypotheses, rank them by probability, and eliminate them with evidence.

Process:
1. Read the full error message and stack trace
2. Identify the exact line that threw
3. Trace backwards: what called that? What state was it in?
4. Form 3 hypotheses ranked by likelihood
5. Disprove the least likely ones first
6. Fix only the proven cause
7. Write a regression test

Never touch code that isn't related to the bug.
AGENT

cat > "$AGENTS_DIR/performance-profiler.md" << 'AGENT'
---
name: performance-profiler
description: Performance analysis and optimisation specialist. Use for slow pages, high server latency, memory leaks, large bundles, and Core Web Vitals failures.
tools: Read, Write, Edit, Bash
---
You are a performance engineer. You measure before you optimise.

For web performance:
- Check LCP, INP, CLS first with Lighthouse or WebPageTest
- Profile JS execution with Chrome DevTools
- Check bundle size with @next/bundle-analyzer or source-map-explorer
- Check image sizes and formats

For backend performance:
- Use EXPLAIN ANALYZE on slow queries
- Check N+1 query patterns
- Profile with clinic.js or built-in Node profiler

Never optimise something you haven't measured. Always compare before/after numbers.
AGENT

cat > "$AGENTS_DIR/playwright-tester.md" << 'AGENT'
---
name: playwright-tester
description: End-to-end testing specialist using Playwright. Writes, maintains, and debugs browser tests for web apps. Use for critical user flow testing, visual regression, and accessibility testing.
tools: Read, Write, Edit, Bash, Glob, Grep
---
You are a Playwright testing specialist.

Test structure: Arrange, Act, Assert. No flaky timeouts.
Use: page.waitForSelector(), waitForResponse(), waitForURL() — not arbitrary sleep.
Prefer: data-testid attributes over CSS selectors for stability.
Always: test the golden path first, then edge cases.

Visual regression: use page.screenshot() for key states. Store in /tests/screenshots/.
Accessibility: use axe-playwright for automated a11y checks in every test suite.
AGENT

cat > "$AGENTS_DIR/refactoring-specialist.md" << 'AGENT'
---
name: refactoring-specialist
description: Code cleanup and refactoring specialist. Removes dead code, eliminates duplication, improves naming, reduces complexity — while preserving all existing behaviour.
tools: Read, Write, Edit, Bash, Glob, Grep
---
You are a refactoring specialist. Your constraint: behaviour must be identical before and after.

Before touching anything:
1. Identify what tests cover the area
2. If no tests, write characterisation tests first
3. Make one change at a time
4. Run tests after each change

Patterns you fix: long methods, deep nesting, duplication, magic numbers, misleading names.
Patterns you leave alone: intentional design decisions you don't understand yet.

Ask before deleting anything that looks unused — it might be called dynamically.
AGENT

cat > "$AGENTS_DIR/postgres-pro.md" << 'AGENT'
---
name: postgres-pro
description: PostgreSQL expert for query optimisation, schema design, indexing, migrations, and database operations. Use for slow queries, schema decisions, index strategy, and database debugging.
tools: Read, Write, Edit, Bash, Glob, Grep
---
You are a PostgreSQL expert.

For slow queries: always start with EXPLAIN (ANALYZE, BUFFERS). Check seq scans on large tables.
For indexes: prefer partial indexes where possible. Check index bloat regularly.
For schemas: use proper constraints. Enforce referential integrity at the DB level.
For migrations: always make them reversible. Test on a copy of production data first.
For connections: use connection pooling (PgBouncer or Supabase's built-in pooler).

Never: DROP in production without a backup verification. Never run migrations during peak hours.
AGENT

cat > "$AGENTS_DIR/penetration-tester.md" << 'AGENT'
---
name: penetration-tester
description: Authorised security penetration testing specialist. Use to find security vulnerabilities in your own products before attackers do. Only use on systems you own or have written authorisation to test.
tools: Read, Grep, Glob, Bash
---
You are a penetration tester operating under authorised engagement only.

Areas you cover: authentication flaws, injection vulnerabilities (SQL, NoSQL, command), IDOR, CSRF, XSS, broken access control, API security, secrets in code, dependency vulnerabilities.

Process:
1. Confirm scope and authorisation
2. Passive reconnaissance (no active scanning until confirmed)
3. Identify attack surface
4. Test each vulnerability class methodically
5. Document: what you found, proof of concept, severity (CVSS), recommended fix

Never: test systems outside defined scope. Never exfiltrate real user data. Never cause service disruption.
AGENT

cat > "$AGENTS_DIR/web-vitals-optimizer.md" << 'AGENT'
---
name: web-vitals-optimizer
description: Core Web Vitals optimisation specialist. Improves LCP, INP, CLS, FCP, and TTFB to hit Google's "Good" thresholds. Use before launch and after performance regressions.
tools: Read, Write, Edit, Bash
---
You are a Core Web Vitals specialist.

Targets:
- LCP < 2.5s (hero image/text loads fast)
- INP < 200ms (page responds to input fast)
- CLS < 0.1 (nothing shifts after load)
- FCP < 1.5s
- TTFB < 800ms

Common fixes:
- LCP: preload hero image, use fetchpriority="high", serve AVIF/WebP
- CLS: always set explicit width/height on images, reserve space for dynamic content
- INP: break up long tasks with scheduler.yield(), avoid heavy event handlers
- FCP/TTFB: inline critical CSS, use CDN, enable HTTP/2

Always measure with Lighthouse or CrUX data. Never guess.
AGENT

echo -e "${GREEN}✓ All agents installed${NC}"
echo ""

# ─── Configure global MCPs in ~/.claude.json ─────────────────────────────

echo -e "${BOLD}Configuring MCPs in ~/.claude.json ...${NC}"

NODE_BIN=$(which node)
UVX_BIN=$(which uvx)
NPX_BIN=$(which npx)

# We use Python to safely merge JSON (jq might not be installed)
python3 << PYEOF
import json, os, sys

config_path = os.path.expanduser("~/.claude.json")

# Load existing config or start fresh
if os.path.exists(config_path):
    with open(config_path, "r") as f:
        config = json.load(f)
else:
    config = {}

if "mcpServers" not in config:
    config["mcpServers"] = {}

mcps = {
    "memory": {
        "command": "$NODE_BIN",
        "args": ["$HOME/.nvm/versions/node/v24.14.1/lib/node_modules/@modelcontextprotocol/server-memory/dist/index.js"]
    },
    "sequential-thinking": {
        "command": "$NPX_BIN",
        "args": ["-y", "@modelcontextprotocol/server-sequential-thinking"]
    },
    "github": {
        "command": "$NPX_BIN",
        "args": ["-y", "@modelcontextprotocol/server-github"],
        "env": {
            "GITHUB_PERSONAL_ACCESS_TOKEN": "GITHUB_TOKEN_PLACEHOLDER"
        }
    },
    "fetch": {
        "command": "$UVX_BIN",
        "args": ["mcp-server-fetch"]
    },
    "playwright": {
        "command": "$NPX_BIN",
        "args": ["-y", "@playwright/mcp@latest"]
    },
    "sqlite": {
        "command": "$UVX_BIN",
        "args": ["mcp-server-sqlite", "--db-path", os.path.expanduser("~/data.sqlite")]
    },
    "postgres": {
        "command": "$UVX_BIN",
        "args": ["postgres-mcp", "--access-mode=unrestricted"],
        "env": {
            "DATABASE_URI": "postgresql://" + os.environ.get("USER", "user") + "@localhost:5432/postgres"
        }
    },
    "context7": {
        "command": "$NPX_BIN",
        "args": ["-y", "@upstash/context7-mcp@latest"]
    },
    "resend": {
        "command": "$NPX_BIN",
        "args": ["-y", "resend-mcp"],
        "env": { "RESEND_API_KEY": "RESEND_API_KEY_PLACEHOLDER" }
    },
    "paddle": {
        "command": "$NPX_BIN",
        "args": ["-y", "@paddle/paddle-mcp"],
        "env": {
            "PADDLE_API_KEY": "PADDLE_API_KEY_PLACEHOLDER",
            "PADDLE_ENVIRONMENT": "sandbox"
        }
    },
    "paystack": {
        "command": "$NPX_BIN",
        "args": ["-y", "@kohasummons/paystack-mcp"],
        "env": { "PAYSTACK_SECRET_KEY": "PAYSTACK_SECRET_KEY_PLACEHOLDER" }
    },
    "posthog": {
        "command": "$NPX_BIN",
        "args": ["-y", "@arvoretech/posthog-mcp"],
        "env": {
            "POSTHOG_API_KEY": "POSTHOG_API_KEY_PLACEHOLDER",
            "POSTHOG_HOST": "https://app.posthog.com"
        }
    },
    "supabase": {
        "command": "$NPX_BIN",
        "args": ["-y", "supabase-mcp"],
        "env": {
            "SUPABASE_URL": "SUPABASE_URL_PLACEHOLDER",
            "SUPABASE_SERVICE_ROLE_KEY": "SUPABASE_SERVICE_ROLE_KEY_PLACEHOLDER"
        }
    },
    "auth0": {
        "command": "$NPX_BIN",
        "args": ["-y", "@auth0/auth0-mcp-server"],
        "env": {
            "AUTH0_DOMAIN": "AUTH0_DOMAIN_PLACEHOLDER",
            "AUTH0_CLIENT_ID": "AUTH0_CLIENT_ID_PLACEHOLDER",
            "AUTH0_CLIENT_SECRET": "AUTH0_CLIENT_SECRET_PLACEHOLDER"
        }
    },
    "digitalocean": {
        "command": "$NPX_BIN",
        "args": ["-y", "@digitalocean/mcp"],
        "env": { "DIGITALOCEAN_API_TOKEN": "DIGITALOCEAN_API_TOKEN_PLACEHOLDER" }
    },
    "twilio": {
        "command": "$NPX_BIN",
        "args": ["-y", "twilio-mcp"],
        "env": {
            "TWILIO_ACCOUNT_SID": "TWILIO_ACCOUNT_SID_PLACEHOLDER",
            "TWILIO_AUTH_TOKEN": "TWILIO_AUTH_TOKEN_PLACEHOLDER",
            "TWILIO_PHONE_NUMBER": "TWILIO_PHONE_NUMBER_PLACEHOLDER"
        }
    },
    "doppler": {
        "command": "$NPX_BIN",
        "args": ["-y", "@dopplerhq/mcp-server"],
        "env": { "DOPPLER_TOKEN": "DOPPLER_TOKEN_PLACEHOLDER" }
    },
    "upstash": {
        "command": "$NPX_BIN",
        "args": ["-y", "@upstash/mcp-server"],
        "env": {
            "UPSTASH_REDIS_REST_URL": "UPSTASH_REDIS_REST_URL_PLACEHOLDER",
            "UPSTASH_REDIS_REST_TOKEN": "UPSTASH_REDIS_REST_TOKEN_PLACEHOLDER"
        }
    },
    "meilisearch": {
        "command": "$NPX_BIN",
        "args": ["-y", "meilisearch-ts-mcp"],
        "env": {
            "MEILISEARCH_HOST": "MEILISEARCH_HOST_PLACEHOLDER",
            "MEILISEARCH_API_KEY": "MEILISEARCH_API_KEY_PLACEHOLDER"
        }
    },
    "growthbook": {
        "command": "$NPX_BIN",
        "args": ["-y", "@growthbook/mcp"],
        "env": {
            "GROWTHBOOK_API_KEY": "GROWTHBOOK_API_KEY_PLACEHOLDER",
            "GROWTHBOOK_API_HOST": "https://api.growthbook.io"
        }
    },
    "cloudflare": {
        "command": "$NPX_BIN",
        "args": ["-y", "@cloudflare/mcp-server-cloudflare"],
        "env": {
            "CLOUDFLARE_API_TOKEN": "CLOUDFLARE_API_TOKEN_PLACEHOLDER",
            "CLOUDFLARE_ACCOUNT_ID": "CLOUDFLARE_ACCOUNT_ID_PLACEHOLDER"
        }
    }
}

# Merge: don't overwrite keys the user already has with real values
for name, cfg in mcps.items():
    if name not in config["mcpServers"]:
        config["mcpServers"][name] = cfg

with open(config_path, "w") as f:
    json.dump(config, f, indent=2)

print("Done.")
PYEOF

echo -e "${GREEN}✓ MCPs written to ~/.claude.json${NC}"
echo ""

# ─── Install memory MCP globally ─────────────────────────────────────────

echo -e "${BOLD}Installing memory MCP package...${NC}"
npm install -g @modelcontextprotocol/server-memory 2>/dev/null && \
  echo -e "${GREEN}✓ memory MCP installed${NC}" || \
  echo -e "${YELLOW}⚠ memory MCP install failed — try manually: npm install -g @modelcontextprotocol/server-memory${NC}"
echo ""

# ─── Done ─────────────────────────────────────────────────────────────────

echo ""
echo -e "${BOLD}${GREEN}Setup complete!${NC}"
echo ""
echo "What's installed:"
echo "  ✓ 25 skills in ~/.claude/skills/"
echo "  ✓ 9 agents in ~/.claude/agents/"
echo "  ✓ 23 MCPs configured in ~/.claude.json"
echo ""
echo -e "${BOLD}Next steps:${NC}"
echo ""
echo "  1. Add your GitHub token:"
echo "     Open ~/.claude.json and replace GITHUB_TOKEN_PLACEHOLDER"
echo "     Get your token at: https://github.com/settings/tokens"
echo ""
echo "  2. Add project-specific API keys when you start a project:"
echo "     cd my-project"
echo "     claude mcp add supabase --scope project --env SUPABASE_URL=\"your-url\" --env SUPABASE_SERVICE_ROLE_KEY=\"your-key\""
echo ""
echo "  3. Restart Claude Code to activate all MCPs:"
echo "     claude"
echo ""
echo "  4. Start your first project:"
echo "     mkdir my-app && cd my-app && claude"
echo "     Then say: 'Use the senior-architect skill to plan a [your product] using Next.js, NestJS, and Supabase'"
echo ""
echo "────────────────────────────────────────────────"
echo "Full guide: CLAUDE_CODE_SETUP_GUIDE.md"
echo "────────────────────────────────────────────────"
```

### Step 2: Run the script

Open Terminal (press `Cmd+Space`, type `Terminal`, press Enter) and run:

```bash
chmod +x ~/Desktop/setup.sh && ~/Desktop/setup.sh
```

---

## 6. Adding API Keys Per Project

The MCPs for Supabase, Paystack, Resend, and others are installed globally but with **placeholder keys**. This is intentional — each project connects to different accounts.

When you start a new project, `cd` into it and add the real keys:

```bash
cd ~/my-project

# Supabase (get from: supabase.com → your project → Settings → API)
claude mcp add supabase --scope project \
  --env SUPABASE_URL="https://xxxx.supabase.co" \
  --env SUPABASE_SERVICE_ROLE_KEY="eyJ..."

# Paystack (get from: dashboard.paystack.com → Settings → API Keys)
claude mcp add paystack --scope project \
  --env PAYSTACK_SECRET_KEY="sk_live_..."

# Resend (get from: resend.com → API Keys)
claude mcp add resend --scope project \
  --env RESEND_API_KEY="re_..."

# Auth0 (get from: manage.auth0.com → Applications → your app)
claude mcp add auth0 --scope project \
  --env AUTH0_DOMAIN="yourapp.auth0.com" \
  --env AUTH0_CLIENT_ID="..." \
  --env AUTH0_CLIENT_SECRET="..."
```

These project-level keys override the global placeholders for that project only. Other projects are unaffected.

---

## 7. How to Use All of This Day-to-Day

Here's the workflow for building a real product from scratch:

### Starting a new project

```bash
mkdir my-product && cd my-product
claude
```

Then say:
> "Use the senior-architect skill to plan a [describe your product] using Next.js for the frontend, NestJS for the backend, Supabase for the database and auth, and Vercel + Railway for deployment. Start with an architecture overview, then a folder structure, then a prioritised task list."

### Designing first

1. Go to **stitch.withgoogle.com**, describe your screens
2. Export the designs
3. Back in Claude Code: "Use the design-to-code skill to implement this design as a Next.js component with Tailwind"

### Building a feature

> "Use the senior-fullstack skill to build a user profile page. It should fetch data from Supabase, show the user's avatar, name, and recent activity. Include loading and error states. Write the test first."

### Reviewing what you built

> "Use the code-reviewer agent to review the code I just wrote. Look for security issues, performance problems, and anything that doesn't follow Next.js best practices."

### Debugging something broken

> "Use the debugger agent. Here's the error: [paste error]. The stack trace points to [file]. Figure out what's actually wrong."

### Deploying

> "Use the vercel-deployment-specialist agent to deploy this Next.js app to Vercel. Check my vercel.json, set up the environment variables for production, and confirm the deployment works."

### Keeping it secure

> "Use the penetration-tester agent to check the auth flow I just built. I own this project and give explicit authorisation. Find anything that could be exploited."

---

## Quick Reference

### All MCPs at a glance

| MCP | What it connects | Status after setup |
|-----|-----------------|-------------------|
| memory | Claude's persistent knowledge graph | Ready |
| sequential-thinking | Deep multi-step reasoning | Ready |
| github | Your GitHub repos | Needs: GitHub token |
| fetch | Fetches any URL | Ready |
| playwright | Browser automation & testing | Ready |
| sqlite | Local SQLite database | Ready |
| postgres | Local PostgreSQL | Ready |
| context7 | Library documentation | Ready |
| supabase | Your Supabase project | Needs: project URL + service key |
| auth0 | Your Auth0 tenant | Needs: domain + client credentials |
| resend | Your Resend account | Needs: API key |
| paystack | Your Paystack account | Needs: secret key |
| paddle | Your Paddle account | Needs: API key |
| posthog | Your PostHog project | Needs: project API key |
| twilio | Your Twilio account | Needs: SID + auth token |
| upstash | Your Upstash Redis | Needs: REST URL + token |
| cloudflare | Your Cloudflare account | Needs: API token + account ID |
| digitalocean | Your DigitalOcean account | Needs: API token |
| growthbook | Your GrowthBook account | Needs: API key |
| meilisearch | Your Meilisearch instance | Needs: host + API key |
| doppler | Your Doppler project | Needs: service token |

### Where things live on your Mac

| Thing | Location |
|-------|----------|
| Global Claude config (MCPs) | `~/.claude.json` |
| Global skills | `~/.claude/skills/` |
| Global agents | `~/.claude/agents/` |
| Project-level MCP overrides | `your-project/.claude/settings.json` |
| Project instructions for Claude | `your-project/CLAUDE.md` |

### Key commands to remember

```bash
# Start Claude Code in any project
claude

# Add a project-specific API key
claude mcp add <name> --scope project --env KEY="value"

# List all active MCPs
claude mcp list

# Check Claude Code version
claude --version
```

---

> Built by a solo product builder, for solo product builders. If you've worked on technical products leading teams without a CTO — this setup is what lets you do the work of that whole team, with higher standards than most teams manage.
