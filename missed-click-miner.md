---
name: missed-click-miner
description: Find the queries where your site already ranks but nobody clicks, and rewrite titles/descriptions to capture that traffic. The fastest SEO win that exists - no new content, no link building. Use when Search Console access is available and traffic growth is wanted this quarter, not next year.
---

# Missed Click Miner (CTR Quick Wins)

Mines Search Console for high-impression, low-CTR queries where the ranking already exists but the snippet loses the click - then rewrites the snippet. This is bought-and-paid-for visibility being wasted; fixing it is the highest ROI-per-hour action in SEO.

## Context gathering (BEFORE mining)

### How to interview the user
- Access first: confirm Search Console access before anything else (API credentials or an export). Without it, this skill cannot run honestly - say so rather than substituting made-up "estimated" data.
- After mining, review the top opportunities WITH the user before rewriting: they know which queries are actually valuable to the business and which are noise.

### Questions to ask
1. **Search Console access**: API (preferred - repeatable, full data) or a CSV export of the last 3-6 months of query data (workable fallback)?
2. **Brand terms to separate** (brand and product names, common misspellings). Why: brand queries have inflated CTR and pollute the analysis; they're analysed separately.
3. **Which conversions matter?** (demo pages, pricing, signup). Why: a quick win on a converting page outranks a bigger win on a low-value page.
4. **Any pages you're NOT allowed to retitle?** (legal, brand campaigns in flight).
5. **Approved claims/numbers for snippets** - rewrites often add a concrete hook; confirm what may be published.

### Documents to request
- Keyword-to-page mapping if one exists.
- Brand/messaging guide for snippet tone.

### Connections required
| Connection | Used for | Required? |
|---|---|---|
| Search Console API or export | The entire analysis | Yes |
| Analytics (GA4 etc.) | Weighting by conversion value | Optional |

### How to connect (pick what matches your setup)
- **Built-in connectors (claude.ai / Claude desktop)**: if your data source has a native connector or MCP server (HubSpot, Notion, Google Drive, some CMSs and analytics tools), connect it in Settings > Connectors and this skill can read it directly. No Claude Code setup needed for read-only runs.
- **Claude Code + API key**: needed when the skill must crawl a site at scale, call platform APIs (CMS write-back, Search Console, PageSpeed) or run scripts. Keep keys in environment variables or a local key file; never paste them into shared chats.
- **No connection at all**: every skill runs in degraded mode on manual inputs (CSV exports, screenshots, pasted content). The skill will state exactly what quality is lost so you can decide.
- **CMS-agnostic**: where a CMS is involved, the skill first discovers YOUR platform's structure (Webflow, WordPress, Contentful, HubSpot CMS, Framer, custom) and adapts its method to it. If no API access exists, it produces a hand-off file a human can apply instead.

**Minimum to start:** Search Console access (API or a CSV export). This skill cannot run without real data, by design.

## Method
1. Pull per-query and per-page data (impressions, clicks, CTR, position) for 3-6 months.
2. Split brand vs non-brand. Benchmark each non-brand query's CTR against expected CTR for its position (position 1 ~25-30%, position 3 ~10%, position 5 ~6%, etc.).
3. Score opportunities: (expected clicks - actual clicks) at current position = wasted clicks/month. Rank by wasted clicks, weighted up for converting pages.
4. Diagnose each top opportunity: fetch the live title/meta, identify why it loses the click (truncated, vague, no number, brand-first, mismatch with query intent, missing year/freshness).
5. Rewrite title + meta per opportunity: front-load the query language, add one concrete hook (number, outcome, year) if approved, respect 60/160 limits.
6. Project impact per fix (wasted clicks x realistic recovery fraction) and in total - conservative numbers, labelled as projections.
7. Set the follow-up: re-measure the same queries 4-6 weeks after publishing; CTR change per query is the cleanest before/after proof in SEO.

## Output
- Ranked quick-win table: query, page, position, impressions, actual vs expected CTR, wasted clicks/month.
- Rewrite pairs (current -> new title/meta) for each, validated for length.
- Projected total monthly click recovery, conservative.
- Re-measurement plan.

## Rules
- Real GSC data only; no estimates dressed as data.
- Brand and non-brand never mixed in one CTR analysis.
- Every rewrite matches actual query intent (read the page; don't promise what it doesn't deliver).
- Projections labelled as projections, with the assumption stated.
