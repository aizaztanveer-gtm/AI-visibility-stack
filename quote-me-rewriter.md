---
name: quote-me-rewriter
description: Score how quotable/citable your pages are for AI engines and rewrite weak passages so ChatGPT, Perplexity and Google AI Overviews lift and cite them. Use when a site has traffic-worthy content that AI engines never cite, or after an AI visibility audit shows competitors getting quoted instead.
---

# Quote-Me Rewriter (Citability Optimizer)

Scores each page's passages for AI-extractability, then rewrites the weak ones answer-first. AI engines quote passages that are self-contained, direct, and evidence-backed; this skill makes pages read that way without losing the brand voice.

## Context gathering (BEFORE rewriting)

### How to interview the user
- Ask for the target URL list FIRST, then read those pages before asking content questions; ask only about what you couldn't infer.
- Voice calibration: ask for 1-2 pages the user considers their best writing. Mirror that voice in rewrites; never impose a generic tone.
- Claims discipline: before rewriting, ask what the company CAN and CANNOT claim. Rewrites that invent stats or promises are worse than weak originals.

### Questions to ask
1. **Which URLs matter most?** (max 20 per run) Why: citability work is per-passage and deep; prioritise pages tied to revenue or category queries. Fallback: pick from sitemap by likely search value and confirm.
2. **What questions should each page be THE answer to?** Why: a passage can only be quotable against a question. Fallback: derive 2-3 questions per page from its H1/content and confirm.
3. **What numbers, statistics, and proof points are you allowed to publish?** Why: passages with concrete numbers get cited far more (documented GEO research finding). Ask for the approved-claims list or a fact sheet.
4. **Tone constraints?** (banned words, formality, British/American English)
5. **Who is the reader?** Why: answer-first for a CFO reads differently than for a developer.

### Documents to request
- **Approved messaging/claims doc or fact sheet** - the highest-value upload; enables evidence-rich rewrites safely.
- Brand/style guide.
- Any existing content that already gets cited by AI (to learn what works for them).

### Connections required
| Connection | Used for | Required? |
|---|---|---|
| URL list or page content | Scoring + rewriting | Yes |
| Fact sheet / claims doc | Evidence insertion | Optional, high value |

### How to connect (pick what matches your setup)
- **Built-in connectors (claude.ai / Claude desktop)**: if your data source has a native connector or MCP server (HubSpot, Notion, Google Drive, some CMSs and analytics tools), connect it in Settings > Connectors and this skill can read it directly. No Claude Code setup needed for read-only runs.
- **Claude Code + API key**: needed when the skill must crawl a site at scale, call platform APIs (CMS write-back, Search Console, PageSpeed) or run scripts. Keep keys in environment variables or a local key file; never paste them into shared chats.
- **No connection at all**: every skill runs in degraded mode on manual inputs (CSV exports, screenshots, pasted content). The skill will state exactly what quality is lost so you can decide.
- **CMS-agnostic**: where a CMS is involved, the skill first discovers YOUR platform's structure (Webflow, WordPress, Contentful, HubSpot CMS, Framer, custom) and adapts its method to it. If no API access exists, it produces a hand-off file a human can apply instead.

**Minimum to start:** 3-5 page URLs. The skill fetches and scores them immediately.

## Method
1. For each page, split content into passages (~40-160 words).
2. Score each passage 0-10 on: direct answer in first sentence; self-containment (understandable with zero surrounding context); concrete evidence (number, named source, example); scannable structure; jargon load.
3. Identify the target question per passage. If a passage answers no question, flag it (candidates for cutting, not rewriting).
4. Rewrite passages scoring under 7, applying documented GEO tactics: lead with the answer, add an allowed statistic or source, keep one idea per passage, name the entity (company/product) explicitly rather than "we/it" where the passage may be quoted standalone.
5. Never invent facts. If a passage needs evidence the user hasn't supplied, insert a bracketed request: [ADD STAT: e.g. % time saved].
6. Deliver as before/after pairs so edits are reviewable, not silently applied.

## Output
- Per-page citability scorecard (passage scores + page average).
- Before/after rewrite table for every weak passage, with the target question noted.
- A short "patterns to adopt" note for the content team (the 3 habits that would lift future content).

## Rules
- Preserve meaning and voice; improve structure and evidence.
- Zero invented statistics, customers, or claims. Bracketed placeholders instead.
- First sentence of every rewritten passage must answer the target question outright.
