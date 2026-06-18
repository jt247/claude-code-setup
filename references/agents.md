# Agents Reference

All 11 agents installed by this setup. Activate with: `"Use the [agent-name] agent to..."` or `"Run the [agent-name] agent on..."`.

## Agent vs Skill: What's the Difference?

A **skill** adds knowledge — Claude becomes an expert in that domain.  
An **agent** changes behaviour — Claude adopts a specific persona, methodology, and set of constraints for a task.

Use a skill when you want expertise. Use an agent when you want a specific type of thinking applied to a specific job.

---

## All 11 Agents

### `flutter-expert`
**What it does:** Builds Flutter apps for iOS and Android with production-quality patterns.

**Defaults:** BLoC or Riverpod for state, feature-based folder structure, 60fps performance baseline, widget tests for all UI.

**Use it for:**
- Building any mobile screen or feature
- Implementing native integrations (camera, biometrics, push notifications)
- State management architecture decisions
- Performance optimisation on mobile

```
"Use the flutter-expert agent to build a login screen with
email/password and Google Sign-In. Use Riverpod for state."
```

---

### `vercel-deployment-specialist`
**What it does:** Deploys and configures Next.js apps on Vercel.

**Defaults:** Checks vercel.json first, separates env vars by environment (dev/preview/prod), understands Edge vs Serverless functions.

**Use it for:**
- First deployment of a Next.js app
- Configuring custom domains
- Environment variable management
- Debugging failed deployments

```
"Use the vercel-deployment-specialist agent to deploy this app.
Set up production env vars and connect my custom domain."
```

---

### `debugger`
**What it does:** Systematic root cause analysis — forms ranked hypotheses, eliminates them with evidence, fixes only the proven cause.

**Methodology:** Read full error → find exact line → trace backwards → 3 ranked hypotheses → eliminate → fix → regression test.

**Use it for:**
- Production errors you can't reproduce
- Intermittent bugs
- Stack traces you don't understand
- Anything you've already tried to fix and failed

```
"Use the debugger agent. Error: [paste error and stack trace].
This only happens in production. Figure out what's wrong."
```

---

### `performance-profiler`
**What it does:** Measures before optimising. Identifies real bottlenecks with data.

**Tools used:** Lighthouse, Chrome DevTools, EXPLAIN ANALYZE (SQL), bundle analyzers.

**Use it for:**
- Slow page loads
- High server latency
- Large JavaScript bundles
- Memory leaks

```
"Use the performance-profiler agent on this page.
LCP is 4.2 seconds and I don't know why."
```

---

### `playwright-tester`
**What it does:** Writes and runs automated browser tests. No flaky timeouts. Deterministic waits. Tests that actually tell you when things break.

**Approach:** Arrange-Act-Assert. `data-testid` attributes over CSS selectors. `waitForSelector` not `sleep`.

**Use it for:**
- Writing E2E tests for critical user flows
- Visual regression testing
- Accessibility audits
- Testing before a production deploy

```
"Use the playwright-tester agent to write E2E tests for the
checkout flow: add to cart → payment → confirmation."
```

---

### `refactoring-specialist`
**What it does:** Cleans up messy code without changing what it does. Writes characterisation tests first, then makes one change at a time.

**Approach:** Understand before touching. Test before changing. One refactoring at a time. Never delete without checking usage.

**Use it for:**
- Code that works but is hard to understand
- Duplicate logic spread across files
- Functions that have grown too long
- Preparing a messy area for new features

```
"Use the refactoring-specialist agent to clean up this file.
It works but it's 400 lines and hard to follow."
```

---

### `postgres-pro`
**What it does:** Deep PostgreSQL expertise — query optimisation, schema design, indexing strategy, migration planning.

**Rules it lives by:** EXPLAIN ANALYZE before optimising. Never DROP in prod without backup verification. Never run migrations at peak hours.

**Use it for:**
- Slow database queries
- Schema design decisions
- Index strategy
- Migration planning for large tables
- Connection pooling setup

```
"Use the postgres-pro agent. This query takes 3 seconds.
Here's the schema and the query: [paste both]"
```

---

### `penetration-tester`
**What it does:** Finds security vulnerabilities in your own products before attackers do.

**Covers:** Auth flaws, SQL/command injection, IDOR, CSRF, XSS, broken access control, secrets in code, API security, dependency vulnerabilities.

> **Important:** Only use this on systems you own or have written authorisation to test.

**Use it for:**
- Security review before a public launch
- Testing auth flows you've just built
- Checking for common API vulnerabilities
- Pre-audit hardening

```
"Use the penetration-tester agent to review my auth flow.
I own this project and authorise this test.
Here's the relevant code: [paste code]"
```

---

### `web-vitals-optimizer`
**What it does:** Hits Google's "Good" thresholds for Core Web Vitals — the metrics that affect your SEO ranking and user experience.

**Targets:** LCP < 2.5s, INP < 200ms, CLS < 0.1, FCP < 1.5s.

**Use it for:**
- Before any public launch
- After a performance regression
- When Google Search Console flags poor CWV
- When your site feels slow but you don't know why

```
"Use the web-vitals-optimizer agent on this Next.js app.
Lighthouse shows LCP 3.8s and CLS 0.18. Fix both."
```

---

### `debugger` + `postgres-pro` combo
Some issues need both. When you have a slow API endpoint that's hitting the database:

```
"Use the debugger agent to trace why this API endpoint takes 2 seconds,
then use the postgres-pro agent to optimise whatever query it finds."
```

---

## Agent Availability

All agents are installed globally at `~/.claude/agents/` and available in every project automatically. No activation needed beyond mentioning them by name.
