---
name: next-best-content
description: Cross what a company has published (supply) against what its buyers actually search and ask AI (demand) to produce a prioritized "write this next" plan with target queries per piece. Use when the content team asks "what should we write?" and the honest answer shouldn't be a guess.
---

# Next Best Content (Opportunity Mapper)

Joins the content inventory to search/AI demand data and exposes the gaps: high-demand topics with no matching content, weak content on valuable topics, and over-served topics that need nothing more. Output is a ranked content plan with target queries, not a brainstorm.

## Context gathering (BEFORE mapping)

### How to interview the user
- Demand data first: establish what demand sources exist (Search Console, keyword research files, AI-visibility gap lists) before promising outputs. With zero demand data, offer the reduced version honestly: competitor-content gaps + AI-prompt gaps only.
- Capacity reality: ask how many pieces/month the team can actually produce, and cut the plan to that. A 40-item list nobody executes is a failed deliverable.
- Definition of worth: ask what makes content valuable to THEM (pipeline, AI citations, rankings, sales enablement) - it changes the ranking formula.

### Questions to ask
1. **Demand sources available?** Search Console access, keyword research exports, AI share-of-voice "losses" list (from an AI visibility audit), site-search queries. The more, the sharper.
2. **Content inventory available?** (From a content-inventory skill, CMS API, or sitemap crawl.)
3. **Priority topics/industries/personas this quarter?** Why: business priorities re-weight raw volume.
4. **Team capacity per month, and formats they can produce?** (long-form, video, tools).
5. **What's off the table?** (topics legal won't clear, competitor comparisons policy).

### Documents to request
- Keyword research files (any format).
- The AI-visibility losses table if one exists (prompts where competitors get recommended - each is a content gap with proof).
- Sales objections/questions list (demand invisible to keyword tools).

### Connections required
| Connection | Used for | Required? |
|---|---|---|
| Content inventory | Supply side | Yes |
| At least one demand source | Demand side | Yes (or reduced mode) |

### How to connect (pick what matches your setup)
- **Built-in connectors (claude.ai / Claude desktop)**: if your data source has a native connector or MCP server (HubSpot, Notion, Google Drive, some CMSs and analytics tools), connect it in Settings > Connectors and this skill can read it directly. No Claude Code setup needed for read-only runs.
- **Claude Code + API key**: needed when the skill must crawl a site at scale, call platform APIs (CMS write-back, Search Console, PageSpeed) or run scripts. Keep keys in environment variables or a local key file; never paste them into shared chats.
- **No connection at all**: every skill runs in degraded mode on manual inputs (CSV exports, screenshots, pasted content). The skill will state exactly what quality is lost so you can decide.
- **CMS-agnostic**: where a CMS is involved, the skill first discovers YOUR platform's structure (Webflow, WordPress, Contentful, HubSpot CMS, Framer, custom) and adapts its method to it. If no API access exists, it produces a hand-off file a human can apply instead.

**Minimum to start:** a content inventory plus at least one demand source (Search Console, a keyword file, or an AI-visibility losses list). Missing demand data triggers honest reduced mode.

## Method
1. **Supply map**: tag every existing piece with topic, funnel stage (awareness / consideration / decision), format, and strength (traffic or citations if data exists; else depth/recency proxy).
2. **Demand map**: normalise all demand sources into topics x funnel stage with volume/intent scores. Include AI-prompt demand, not just keyword demand - "questions buyers ask ChatGPT" is demand that keyword tools miss.
3. **Join and classify each topic-stage cell**: GAP (demand, no content), WEAK (demand, thin/old content - upgrade beats new), STRONG (served - do nothing), ZOMBIE (content, no demand - prune candidates).
4. **Rank opportunities**: demand x business-priority weight x winnability (competition on that query/topic) / effort. Upgrades of WEAK pieces usually beat net-new (faster, existing equity) - rank them honestly rather than defaulting to "write more".
5. **Cut to capacity**: deliver exactly the next N pieces for the team's stated capacity, each with: working title, target queries/prompts, funnel stage, format, angle (what makes it win vs what exists), and internal links to add.
6. Note the re-run cadence: quarterly, after each demand-data refresh.

## Output
- Opportunity map (topic x stage grid with GAP/WEAK/STRONG/ZOMBIE).
- The plan: next N pieces (capacity-cut), fully specified.
- Upgrade list (existing pieces worth more than new ones).
- Prune candidates with evidence.

## Rules
- Every recommended piece cites the demand evidence behind it.
- Plans are cut to stated capacity; the full backlog goes in an appendix.
- Upgrades considered before net-new, always.
- No demand data = say so and run reduced mode; never fabricate volumes.
