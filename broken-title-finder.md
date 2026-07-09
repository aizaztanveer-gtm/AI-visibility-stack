---
name: broken-title-finder
description: Crawl every page on a site and find every broken, empty, duplicate, too-long or too-short title tag, meta description and H1 - then write the exact replacement text for each. Use for any site-wide on-page SEO audit. Output is a fix list, not a score.
---

# Broken Title Finder (Full-Site On-Page Auditor)

Crawls the full sitemap, classifies every title/meta/H1 against concrete rules, and delivers paste-ready replacement values. Reports ONLY what needs fixing - never pads the report with what's already fine.

## Context gathering (BEFORE crawling)

### How to interview the user
- Only the domain is needed to start. Crawl FIRST, then interview with findings in hand - questions about keywords and tone land better when the user sees "you have 40 pages with empty titles".
- When writing replacements, calibrate voice: ask for 2-3 pages whose titles/descriptions the user likes, and mirror them.

### Questions to ask
1. **Domain (and any subdomains/locales in scope)?**
2. **Brand suffix convention?** ("| BrandName" at the end? Does the CMS template append it automatically? - critical: if the template appends it, replacement values must EXCLUDE it or titles double up.)
3. **Priority keywords per page type** (homepage, product, pricing, blog). Why: replacements should lead with keywords, not brand. Fallback: derive from page content + ask user to confirm the primary term per key page.
4. **Pages to exclude** (legal, gated, staging paths, parameter URLs).
5. **Numbers/claims used in metas** (customer counts, stats): confirm the currently-approved figures so replacements don't publish stale numbers.

### Documents to request
- Keyword research file (maps terms to pages).
- Brand/messaging guide (tone for descriptions).

### Connections required
| Connection | Used for | Required? |
|---|---|---|
| Domain (public) | Crawl | Yes |
| Sitemap URL if non-standard | Page discovery | Helpful |

### How to connect (pick what matches your setup)
- **Built-in connectors (claude.ai / Claude desktop)**: if your data source has a native connector or MCP server (HubSpot, Notion, Google Drive, some CMSs and analytics tools), connect it in Settings > Connectors and this skill can read it directly. No Claude Code setup needed for read-only runs.
- **Claude Code + API key**: needed when the skill must crawl a site at scale, call platform APIs (CMS write-back, Search Console, PageSpeed) or run scripts. Keep keys in environment variables or a local key file; never paste them into shared chats.
- **No connection at all**: every skill runs in degraded mode on manual inputs (CSV exports, screenshots, pasted content). The skill will state exactly what quality is lost so you can decide.
- **CMS-agnostic**: where a CMS is involved, the skill first discovers YOUR platform's structure (Webflow, WordPress, Contentful, HubSpot CMS, Framer, custom) and adapts its method to it. If no API access exists, it produces a hand-off file a human can apply instead.

**Minimum to start:** just your domain.

## Method
1. Fetch sitemap(s); crawl every URL (throttled, real user-agent); extract title, meta description, all H1s from rendered-or-raw HTML (note if JS-rendering hides them).
2. Classify against rules:
   - Title: missing/empty; brand-only (e.g. "| Brand"); under ~25 chars bare; over ~65 chars; duplicated suffix ("| Brand | Brand"); duplicate across pages; description-text-as-title.
   - Meta description: missing tag; empty content; over ~160 chars (truncates); under ~70 chars (thin/placeholder); duplicate across pages; wrong content (e.g. same meta on different-purpose pages).
   - H1: zero; multiple; under ~15 chars (thin one-worders); duplicates across pages.
3. Write exact replacements for every flagged item: titles keyword-first with brand at the end (respecting the template-suffix answer), <=60 chars; metas 120-158 chars, entity-first, one concrete fact where approved.
4. Validate every replacement programmatically (length limits, no banned characters, no duplicate values introduced).
5. Group output by fix pattern (e.g. "38 blog posts with empty CMS SEO fields") so the implementer works in batches, with exact CMS field locations if the platform is known.

## Output
- Fix-list document: only problem pages, grouped by issue type, each with current value, replacement value, and where to paste it.
- Summary counts by severity (critical: empty/broken; medium: too long/short; low: style).
- Machine-readable CSV of url, field, current, replacement (feeds the-autofixer skill).

## Rules
- Never list pages that are fine. Fix list only.
- Every replacement validated <=60 (title) / <=160 (meta) before delivery.
- If the CMS template appends the brand suffix, replacements exclude it - verify by checking one live page's pattern.
- Current-state claims come from the live crawl, not assumption; include crawl date.
