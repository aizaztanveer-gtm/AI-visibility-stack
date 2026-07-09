---
name: ai-visibility-tracker
description: Measure whether AI engines (ChatGPT, Claude, Perplexity, Gemini) recommend your brand or your competitors when buyers ask category questions. Produces share-of-voice scores, per-engine breakdowns, and a gap analysis. Use after building a prompt library, or when someone asks "does ChatGPT recommend us?"
---

# AI Visibility Tracker (Share-of-Voice)

Runs a buyer-prompt library across AI engines and measures how often the brand vs each competitor is mentioned, recommended, or cited. Output: a share-of-voice report with per-engine scores and a "why competitors win" analysis.

## Context gathering (BEFORE running)

### How to interview the user
- Start by asking whether a prompt library exists (from the what-buyers-ask-ai skill or their own). If not, stop and build one first; running generic prompts produces meaningless scores.
- Ask in batches of 3, confirm understanding after each batch.
- When the user gives a competitor list, verify each name resolves to one company (ambiguous names pollute mention-counting). Confirm aliases: "Do people call you anything else? Old names, abbreviations, product names?"

### Questions to ask
1. **Exact brand name + every alias** (old company names, product names, common misspellings). Why: mention detection fails silently without aliases.
2. **Competitor list (5-15) with their aliases.** Why: share of voice is relative; missing competitors inflates your score.
3. **Which engines matter to your buyers?** Offer: ChatGPT, Claude, Perplexity, Gemini, Copilot. Why: enterprise buyers skew differently by industry.
4. **Web search ON or OFF per engine?** Why: with-search tests your live site's citability; without-search tests what the model already believes. They answer different questions. Recommend running both if budget allows, and label results separately. Never mix them in one score.
5. **One-time audit or recurring tracking?** Why: recurring needs a stable prompt subset (same prompts each run) for comparable trends.
6. **What decision will this data drive?** Why: shapes the report (content plan vs board metric vs competitive response).

### Documents/inputs to request
- The prompt library (CSV/JSON) with tiers.
- Any previous visibility run (for trend comparison).
- Brand guidelines with official naming (for alias completeness).

### Connections required
| Connection | Used for | Required? |
|---|---|---|
| API keys for chosen engines (or logged-in browser sessions) | Running prompts | Yes, at least one engine |
| Prompt library file | Input | Yes |

### How to connect (pick what matches your setup)
- **Built-in connectors (claude.ai / Claude desktop)**: if your data source has a native connector or MCP server (HubSpot, Notion, Google Drive, some CMSs and analytics tools), connect it in Settings > Connectors and this skill can read it directly. No Claude Code setup needed for read-only runs.
- **Claude Code + API key**: needed when the skill must crawl a site at scale, call platform APIs (CMS write-back, Search Console, PageSpeed) or run scripts. Keep keys in environment variables or a local key file; never paste them into shared chats.
- **No connection at all**: every skill runs in degraded mode on manual inputs (CSV exports, screenshots, pasted content). The skill will state exactly what quality is lost so you can decide.
- **CMS-agnostic**: where a CMS is involved, the skill first discovers YOUR platform's structure (Webflow, WordPress, Contentful, HubSpot CMS, Framer, custom) and adapts its method to it. If no API access exists, it produces a hand-off file a human can apply instead.

**Minimum to start:** a prompt library plus access to at least one AI engine (API key, or run prompts manually in the apps and paste responses back). With no engine access, the skill still prepares the full run sheet for manual execution.

## Method
1. Select the run set: all Tier 1 + a stable sample of Tier 2/3 (document which, for repeatability).
2. Run each prompt per engine. Record full responses. Respect rate limits; batch with delays.
3. Extract mentions: brand + each competitor (use alias lists; count recommendation-context mentions separately from passing mentions).
4. Score: share of voice = brand mentions / all tracked-vendor mentions, per engine and overall. Also track: position of first mention, sentiment of mention, cited sources (with-search runs).
5. Gap analysis: for prompts where competitors are recommended and the brand is not, capture WHAT the engine said about them and which sources it cited. That list is the content roadmap.
6. Methodology notes in the report: engines tested, search on/off, date, sample size. Never present a single-engine or tiny-sample result as "AI visibility".

## Output
- Share-of-voice table: brand vs competitors, overall and per engine.
- Per-funnel-stage breakdown (are you visible early or only in comparisons?).
- "Losses" table: prompts where a competitor was recommended, what was said, sources cited.
- Trend vs previous run (if provided).
- Plain-language executive summary (5 lines max).

## Rules
- Same prompts, same settings on every recurring run, or trends are invalid.
- Label with-search and without-search results separately, always.
- Report sample sizes; flag any score based on fewer than 30 prompts as directional.
- Never fabricate mentions; if extraction is ambiguous, count conservatively and note it.
