---
name: design-md-references
description: Library of 35 reference DESIGN.md design systems (Linear, Vercel, Stripe-style remixes, Claude warm editorial, Apple glass, Figma playful, terminal, cinematic dark, data-dense dashboards) plus prompts and recipes. Use when choosing an aesthetic direction, writing a DESIGN.md, or wanting a concrete palette/type/spacing reference for a website or app UI.
license: MIT (from github.com/rohitg00/awesome-claude-design)
---

# DESIGN.md References

A reference library, not a template to copy. Each file in `references/design-md/` is a complete visual system: theme and mood, color tokens, typography, spacing, components, motion, do/don't rules.

## How to use

1. Pick a family that fits the product's mode and audience (table below). If unsure, read `references/prompts/family-picker.md`.
2. Read one or two DESIGN.md files from that family in full before designing.
3. Adapt, don't clone: keep the structure and the reasoning (one accent per viewport, type scale, rhythm), then choose the project's own palette, fonts and voice. Remixing two systems is encouraged; see `references/design-md/remix/` and `references/prompts/remix-two-brands.md`.
4. When the project needs its own DESIGN.md, write it in the same section format, with the project's own name and tokens.

## Brand boundary

These systems describe real companies. Use them as reference for structure, proportion and mood. Never reproduce a brand's logo, wordmark, name, proprietary typeface files or signature imagery, and never build a page that could pass as that company's own site.

## Families

| Family | Files (`references/design-md/...`) | Fits |
|---|---|---|
| editorial | `editorial/linear.md`, `editorial/vercel.md` | calm SaaS, docs, one sharp accent or none |
| warm | `warm/claude.md`, `warm/mercury.md` | cream canvas, serif headlines, human and considered; good for services, wellness, beauty, fintech that should feel calm |
| glass | `glass/apple.md`, `glass/arc.md` | translucent surfaces, soft gradients, premium consumer |
| playful | `playful/figma.md`, `playful/canva.md`, `playful/toss.md` | multi-color, rounded, friendly consumer apps |
| indie | `indie/granola.md` | warm glass, AI tools with personality |
| data-dense | `data-dense/clickhouse.md`, `datadog.md`, `mongodb.md`, `posthog.md` | dashboards, admin panels, analytics |
| terminal | `terminal/ollama.md`, `opencode.md`, `warp.md` | dev tools, CLI-first, mono type |
| cinematic | `cinematic/runway.md`, `cohere.md`, `nvidia.md`, `minimax.md`, `tavus.md`, `bmw.md`, `ferrari.md`, `lamborghini.md`, `renault.md` | dark, video-led heroes, luxury, AI labs |
| brutalist | `brutalist/the-verge.md` | hard edges, saturated single hue, publishing |
| remix | `remix/linear-x-claude.md`, `mercury-x-linear.md`, `notion-x-duolingo.md`, `stripe-x-a24.md`, `granola-x-criterion.md`, `ollama-x-elevenlabs.md`, `vercel-x-pitchfork.md`, `warp-x-sentry.md` | worked examples of blending two systems |

## Prompts and recipes

- `references/prompts/`: family picker, break the default "AI-slop" look, remix two brands, brand-to-DESIGN.md, audit a live site, three-designer debate.
- `references/recipes/`: landing page in 20 minutes, wireframe to hi-fi, repo to design system, Figma to DESIGN.md, brand extraction, 3D/shader frontier, pitch decks.

Some recipes are written for the Claude Design product; apply the reasoning, and skip steps that depend on that product's UI.
