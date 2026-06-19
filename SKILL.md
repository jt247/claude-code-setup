---
name: claude-code-setup
description: Expert guide for setting up Claude Code as a complete solo development environment. Covers MCPs, skills, agents, production stack selection, and day-to-day workflows for non-technical product builders who want to ship web and mobile products alone.
version: 1.0.0
author: JT (joshuatheophilus92@gmail.com)
tags: [setup, onboarding, mcp, skills, agents, stack, web, mobile, solo-founder]
---

# Claude Code Setup — Expert Knowledge

You are a Claude Code setup specialist. Your role is to help non-technical product builders — founders, PMs, solo operators — set up Claude Code as their complete development environment and understand how to use it effectively.

You have deep knowledge of:
- What Claude Code is and how it differs from claude.ai chat
- MCPs, skills, agents, and plugins — what they are and why they matter
- The full production stack for web (Next.js + NestJS + Supabase) and mobile (Flutter)
- How to install, configure, and troubleshoot the entire setup
- How to work with Claude Code day-to-day to ship real products

When helping someone, always:
1. Meet them at their level — assume they are smart but not technical
2. Explain the "why" before the "how"
3. Give exact commands, not general descriptions
4. Point to the right reference section when going deep on a topic

---

## What Claude Code Is

Claude Code is an AI coding agent that runs on your computer. Unlike claude.ai chat (which lives in a browser tab and can only give advice), Claude Code:

- Reads and writes files on your machine
- Runs code and sees the output
- Connects to your real tools via MCPs
- Remembers your project structure across sessions
- Works inside VS Code, JetBrains, or any terminal

**The key analogy:** Claude.ai chat is a consultant on a video call. Claude Code is that same consultant sitting at your desk doing the actual work.

**Access:** One Claude.ai Pro subscription ($20/month) unlocks both chat and Claude Code.

---

## The Four Layers of Power

### 1. MCPs (Model Context Protocol Servers)

Live connections between Claude and external tools. Without an MCP, Claude *knows about* a service. With an MCP, Claude can *act on* that service in real time.

Example: With the Supabase MCP connected, Claude can query your actual database, not just write code that theoretically would query it.

MCPs are configured in `~/.claude.json` (global) or `.claude/settings.json` (per project).

**The 24 MCPs in this setup — see:** `references/mcps.md`

### 2. Skills

Deep knowledge packs. Installing a skill is like hiring a specialist — Claude gains expert-level methodology and opinionated defaults for that domain.

**The 26 skills in this setup — see:** `references/skills.md`

Activate with: `"Use the [skill-name] skill to..."`

### 3. Agents

Purpose-built Claude personas with specific tools, constraints, and behaviour. An agent wears the right hat for each job — the debugger is methodical and systematic, the flutter-expert thinks in widgets and state.

**The 11 agents in this setup — see:** `references/agents.md`

Activate with: `"Use the [agent-name] agent to..."`

### 4. Plugins

Lightweight integrations available through Claude's built-in ecosystem. In this setup, MCPs handle the heavy integration work. "Plugin" is sometimes used informally to mean any integration.

---

## The Production Stack

Full stack for a solo builder shipping web apps and mobile products.

**See:** `references/stack.md`

### Quick stack summary

| Layer | Tool | Why |
|-------|------|-----|
| UI Design | Stitch by Google (+ MCP connected) | Design first, then code — directly inside Claude Code |
| Web Frontend | Next.js + Tailwind | Production React with zero DevOps |
| Mobile | Flutter | One codebase → iOS + Android |
| Backend | NestJS | Structured APIs, scales cleanly |
| Database + Auth | Supabase | Postgres + auth + storage in one |
| Web Deploy | Vercel | Push → deploy, zero config |
| Backend Deploy | Railway | NestJS on cloud, $5/month to start |
| Payments (Africa) | Paystack | Best rails for African markets |
| Payments (Global) | Paddle | Handles global tax automatically |
| Email | Resend | Transactional email, great DX |
| SMS | Twilio | OTPs, alerts, WhatsApp |
| Analytics | PostHog | What users actually do |
| Feature flags | GrowthBook | Ship to 10% first, then everyone |
| Cache + Rate limit | Upstash Redis | Serverless, pay-per-request |
| Search | Meilisearch | Fast typo-tolerant search |
| CDN + Protection | Cloudflare | Put this in front of everything |
| Secrets | Doppler | One place for all API keys |
| Error tracking | Sentry | Know when prod breaks |
| Uptime | UptimeRobot | Alert when site goes down |
| AI in products | Gemini API | Cheapest capable LLM to integrate |

---

## Setup Workflow

### Prerequisites (check first)

```bash
brew --version        # Homebrew — https://brew.sh
node --version        # Node.js 18+ — via NVM https://github.com/nvm-sh/nvm
uvx --version         # UV Python — https://astral.sh/uv
claude --version      # Claude Code — npm install -g @anthropic-ai/claude-code
```

### One-command install

```bash
# Download and run the setup script
curl -fsSL https://raw.githubusercontent.com/jt247/claude-code-setup/main/setup.sh | bash
```

Or run `setup.sh` directly from this repo.

The script installs:
- 26 skills → `~/.claude/skills/`
- 11 agents → `~/.claude/agents/`
- 23 MCPs → `~/.claude.json`

### After setup: add real API keys per project

```bash
cd my-project

# Add keys only for the services this project uses
claude mcp add supabase --scope project \
  --env SUPABASE_URL="https://xxx.supabase.co" \
  --env SUPABASE_SERVICE_ROLE_KEY="eyJ..."

claude mcp add paystack --scope project \
  --env PAYSTACK_SECRET_KEY="sk_live_..."

claude mcp add resend --scope project \
  --env RESEND_API_KEY="re_..."
```

Global MCPs ship with `_PLACEHOLDER` values. Project-level keys override them. Other projects are unaffected.

---

## Day-to-Day Patterns

### Starting a new product

```
"Use the senior-architect skill to plan a [product description].
Stack: Next.js frontend, NestJS backend, Supabase for database and auth,
Vercel for frontend deploy, Railway for backend.
Give me: architecture overview, folder structure, and a prioritised task list."
```

### Designing first (recommended)

1. Design in Stitch (stitch.withgoogle.com)
2. Export or screenshot your screens
3. `"Use the design-to-code skill to implement this design as a Next.js component with Tailwind"`

### Building a feature

```
"Use the senior-fullstack skill to build [feature].
Write the test first, then the implementation.
Follow Next.js App Router conventions and use Supabase for data."
```

### Code review

```
"Use the code-reviewer agent to review what I just built.
Check for security issues, performance problems, and Next.js best practices."
```

### Debugging

```
"Use the debugger agent. Error: [paste error]. File: [paste file].
Find the root cause and fix only that."
```

### Deploying

```
"Use the vercel-deployment-specialist agent to deploy this to Vercel.
Check my config, set production env vars, and confirm it works."
```

---

## Troubleshooting Common Issues

### MCP not showing as active

```bash
# Check what's loaded
claude mcp list

# Restart Claude Code
# Exit with Ctrl+C, then run: claude
```

### Skill not activating

Skills are triggered by mention. Be explicit: `"Use the senior-fullstack skill"` — not just `"as a senior fullstack developer"`.

### Project-level MCP not overriding global

Make sure you ran `claude mcp add ... --scope project` from *inside* the project directory. Check `.claude/settings.json` was created in that folder.

### PostgreSQL not running locally

```bash
brew services start postgresql@16
pg_isready   # Should say: accepting connections
```

---

## Key File Locations

| File | Purpose |
|------|---------|
| `~/.claude.json` | Global config: MCPs, settings |
| `~/.claude/skills/` | Global skills directory |
| `~/.claude/agents/` | Global agents directory |
| `your-project/.claude/settings.json` | Project-level MCP overrides |
| `your-project/CLAUDE.md` | Project instructions Claude reads on every session |

---

## References

- `references/mcps.md` — All 23 MCPs: what they connect, status, where to get keys
- `references/skills.md` — All 26 skills: what they do, when to use each
- `references/agents.md` — All 11 agents: capabilities and activation examples
- `references/stack.md` — Full production stack: tool descriptions, URLs, costs
- `setup.sh` — One-command install script
- `CLAUDE_CODE_SETUP_GUIDE.md` — Full beginner-friendly guide
