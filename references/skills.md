# Skills Reference

All 26 skills installed by this setup. Activate any skill by saying `"Use the [skill-name] skill"` in your message.

## Development Skills

| Skill | What it makes Claude do | Best used when... |
|-------|------------------------|------------------|
| `senior-fullstack` | Thinks across the entire stack — React, Next.js, Node, TypeScript, APIs, databases — as a systems thinker, not a file editor | Building any feature that touches both frontend and backend |
| `senior-backend` | NestJS, REST/GraphQL APIs, auth, queues, database design, performance — production backend thinking | Designing or building your API layer |
| `senior-architect` | Designs the right system before a line of code is written — patterns, trade-offs, scalability, data models | Starting a new product or a major new feature |
| `senior-security` | Spots vulnerabilities, writes secure code, enforces OWASP standards — thinks like an attacker | Before any code touches auth, payments, or user data |
| `nestjs-expert` | Deep NestJS patterns — modules, guards, interceptors, pipes, decorators, custom providers | When building any NestJS service |
| `code-reviewer` | Reviews like a senior engineer — correctness, security, performance, naming, test coverage | After writing any significant code |
| `ecc` | Applies the full ECC ruleset — coding style, testing, performance, security, git workflow | When you want maximum engineering rigour on a project |

## Design Skills

| Skill | What it makes Claude do | Best used when... |
|-------|------------------------|------------------|
| `ui-ux-pro-max` | Opinionated, production-quality UI decisions — hierarchy, motion, interaction design, component thinking | When designing any user-facing screen |
| `frontend-design` | Translates designs into real, accessible, well-structured code | When implementing a Stitch or Figma design |
| `design-to-code` | Takes a visual design (screenshot, Figma export, description) and produces working code that matches it | After designing in Stitch — first thing you do |
| `mobile-design` | iOS and Android design patterns, native UX standards, gesture conventions | When designing Flutter screens |
| `ui-styling` | CSS, Tailwind, animations, transitions — the craft of making things look exactly right | When you need precise visual polish |
| `design` | Visual design thinking — composition, colour, typography, layout | When thinking through a design direction |
| `design-system` | Component libraries, design tokens, consistent patterns at scale | When building a reusable UI foundation |
| `brand` | Brand identity — voice, visual language, consistency | When establishing or enforcing brand standards |

## Creative & Marketing Skills

| Skill | What it makes Claude do | Best used when... |
|-------|------------------------|------------------|
| `banner-design` | Creates banner and ad creative direction | When making marketing visuals |
| `slides` | Structures and designs presentation decks | When you need to pitch or present |
| `marketing` | Marketing strategy, copywriting, campaign planning, positioning | When planning a launch or writing copy |

## Operations Skills

| Skill | What it makes Claude do | Best used when... |
|-------|------------------------|------------------|
| `deploy` | Railway deployment patterns — services, databases, variables, domains | When deploying to Railway |
| `database` | Database design, migrations, indexing, and operations on Railway | When working with your production database |
| `find-bugs` | Sentry-integrated debugging — reads real error data and traces root causes | When tracking down production bugs |
| `commit` | Sentry release tracking — links commits to Sentry releases for proper error attribution | When setting up your CI/CD → Sentry pipeline |
| `concise-planning` | Rapid, focused planning — no fluff, just what needs to be decided | When you need a quick plan without overthinking |
| `plan-writing` | Structured planning documents — PRDs, architecture docs, task lists | When starting a feature or project formally |
| `ship-learn-next` | Iterative shipping mindset — what to build, how to validate, what to learn | When deciding what to build next |
| `stop-slop` | Eliminates generic, template-looking output — enforces intentional, specific design and code | When reviewing AI-generated output for quality |

## How to Use Multiple Skills Together

You can chain skills in one message:

```
"Use the senior-architect skill to design the auth system,
then use the senior-security skill to review the design for vulnerabilities."
```

Or set a skill as the default for a session:

```
"For this entire conversation, apply the senior-fullstack skill to everything."
```
