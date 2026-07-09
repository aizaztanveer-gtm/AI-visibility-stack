---
name: ceo-report
description: Turn any pile of SEO/GEO/marketing audit data into the one-pager and deck leadership actually reads - one score trend, five findings, three decisions needed, every claim sourced. Use whenever audit results need to reach a CEO, CMO or board without drowning them in detail.
---

# The CEO Report (Executive Reporter)

Compresses technical audit output into executive material: what changed, what it means for revenue, and what decisions are needed. The discipline: leaders don't read audits; they read deltas and decisions.

## Context gathering (BEFORE writing)

### How to interview the user
- Audience first: "Who exactly reads this, and what do they already believe about SEO/AI visibility?" A skeptical CFO needs different framing than an enthusiastic CMO. Ask what metric leadership ALREADY tracks and anchor to it - introducing new vanity metrics loses the room.
- Collect the inputs, then ask what the user wants leadership to DO. A report without a requested decision is a status update; status updates get skimmed.
- Brand: request logo, colors, and an example of an internal deck they consider good. Match it; don't impose a template style.

### Questions to ask
1. **Audience + occasion?** (CEO 1:1, board pack, monthly marketing review). Why: depth, length and tone.
2. **Which data sources feed this?** (audit outputs, Search Console, analytics, AI share-of-voice runs, previous reports for deltas). Why: the report only claims what the data shows.
3. **The 1-3 decisions you need from leadership?** (budget, dev time, approval). Why: the report is built backwards from these.
4. **What metric does leadership already care about?** (pipeline, traffic, brand). Why: every finding gets translated into that currency.
5. **Cadence?** One-off or recurring (recurring = fixed structure so deltas are comparable period over period).
6. **Format?** (one-pager, slide deck, dashboard, all).

### Documents to request
- All audit outputs/data files to be summarised.
- The previous period's report (deltas are the story).
- Brand assets + a "good deck" example.

### Connections required
| Connection | Used for | Required? |
|---|---|---|
| Audit/data files | Substance | Yes |
| Prior report | Trends | Recommended |

### How to connect (pick what matches your setup)
- **Built-in connectors (claude.ai / Claude desktop)**: if your data source has a native connector or MCP server (HubSpot, Notion, Google Drive, some CMSs and analytics tools), connect it in Settings > Connectors and this skill can read it directly. No Claude Code setup needed for read-only runs.
- **Claude Code + API key**: needed when the skill must crawl a site at scale, call platform APIs (CMS write-back, Search Console, PageSpeed) or run scripts. Keep keys in environment variables or a local key file; never paste them into shared chats.
- **No connection at all**: every skill runs in degraded mode on manual inputs (CSV exports, screenshots, pasted content). The skill will state exactly what quality is lost so you can decide.
- **CMS-agnostic**: where a CMS is involved, the skill first discovers YOUR platform's structure (Webflow, WordPress, Contentful, HubSpot CMS, Framer, custom) and adapts its method to it. If no API access exists, it produces a hand-off file a human can apply instead.

**Minimum to start:** the audit outputs or data files to summarize, and who will read the report.

## Method
1. **Extract the deltas**: what improved, what worsened, what's new since last period. If first run, establish the baseline and say so.
2. **Translate to business language**: every technical finding becomes an outcome sentence ("50 pages had broken titles" becomes "a third of the site was invisible in search results; now fixed and verified"). No jargon survives without translation.
3. **Structure (fixed)**:
   - Headline: one sentence, the period in a nutshell.
   - Scoreboard: 3-5 metrics with trend arrows, anchored to what leadership tracks.
   - Five findings max, one line each + evidence footnote.
   - Wins shipped (what was fixed, with proof).
   - Three decisions needed: each with cost, expected return, and deadline.
   - Appendix: the detail, for the one person who reads it.
4. **Source every claim**: each number footnoted to its data source and date. Executives trust reports they can interrogate.
5. **Honesty rules**: report failures and misses plainly; projected numbers labelled as projections with assumptions; no cherry-picking periods.
6. Produce in requested formats with the user's branding; validate charts show the same numbers as the text.

## Output
- One-page executive brief (headline / scoreboard / findings / decisions).
- Slide deck version (8-12 slides max) if requested.
- Recurring template so the next period is a refresh, not a rebuild.

## Rules
- Five findings maximum. If everything is important, nothing is.
- Every number sourced and dated. Projections labelled.
- Decisions-needed section is mandatory; a report that asks nothing achieves nothing.
- Bad news reported as plainly as good news.
