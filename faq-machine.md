---
name: faq-machine
description: Write FAQ sections that become the answers AI engines give about your category - real buyer questions, answer-first responses, paired FAQPage schema. Use for pricing pages, product pages, and use-case pages that lack FAQs or have weak marketing-speak FAQs.
---

# FAQ Machine

Generates page-level FAQ sections engineered for AI citation: real questions buyers actually ask, answers that lead with the answer, capped at six per page, with matching FAQPage schema. FAQs are the highest-leverage AEO content because engines lift them verbatim.

## Context gathering (BEFORE writing)

### How to interview the user
- The gold source is real buyer questions. Before generating anything, ask: "Can you share sales call notes, support tickets, or the questions prospects ask on demos?" Explain that invented FAQs answer questions nobody asks.
- Read the target pages first; never propose an FAQ already answered well on the page.
- For every answer involving facts (pricing, security, integrations), confirm the fact with the user before writing. An authoritative wrong answer is the worst outcome - AI engines will repeat it.

### Questions to ask
1. **Which pages get FAQs?** Prioritise: pricing, top product pages, use-case pages, homepage. Why: bottom-funnel pages benefit most. Fallback: propose a list from the sitemap.
2. **The 10 questions sales/support hears most.** Why: these ARE the FAQs; everything else is filler.
3. **Pricing rules**: what can be said publicly? (exact price, "from X", factors that affect it, or nothing). Why: pricing FAQs are the most-searched and most-fumbled.
4. **Hard facts to get right**: integrations, security/compliance certifications, deployment time, support model.
5. **Competitor questions**: do you want "How is X different from Y?" FAQs? (High AI-citation value, but needs a defensible, factual answer.)

### Documents to request
- Sales call transcripts/notes, support ticket exports, chat logs - the real question source.
- Existing FAQ content anywhere (help center, one-pagers) to mine and stay consistent with.
- Approved messaging/claims doc.

### Connections required
| Connection | Used for | Required? |
|---|---|---|
| Target page URLs/content | Avoiding duplication, matching tone | Yes |
| Buyer question sources (docs above) | Question selection | Optional, highest value |

### How to connect (pick what matches your setup)
- **Built-in connectors (claude.ai / Claude desktop)**: if your data source has a native connector or MCP server (HubSpot, Notion, Google Drive, some CMSs and analytics tools), connect it in Settings > Connectors and this skill can read it directly. No Claude Code setup needed for read-only runs.
- **Claude Code + API key**: needed when the skill must crawl a site at scale, call platform APIs (CMS write-back, Search Console, PageSpeed) or run scripts. Keep keys in environment variables or a local key file; never paste them into shared chats.
- **No connection at all**: every skill runs in degraded mode on manual inputs (CSV exports, screenshots, pasted content). The skill will state exactly what quality is lost so you can decide.
- **CMS-agnostic**: where a CMS is involved, the skill first discovers YOUR platform's structure (Webflow, WordPress, Contentful, HubSpot CMS, Framer, custom) and adapts its method to it. If no API access exists, it produces a hand-off file a human can apply instead.

**Minimum to start:** the target page URLs. Real buyer questions (sales notes, tickets) raise quality sharply but are optional.

## Method
1. Build the question pool per page: real questions from docs first, then category questions AI engines are commonly asked (what is X, how much does X cost, X vs alternatives, who is X for, how long to implement).
2. Select max SIX per page. Rationale: engines cite 1-2 answers regardless of count; beyond six dilutes the signal and bloats the page. Rank by (frequency asked) x (buying intent).
3. Write answers answer-first: sentence one directly answers the question; 40-90 words total; one concrete fact or number each where allowed; no marketing adjectives.
4. De-duplicate across pages: the same question must not appear on multiple pages (cannibalises citation); assign each question to its best page.
5. Generate FAQPage JSON-LD per page: questions/answers matching on-page text EXACTLY, answers as plain text (no HTML/line breaks).
6. Delivery: per-page copy blocks + schema, ready to paste; instruct validation via Rich Results Test after publishing.

## Output
- Per page: up to 6 Q&A pairs (copy-paste ready) + matching FAQPage JSON-LD.
- A site-level FAQ map showing which question lives on which page.
- Flags for any fact you could not verify with the user.

## Rules
- Maximum 6 FAQs per page, no exceptions without explicit user override.
- First sentence answers the question. Always.
- On-page text and schema text identical. Plain text in schema.
- Never write an FAQ whose factual answer the user hasn't confirmed.
