---
name: content-x-ray
description: Inventory every content piece a company has published, classify each by its TRUE type (article vs guide vs report vs press release vs product doc) and topic, and flag what's mislabeled, orphaned, duplicated or dead. Use before any content strategy, migration or site restructure - you can't organize what you haven't inventoried.
---

# Content X-Ray (Inventory + Classification)

Pulls the complete content inventory and classifies every piece by what it actually IS, not what folder it sits in. Most content libraries mix types (press releases in the blog, guides labelled as posts) and topics, which confuses both visitors and search/AI engines.

## Context gathering (BEFORE classifying)

### How to interview the user
- Get the inventory FIRST (CMS API, sitemap crawl, or export), classify provisionally, then interview the user about the borderline cases with concrete examples in hand ("this 'blog post' is a 3000-word definitive guide - agree it should be a Guide?").
- Learn their language: ask what they call their content types today and map to standard types, rather than imposing new names.
- Ask about intent, not just content: "Is this piece meant to rank/get cited, to support sales, or to announce something?" Type follows intent.

### Questions to ask
1. **Where does content live?** (CMS + API access, or domains/sections to crawl). Why: API gives categories and dates; crawling gives what's public.
2. **What are your current categories/types, and which feel wrong?** Why: the user's own suspicion usually points at the worst mixing.
3. **What counts as thought leadership for you, vs product content, vs news?** Why: these boundaries are company-specific; get their definition before classifying.
4. **Which pieces are sacred?** (top performers, exec-authored, campaign anchors). Why: classification can propose moves; sacred pieces get flagged, not moved.
5. **Appetite for pruning?** Some content is dead (off-topic, obsolete, zero traffic). Confirm whether "retire" is an allowed recommendation.

### Documents to request
- Analytics export (traffic per URL) - separates dead weight from quiet gems.
- Any existing content audit or editorial calendar.

### Connections required
| Connection | Used for | Required? |
|---|---|---|
| CMS API or sitemap | Inventory | Yes |
| Analytics data | Prune/keep decisions | Optional, high value |

### How to connect (pick what matches your setup)
- **Built-in connectors (claude.ai / Claude desktop)**: if your data source has a native connector or MCP server (HubSpot, Notion, Google Drive, some CMSs and analytics tools), connect it in Settings > Connectors and this skill can read it directly. No Claude Code setup needed for read-only runs.
- **Claude Code + API key**: needed when the skill must crawl a site at scale, call platform APIs (CMS write-back, Search Console, PageSpeed) or run scripts. Keep keys in environment variables or a local key file; never paste them into shared chats.
- **No connection at all**: every skill runs in degraded mode on manual inputs (CSV exports, screenshots, pasted content). The skill will state exactly what quality is lost so you can decide.
- **CMS-agnostic**: where a CMS is involved, the skill first discovers YOUR platform's structure (Webflow, WordPress, Contentful, HubSpot CMS, Framer, custom) and adapts its method to it. If no API access exists, it produces a hand-off file a human can apply instead.

**Minimum to start:** your domain (crawl mode). CMS access makes it richer.

## Method
1. **Inventory**: pull every piece with URL, title, current category, publish/update date, author.
2. **Classify each piece on two independent axes** (the core method - most taxonomies fail by mixing these):
   - TYPE (what it is): article/opinion, guide (evergreen how-to/definitional), report/research, toolkit/template, press release/news, product doc/release note, case study, event page.
   - TOPIC (what it's about): derived from the company's domains.
   Tests used: evergreen-vs-timely, educational-vs-opinion, company-news-vs-market-content, "does the title contain guide/playbook/report?", product-led vs product-agnostic.
3. **Flag mismatches**: pieces whose type doesn't match their location/label (guide filed as blog post, press release in the thought-leadership feed, case study hiding as article).
4. **Flag hygiene issues**: orphans (published but linked from nowhere), near-duplicates, stale dated content (years-old "trends" pieces), off-brand outliers.
5. **Deliver changes-first**: in every table, pieces to CHANGE at the top with the reason, keep-as-is below. Borderline calls marked as judgment calls for the user.

## Output
- Full classified inventory (CSV + document): every piece with current location, true type, topic, recommendation (keep / relabel / move / merge / retire) and reason.
- Summary counts: how many to change per category.
- A proposed clean taxonomy (types + topics) based on what actually exists.

## Rules
- Type and topic are separate fields, always.
- Changes-first ordering in every table.
- Retire recommendations require either user-confirmed appetite or analytics evidence.
- Verify current categories from the CMS/live site, never from memory of it.
