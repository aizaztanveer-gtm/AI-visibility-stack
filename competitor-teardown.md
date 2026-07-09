---
name: competitor-teardown
description: Systematically analyze how competitors structure their websites, content libraries, navigation and UX patterns - and turn it into adopt/ignore/differentiate verdicts for your site. Use before redesigns, IA changes, or content strategy decisions that need evidence beyond opinion.
---

# Competitor Teardown (Experience Benchmark)

Fetches competitor sites and extracts their navigation structure, content taxonomy, resource-hub UX and conversion patterns into one comparison, ending in concrete verdicts: adopt, ignore, or deliberately differ.

## Context gathering (BEFORE analyzing)

### How to interview the user
- Get the competitor list AND the decision it should inform. A teardown without a pending decision produces trivia; anchor every question to "what are you deciding?"
- Ask what the user already believes competitors do better - the teardown should confirm or refute beliefs, which is far more useful than an unfocused scan.
- Set the differentiation boundary early: "What should NEVER look like the competitors, because it's your identity?"

### Questions to ask
1. **Competitor URLs (3-8).** Mix direct rivals and one best-in-class adjacent player. Why: rivals show category norms; the adjacent leader shows the ceiling.
2. **What decision does this inform?** (nav redesign, resource-hub build, content types, pricing page). Why: focuses which patterns to extract deeply.
3. **What do you suspect they do better?** Why: hypotheses to test.
4. **What's untouchable about your own approach?** Why: marks the differentiate column.
5. **Which pages of theirs matter?** (home, pricing, resources, product). Fallback: teardown the pages relevant to the decision.

### Documents to request
- The user's own current-state material for the decision area (screenshots, sitemap section) - a benchmark is only useful against a baseline.
- Any competitive battle cards (to enrich, not duplicate).

### Connections required
| Connection | Used for | Required? |
|---|---|---|
| Competitor URLs (public) | Direct fetch + analysis | Yes |
| Web search | Filling gaps when a site blocks fetching | Fallback |

### How to connect (pick what matches your setup)
- **Built-in connectors (claude.ai / Claude desktop)**: if your data source has a native connector or MCP server (HubSpot, Notion, Google Drive, some CMSs and analytics tools), connect it in Settings > Connectors and this skill can read it directly. No Claude Code setup needed for read-only runs.
- **Claude Code + API key**: needed when the skill must crawl a site at scale, call platform APIs (CMS write-back, Search Console, PageSpeed) or run scripts. Keep keys in environment variables or a local key file; never paste them into shared chats.
- **No connection at all**: every skill runs in degraded mode on manual inputs (CSV exports, screenshots, pasted content). The skill will state exactly what quality is lost so you can decide.
- **CMS-agnostic**: where a CMS is involved, the skill first discovers YOUR platform's structure (Webflow, WordPress, Contentful, HubSpot CMS, Framer, custom) and adapts its method to it. If no API access exists, it produces a hand-off file a human can apply instead.

**Minimum to start:** 3-8 competitor URLs and the decision you are trying to make.

## Method
1. Fetch each competitor's key pages directly. If a site blocks automated fetching, use search-engine caches/results as fallback and LABEL the source; never guess.
2. Extract per competitor, per decision area:
   - Navigation: top-item count and labels, dropdown grouping, where events/resources/case studies sit.
   - Content library UX: unified hub vs scattered pages, filter axes (type/topic), featured-content pattern, card anatomy (badge, image, date), gating strategy (open vs email-gated).
   - Conversion patterns: primary CTA wording/placement, demo vs trial emphasis, pricing transparency.
3. Build the comparison table and compute pattern frequency ("4 of 6 do X") - frequency is the evidence that turns observation into recommendation.
4. Test the user's hypotheses explicitly: confirmed or refuted, with what was seen.
5. Verdicts per pattern: ADOPT (majority pattern + fixes a known weakness), IGNORE (their context, not yours - say why), DIFFERENTIATE (deliberately diverge - tied to the user's identity answer).
6. Date-stamp everything; competitor sites change.

## Output
- Comparison table: pattern x competitor, with frequency counts.
- Hypothesis results (believed vs observed).
- Verdict list: adopt / ignore / differentiate, each with evidence and effort note.
- Screenshot-ready source URLs for every claim.

## Rules
- Every claim from a fetched page, labelled with source and date. Blocked fetches are declared, not papered over.
- Frequency before recommendation: one competitor doing something is an anecdote, most of them doing it is a pattern.
- The differentiate column is as important as adopt - copying everything makes the user generic.
