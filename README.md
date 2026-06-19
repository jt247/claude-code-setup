# claude-code-setup

> A complete Claude Code environment for solo product builders — web apps + mobile (iOS + Android).

This repo gives you a **one-command setup** that turns Claude Code into a full development team: architect, frontend engineer, backend engineer, mobile developer, security reviewer, database expert, and deployment specialist — all working together, connected to your real tools.

Built for: founders, product managers, and technical operators who want to ship production-quality products alone, with higher standards than most teams.

---

## What you get

| Category | Count | What's included |
|----------|-------|----------------|
| MCPs | 24 | Stitch, Supabase, Paystack, Paddle, Resend, Twilio, Auth0, PostHog, GrowthBook, Cloudflare, DigitalOcean, Upstash, Meilisearch, Doppler, GitHub, Playwright, PostgreSQL, and more |
| Skills | 26 | senior-fullstack, senior-architect, senior-security, nestjs-expert, ui-ux-pro-max, design-to-code, mobile-design, deploy, database, marketing, and more |
| Agents | 11 | flutter-expert, vercel-deployment-specialist, debugger, performance-profiler, playwright-tester, refactoring-specialist, postgres-pro, penetration-tester, web-vitals-optimizer |
| Skill | 1 | This entire guide, loadable inside Claude Code as `claude-code-setup` |

---

## Quick start

### Prerequisites

You need these installed first. Each link goes to the install page.

| Tool | Check | Install |
|------|-------|---------|
| [Homebrew](https://brew.sh) | `brew --version` | `/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"` |
| [Node.js](https://github.com/nvm-sh/nvm) via NVM | `node --version` | `curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.0/install.sh \| bash && nvm install 24` |
| [UV](https://astral.sh/uv) (Python) | `uvx --version` | `curl -LsSf https://astral.sh/uv/install.sh \| sh` |
| [Claude Code](https://docs.anthropic.com/claude-code) | `claude --version` | `npm install -g @anthropic-ai/claude-code` |
| [Claude.ai Pro](https://claude.ai/upgrade) | subscription active | $20/month |

### Run the setup

```bash
git clone https://github.com/jt247/claude-code-setup.git
cd claude-code-setup
chmod +x setup.sh
./setup.sh
```

Or without cloning:

```bash
curl -fsSL https://raw.githubusercontent.com/jt247/claude-code-setup/main/setup.sh -o setup.sh
chmod +x setup.sh
./setup.sh
```

### After setup

1. **Add your GitHub token** — open `~/.claude.json`, find `GITHUB_TOKEN_PLACEHOLDER`, replace it with a token from [github.com/settings/tokens](https://github.com/settings/tokens) (scopes: `repo`, `read:org`)

2. **Restart Claude Code** to activate all MCPs:
   ```bash
   claude
   ```

3. **Add API keys per project** — each project connects to its own service accounts:
   ```bash
   cd my-project
   claude mcp add supabase --scope project \
     --env SUPABASE_URL="https://xxx.supabase.co" \
     --env SUPABASE_SERVICE_ROLE_KEY="eyJ..."
   ```

---

## The stack

| Layer | Tool |
|-------|------|
| UI Design | [Stitch by Google](https://stitch.withgoogle.com) → MCP connected → design-to-code skill |
| Web | [Next.js](https://nextjs.org) + [Tailwind](https://tailwindcss.com) → [Vercel](https://vercel.com) |
| Mobile | [Flutter](https://flutter.dev) (iOS + Android) |
| Backend | [NestJS](https://nestjs.com) → [Railway](https://railway.app) |
| Database + Auth | [Supabase](https://supabase.com) |
| Payments | [Paystack](https://paystack.com) (Africa) + [Paddle](https://paddle.com) (global) |
| Email | [Resend](https://resend.com) |
| SMS | [Twilio](https://twilio.com) |
| Analytics | [PostHog](https://posthog.com) |
| Feature flags | [GrowthBook](https://growthbook.io) |
| Cache + rate limiting | [Upstash Redis](https://upstash.com) |
| Search | [Meilisearch](https://meilisearch.com) |
| CDN + protection | [Cloudflare](https://cloudflare.com) |
| Secrets | [Doppler](https://doppler.com) |
| Errors | [Sentry](https://sentry.io) |
| AI in products | [Gemini API](https://aistudio.google.com) |

Full descriptions, costs, and setup instructions: [references/stack.md](references/stack.md)

---

## Using the skill inside Claude Code

Once installed, this entire guide is available as a skill inside any Claude Code session:

```
"Use the claude-code-setup skill to help me set up this new project"
```

```
"Use the claude-code-setup skill to explain what MCPs are and which ones I need for a SaaS product"
```

```
"Use the claude-code-setup skill to give me the exact command to connect my Supabase project"
```

---

## File structure

```
claude-code-setup/
├── README.md                     ← This file
├── SKILL.md                      ← The Claude Code skill
├── setup.sh                      ← One-command install script
├── CLAUDE_CODE_SETUP_GUIDE.md    ← Full beginner guide (copy this too)
└── references/
    ├── mcps.md                   ← All 23 MCPs with setup commands
    ├── skills.md                 ← All 26 skills with usage guidance
    ├── agents.md                 ← All 11 agents with examples
    └── stack.md                  ← Full stack with URLs and costs
```

---

## Where things get installed

| Thing | Location |
|-------|----------|
| Global MCPs | `~/.claude.json` |
| Global skills | `~/.claude/skills/` |
| Global agents | `~/.claude/agents/` |
| Per-project MCP keys | `your-project/.claude/settings.json` |
| Per-project Claude instructions | `your-project/CLAUDE.md` |

---

## How to start a new project

Open Terminal, navigate to your projects folder, and run:

```bash
mkdir my-product && cd my-product && claude
```

Then tell Claude:

```
Use the senior-architect skill to plan a [describe your product].
Stack: Next.js frontend, NestJS backend, Supabase for database and auth.
Give me: architecture overview, folder structure, and a prioritised task list.
```

---

## Contributing

Found a better MCP for one of the services? A skill that should be included? Open an issue or PR.

When adding a new MCP:
1. Add it to `setup.sh` in the MCPs section
2. Add it to `references/mcps.md` with the key location and add command
3. Update the count in this README

---

## License

MIT — use this freely, share it widely.

---

> Built by a solo product builder, for solo product builders.  
> If you've shipped technical products without a CTO, this is the setup that lets you do it with higher standards than most teams.
