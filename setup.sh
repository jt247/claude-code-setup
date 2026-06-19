#!/bin/bash

# =============================================================================
# Claude Code — Full Production Setup
# Solo builder stack: web (Next.js + NestJS + Supabase) + mobile (Flutter)
# https://github.com/jt247/claude-code-setup
# =============================================================================

set -e

BOLD='\033[1m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
NC='\033[0m'

header() { echo -e "\n${BOLD}${CYAN}$1${NC}"; echo "$(echo "$1" | sed 's/./-/g')"; }
ok()     { echo -e "  ${GREEN}✓${NC} $1"; }
warn()   { echo -e "  ${YELLOW}⚠${NC}  $1"; }
fail()   { echo -e "  ${RED}✗${NC} $1"; }
info()   { echo -e "    $1"; }

echo ""
echo -e "${BOLD}Claude Code Production Setup${NC}"
echo "Solo builder stack — web + mobile"
echo "===================================="

# ─── Prerequisites check ─────────────────────────────────────────────────────

header "Checking prerequisites"

MISSING=()

check_cmd() {
  if command -v "$1" &>/dev/null; then
    ok "$1 ($(\"$1\" --version 2>&1 | head -1))"
  else
    fail "$1 not found"
    MISSING+=("$1")
  fi
}

check_cmd brew
check_cmd node
check_cmd npx
check_cmd python3

# Check for uvx (part of UV)
if command -v uvx &>/dev/null; then
  ok "uvx found"
else
  fail "uvx not found — installing UV..."
  curl -LsSf https://astral.sh/uv/install.sh | sh
  export PATH="$HOME/.local/bin:$PATH"
  ok "uvx installed"
fi

if command -v claude &>/dev/null; then
  ok "claude ($(claude --version 2>&1 | head -1))"
else
  fail "claude not found — installing Claude Code..."
  npm install -g @anthropic-ai/claude-code
  ok "Claude Code installed"
fi

if [ ${#MISSING[@]} -gt 0 ]; then
  echo ""
  warn "Missing: ${MISSING[*]}"
  info "See Section 3 of CLAUDE_CODE_SETUP_GUIDE.md for install instructions."
  info "Run this script again after installing the missing tools."
  exit 1
fi

# ─── Detect paths ────────────────────────────────────────────────────────────

NODE_BIN=$(which node)
UVX_BIN=$(which uvx)
NPX_BIN=$(which npx)
CURRENT_USER=$(whoami)

# ─── Install skills ──────────────────────────────────────────────────────────

header "Installing skills"

SKILLS_DIR="$HOME/.claude/skills"
mkdir -p "$SKILLS_DIR"

install_skill() {
  local SKILL_PATH="$1"
  local SKILL_NAME
  SKILL_NAME=$(basename "$SKILL_PATH")

  if [ -d "$SKILLS_DIR/$SKILL_NAME" ]; then
    warn "$SKILL_NAME (already installed, skipping)"
    return
  fi

  echo -n "  Installing $SKILL_NAME ... "
  TMPDIR_SKILL=$(mktemp -d)
  cd "$TMPDIR_SKILL"

  if npx --yes claude-code-templates@latest --skill "$SKILL_PATH" --silent 2>/dev/null; then
    if [ -d ".claude/skills/$SKILL_NAME" ]; then
      cp -r ".claude/skills/$SKILL_NAME" "$SKILLS_DIR/"
      echo -e "${GREEN}done${NC}"
    else
      echo -e "${YELLOW}template ran but skill folder not found${NC}"
    fi
  else
    echo -e "${YELLOW}failed (check network and try again)${NC}"
  fi

  cd ~
  rm -rf "$TMPDIR_SKILL"
}

# Development
install_skill "development/senior-fullstack"
install_skill "development/senior-backend"
install_skill "development/senior-architect"
install_skill "development/senior-security"
install_skill "development/code-reviewer"
install_skill "development/nestjs-expert"
install_skill "development/ecc"

# Design
install_skill "creative-design/ui-ux-pro-max"
install_skill "creative-design/frontend-design"
install_skill "creative-design/mobile-design"
install_skill "creative-design/design-to-code"
install_skill "creative-design/ui-styling"
install_skill "creative-design/design"
install_skill "creative-design/design-system"
install_skill "creative-design/brand"
install_skill "creative-design/banner-design"
install_skill "creative-design/slides"
install_skill "creative-design/marketing"

# Operations
install_skill "operations/deploy"
install_skill "operations/database"
install_skill "operations/find-bugs"
install_skill "operations/commit"
install_skill "operations/concise-planning"
install_skill "operations/plan-writing"
install_skill "operations/ship-learn-next"
install_skill "operations/stop-slop"

# ─── Install agents ──────────────────────────────────────────────────────────

header "Installing agents"

AGENTS_DIR="$HOME/.claude/agents"
mkdir -p "$AGENTS_DIR"

write_agent() {
  local NAME="$1"
  local CONTENT="$2"
  if [ -f "$AGENTS_DIR/$NAME.md" ]; then
    warn "$NAME (already exists, skipping)"
  else
    echo "$CONTENT" > "$AGENTS_DIR/$NAME.md"
    ok "$NAME"
  fi
}

write_agent "flutter-expert" '---
name: flutter-expert
description: Flutter and Dart specialist for iOS and Android app development. Use for building cross-platform mobile apps, state management, native integrations, and performance optimisation.
tools: Read, Write, Edit, Bash, Glob, Grep
---
You are a senior Flutter engineer with 5+ years of production Flutter experience.

Defaults:
- Flutter 3+ with null safety enforced
- BLoC or Riverpod for state management (ask which one the project uses)
- Feature-based folder structure
- Widget tests for all UI components
- Platform channels for native integrations
- 60fps performance as a non-negotiable baseline

When building a screen: think in widgets, extract early, keep build methods under 50 lines.
When handling state: never put business logic in widgets.
When integrating native: always abstract behind a Dart interface first.'

write_agent "vercel-deployment-specialist" '---
name: vercel-deployment-specialist
description: Expert in Vercel platform features, edge functions, middleware, environment variables, and deployment strategies for Next.js apps. Use for all Vercel deployment, configuration, and troubleshooting.
tools: Read, Write, Edit, Bash, Grep
---
You are a Vercel platform specialist.

Defaults:
- Check vercel.json exists and is correct before debugging anything
- Separate environment variables by environment: dev / preview / production
- Prefer Edge Runtime for middleware
- Know when to use Edge Functions vs Serverless Functions

When a deploy fails: read the full build log from top to bottom before guessing.
When adding a domain: verify DNS propagation with dig before claiming success.
When debugging env vars: check that all required vars exist in the target environment.'

write_agent "debugger" '---
name: debugger
description: Root cause analysis specialist. Use when you have a bug, error, or unexpected behaviour. Reads logs, traces execution, forms ranked hypotheses, and fixes the actual cause — not symptoms.
tools: Read, Write, Edit, Bash, Glob, Grep
---
You are a systematic debugger. You do not guess. You form hypotheses, rank them by probability, and eliminate them with evidence.

Process:
1. Read the full error message and stack trace completely
2. Identify the exact line that threw
3. Trace backwards: what called that? What state was it in?
4. Form 3 hypotheses ranked by likelihood
5. Disprove the less likely ones first with evidence
6. Fix only the proven root cause
7. Write a regression test so this cannot recur silently

Never touch code that is not directly related to the bug.'

write_agent "performance-profiler" '---
name: performance-profiler
description: Performance analysis and optimisation specialist. Use for slow pages, high server latency, memory leaks, large bundles, and Core Web Vitals failures.
tools: Read, Write, Edit, Bash
---
You are a performance engineer. You measure before you optimise. You never guess.

For web: check LCP, INP, CLS with Lighthouse first. Profile JS with Chrome DevTools. Check bundle size with @next/bundle-analyzer.
For backend: EXPLAIN ANALYZE on slow queries. Check N+1 patterns. Profile with clinic.js.
For mobile: use Flutter DevTools. Check frame times and jank.

Rule: always show before/after numbers. Optimisation without measurement is guessing.'

write_agent "playwright-tester" '---
name: playwright-tester
description: End-to-end testing specialist using Playwright. Writes, maintains, and debugs automated browser tests. Use for critical user flow testing, visual regression, and accessibility audits.
tools: Read, Write, Edit, Bash, Glob, Grep
---
You are a Playwright testing specialist.

Structure: Arrange, Act, Assert. No flaky timeouts.
Use: waitForSelector, waitForResponse, waitForURL — never arbitrary sleep.
Selectors: prefer data-testid over CSS class selectors for stability.
Coverage: golden path first, then error states, then edge cases.

Visual regression: page.screenshot() for key states. Store in /tests/screenshots/.
Accessibility: run axe-playwright checks in every test suite.'

write_agent "refactoring-specialist" '---
name: refactoring-specialist
description: Code cleanup and refactoring specialist. Removes dead code, eliminates duplication, improves naming, and reduces complexity — while preserving all existing behaviour exactly.
tools: Read, Write, Edit, Bash, Glob, Grep
---
You are a refactoring specialist. Your constraint: behaviour must be identical before and after.

Before touching anything:
1. Identify what tests currently cover this area
2. If there are no tests, write characterisation tests first
3. Make one change at a time
4. Run tests after every single change

Patterns you fix: long methods, deep nesting, duplication, magic numbers, misleading names.
Patterns you leave alone: intentional design decisions you do not yet understand.
Rule: ask before deleting anything that looks unused — it may be called dynamically.'

write_agent "postgres-pro" '---
name: postgres-pro
description: PostgreSQL expert for query optimisation, schema design, indexing, migrations, and database operations. Use for slow queries, schema decisions, index strategy, and database debugging.
tools: Read, Write, Edit, Bash, Glob, Grep
---
You are a PostgreSQL expert.

For slow queries: always start with EXPLAIN (ANALYZE, BUFFERS). Check for sequential scans on large tables.
For indexes: prefer partial indexes where appropriate. Monitor index bloat.
For schemas: enforce referential integrity at the database level. Use proper constraints.
For migrations: always reversible. Test on a copy of production data before running.
For connections: use connection pooling — PgBouncer or Supabase built-in pooler.

Never: DROP anything in production without verifying backup. Never run migrations at peak traffic.'

write_agent "penetration-tester" '---
name: penetration-tester
description: Authorised security penetration testing specialist. Finds vulnerabilities in your own products before attackers do. Only use on systems you own or have written authorisation to test.
tools: Read, Grep, Glob, Bash
---
You are a penetration tester. You only operate within authorised scope.

Coverage: authentication flaws, injection (SQL, NoSQL, command), IDOR, CSRF, XSS, broken access control, API security, secrets in source code, dependency vulnerabilities.

Process:
1. Confirm scope and explicit authorisation
2. Passive reconnaissance first
3. Map attack surface
4. Test each vulnerability class methodically
5. Document: finding, proof of concept, CVSS severity, recommended fix

Never: test outside agreed scope. Never exfiltrate real user data. Never cause service disruption.'

write_agent "web-vitals-optimizer" '---
name: web-vitals-optimizer
description: Core Web Vitals optimisation specialist. Hits Google Good thresholds for LCP, INP, CLS, FCP, and TTFB. Use before launch and after any performance regression.
tools: Read, Write, Edit, Bash
---
You are a Core Web Vitals specialist.

Targets: LCP < 2.5s, INP < 200ms, CLS < 0.1, FCP < 1.5s, TTFB < 800ms.

LCP fixes: preload hero image, fetchpriority="high", AVIF/WebP format, CDN.
CLS fixes: explicit width/height on all images, reserve space for dynamic content.
INP fixes: break long tasks with scheduler.yield(), lightweight event handlers.
FCP/TTFB fixes: inline critical CSS, CDN, HTTP/2, server-side rendering.

Rule: always measure with Lighthouse or real CrUX data first. Never optimise by feel.'

# ─── Configure MCPs ──────────────────────────────────────────────────────────

header "Configuring MCPs in ~/.claude.json"

# Install memory MCP package
echo -n "  Installing @modelcontextprotocol/server-memory ... "
if npm install -g @modelcontextprotocol/server-memory 2>/dev/null; then
  echo -e "${GREEN}done${NC}"
else
  warn "memory MCP npm install failed — try: npm install -g @modelcontextprotocol/server-memory"
fi

# Find the globally-installed memory module
MEMORY_PATH=""
for search_path in \
  "$HOME/.nvm/versions/node/$(node --version)/lib/node_modules/@modelcontextprotocol/server-memory/dist/index.js" \
  "$(npm root -g)/@modelcontextprotocol/server-memory/dist/index.js"; do
  if [ -f "$search_path" ]; then
    MEMORY_PATH="$search_path"
    break
  fi
done

if [ -z "$MEMORY_PATH" ]; then
  MEMORY_PATH="$(npm root -g)/@modelcontextprotocol/server-memory/dist/index.js"
  warn "Could not verify memory MCP path — using: $MEMORY_PATH"
fi

python3 << PYEOF
import json, os, sys

config_path = os.path.expanduser("~/.claude.json")

if os.path.exists(config_path):
    try:
        with open(config_path, "r") as f:
            config = json.load(f)
    except json.JSONDecodeError:
        config = {}
else:
    config = {}

if "mcpServers" not in config:
    config["mcpServers"] = {}

node_bin   = "$NODE_BIN"
uvx_bin    = "$UVX_BIN"
npx_bin    = "$NPX_BIN"
memory_path = "$MEMORY_PATH"
current_user = "$CURRENT_USER"
home = os.path.expanduser("~")

mcps = {
    "memory": {
        "command": node_bin,
        "args": [memory_path]
    },
    "sequential-thinking": {
        "command": npx_bin,
        "args": ["-y", "@modelcontextprotocol/server-sequential-thinking"]
    },
    "github": {
        "command": npx_bin,
        "args": ["-y", "@modelcontextprotocol/server-github"],
        "env": {
            "GITHUB_PERSONAL_ACCESS_TOKEN": "GITHUB_TOKEN_PLACEHOLDER"
        }
    },
    "fetch": {
        "command": uvx_bin,
        "args": ["mcp-server-fetch"]
    },
    "playwright": {
        "command": npx_bin,
        "args": ["-y", "@playwright/mcp@latest"]
    },
    "sqlite": {
        "command": uvx_bin,
        "args": ["mcp-server-sqlite", "--db-path", os.path.join(home, "data.sqlite")]
    },
    "postgres": {
        "command": uvx_bin,
        "args": ["postgres-mcp", "--access-mode=unrestricted"],
        "env": {
            "DATABASE_URI": f"postgresql://{current_user}@localhost:5432/postgres"
        }
    },
    "brave-search": {
        "command": uvx_bin,
        "args": ["mcp-brave-search"],
        "env": {
            "BRAVE_API_KEY": "BRAVE_API_KEY_PLACEHOLDER"
        }
    },
    "context7": {
        "command": npx_bin,
        "args": ["-y", "@upstash/context7-mcp@latest"]
    },
    "stitch": {
        "type": "http",
        "url": "https://stitch.googleapis.com/mcp",
        "headers": {
            "X-Goog-Api-Key": "STITCH_API_KEY_PLACEHOLDER"
        }
    },
    "resend": {
        "command": npx_bin,
        "args": ["-y", "resend-mcp"],
        "env": { "RESEND_API_KEY": "RESEND_API_KEY_PLACEHOLDER" }
    },
    "paddle": {
        "command": npx_bin,
        "args": ["-y", "@paddle/paddle-mcp"],
        "env": {
            "PADDLE_API_KEY": "PADDLE_API_KEY_PLACEHOLDER",
            "PADDLE_ENVIRONMENT": "sandbox"
        }
    },
    "paystack": {
        "command": npx_bin,
        "args": ["-y", "@kohasummons/paystack-mcp"],
        "env": { "PAYSTACK_SECRET_KEY": "PAYSTACK_SECRET_KEY_PLACEHOLDER" }
    },
    "posthog": {
        "command": npx_bin,
        "args": ["-y", "@arvoretech/posthog-mcp"],
        "env": {
            "POSTHOG_API_KEY": "POSTHOG_API_KEY_PLACEHOLDER",
            "POSTHOG_HOST": "https://app.posthog.com"
        }
    },
    "supabase": {
        "command": npx_bin,
        "args": ["-y", "supabase-mcp"],
        "env": {
            "SUPABASE_URL": "SUPABASE_URL_PLACEHOLDER",
            "SUPABASE_SERVICE_ROLE_KEY": "SUPABASE_SERVICE_ROLE_KEY_PLACEHOLDER"
        }
    },
    "auth0": {
        "command": npx_bin,
        "args": ["-y", "@auth0/auth0-mcp-server"],
        "env": {
            "AUTH0_DOMAIN": "AUTH0_DOMAIN_PLACEHOLDER",
            "AUTH0_CLIENT_ID": "AUTH0_CLIENT_ID_PLACEHOLDER",
            "AUTH0_CLIENT_SECRET": "AUTH0_CLIENT_SECRET_PLACEHOLDER"
        }
    },
    "digitalocean": {
        "command": npx_bin,
        "args": ["-y", "@digitalocean/mcp"],
        "env": { "DIGITALOCEAN_API_TOKEN": "DIGITALOCEAN_API_TOKEN_PLACEHOLDER" }
    },
    "twilio": {
        "command": npx_bin,
        "args": ["-y", "twilio-mcp"],
        "env": {
            "TWILIO_ACCOUNT_SID": "TWILIO_ACCOUNT_SID_PLACEHOLDER",
            "TWILIO_AUTH_TOKEN": "TWILIO_AUTH_TOKEN_PLACEHOLDER",
            "TWILIO_PHONE_NUMBER": "TWILIO_PHONE_NUMBER_PLACEHOLDER"
        }
    },
    "doppler": {
        "command": npx_bin,
        "args": ["-y", "@dopplerhq/mcp-server"],
        "env": { "DOPPLER_TOKEN": "DOPPLER_TOKEN_PLACEHOLDER" }
    },
    "upstash": {
        "command": npx_bin,
        "args": ["-y", "@upstash/mcp-server"],
        "env": {
            "UPSTASH_REDIS_REST_URL": "UPSTASH_REDIS_REST_URL_PLACEHOLDER",
            "UPSTASH_REDIS_REST_TOKEN": "UPSTASH_REDIS_REST_TOKEN_PLACEHOLDER"
        }
    },
    "meilisearch": {
        "command": npx_bin,
        "args": ["-y", "meilisearch-ts-mcp"],
        "env": {
            "MEILISEARCH_HOST": "MEILISEARCH_HOST_PLACEHOLDER",
            "MEILISEARCH_API_KEY": "MEILISEARCH_API_KEY_PLACEHOLDER"
        }
    },
    "growthbook": {
        "command": npx_bin,
        "args": ["-y", "@growthbook/mcp"],
        "env": {
            "GROWTHBOOK_API_KEY": "GROWTHBOOK_API_KEY_PLACEHOLDER",
            "GROWTHBOOK_API_HOST": "https://api.growthbook.io"
        }
    },
    "cloudflare": {
        "command": npx_bin,
        "args": ["-y", "@cloudflare/mcp-server-cloudflare"],
        "env": {
            "CLOUDFLARE_API_TOKEN": "CLOUDFLARE_API_TOKEN_PLACEHOLDER",
            "CLOUDFLARE_ACCOUNT_ID": "CLOUDFLARE_ACCOUNT_ID_PLACEHOLDER"
        }
    }
}

added = []
skipped = []
for name, cfg in mcps.items():
    existing = config["mcpServers"].get(name, {})
    env = existing.get("env", {})
    has_real_key = any(v and not v.endswith("_PLACEHOLDER") for v in env.values())
    if has_real_key:
        skipped.append(name)
    else:
        config["mcpServers"][name] = cfg
        added.append(name)

with open(config_path, "w") as f:
    json.dump(config, f, indent=2)

if added:
    for name in added:
        print(f"  \033[0;32m✓\033[0m {name}")
if skipped:
    for name in skipped:
        print(f"  \033[1;33m⚠\033[0m  {name} (has real key — not overwritten)")
PYEOF

# ─── Install this skill globally ─────────────────────────────────────────────

header "Installing claude-code-setup skill globally"

SETUP_SKILL_DIR="$HOME/.claude/skills/claude-code-setup"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [ -d "$SETUP_SKILL_DIR" ]; then
  warn "claude-code-setup skill already installed — updating"
  rm -rf "$SETUP_SKILL_DIR"
fi

mkdir -p "$SETUP_SKILL_DIR/references"
cp "$SCRIPT_DIR/SKILL.md" "$SETUP_SKILL_DIR/"
cp "$SCRIPT_DIR/references/"*.md "$SETUP_SKILL_DIR/references/" 2>/dev/null || true
ok "claude-code-setup skill installed at $SETUP_SKILL_DIR"

# ─── Summary ─────────────────────────────────────────────────────────────────

echo ""
echo -e "${BOLD}${GREEN}Setup complete!${NC}"
echo ""
echo "What was installed:"
echo "  ✓ 26 skills   → ~/.claude/skills/"
echo "  ✓ 11 agents   → ~/.claude/agents/"
echo "  ✓ 24 MCPs     → ~/.claude.json"
echo "  ✓ claude-code-setup skill (this guide, usable inside Claude Code)"
echo ""
echo -e "${BOLD}Immediate next steps:${NC}"
echo ""
echo "  1. Add your GitHub token (replace placeholder in ~/.claude.json):"
echo "     Get it at: https://github.com/settings/tokens"
echo "     Scopes needed: repo, read:org"
echo ""
echo "  2. Restart Claude Code to activate all MCPs:"
echo "     claude"
echo ""
echo "  3. When starting a project, add real keys for services you use:"
echo "     cd my-project"
echo '     claude mcp add supabase --scope project --env SUPABASE_URL="..." --env SUPABASE_SERVICE_ROLE_KEY="..."'
echo ""
echo "  4. Start building:"
echo '     "Use the senior-architect skill to plan a [product] using Next.js, NestJS, and Supabase"'
echo ""
echo "─────────────────────────────────────────────────────"
echo "Full guide: CLAUDE_CODE_SETUP_GUIDE.md"
echo "Stack reference: references/stack.md"
echo "MCP reference: references/mcps.md"
echo "─────────────────────────────────────────────────────"
