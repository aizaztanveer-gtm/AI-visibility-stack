---
name: speak-machine
description: Generate validated JSON-LD structured data (Organization, Product/SoftwareApplication, FAQPage, Article, etc.) so search and AI engines understand exactly what your company and pages are. Use when a site has little or no schema, or schema that doesn't match visible content.
---

# Speak Machine (Structured Data / Schema Factory)

Audits existing structured data, then generates correct, validated JSON-LD per page type. The rule that makes this trustworthy: schema must mirror what is visibly on the page - never invent data for machines that humans can't see.

## Context gathering (BEFORE generating)

### How to interview the user
- Crawl first, ask second: fetch representative pages of each type, extract what facts are already visible, then ask the user only for what's missing or ambiguous.
- For Organization facts, ask for sources, not just values ("founding date - is that on your About page or should it be added there first?"). If a fact isn't published anywhere visible, advise publishing it before schema-izing it.

### Questions to ask
1. **Company registry facts**: legal name, founding year, HQ, logo URL, official social/profile URLs (LinkedIn, Crunchbase, G2, etc. - these become sameAs). Why: the Organization schema is the entity anchor for every AI engine.
2. **What page TYPES exist?** (home, product/feature, pricing, blog/article, case study, event, job, FAQ). Why: each type maps to a different schema type. Fallback: derive from sitemap URL patterns and confirm.
3. **Product facts**: category, platforms, pricing model (can a price or "contact sales" be stated?), aggregate review ratings and where they live. Why: SoftwareApplication/Product schema fields.
4. **Author info for articles**: real named authors with bios/profiles, or company-authored? Why: Person schema on articles is an E-E-A-T signal; fake authors are a penalty risk.
5. **CMS platform + how code is added** (head snippets, per-template, per-page). Why: determines the deployment format of the output.

### Documents to request
- Brand fact sheet / press kit (dates, numbers, boilerplate).
- Existing schema exports if any (to preserve IDs and avoid duplicates).

### Connections required
| Connection | Used for | Required? |
|---|---|---|
| Domain / page URLs | Audit + visible-text parity checks | Yes |
| CMS access | Direct deployment (optional; otherwise hand-off files) | Optional |

### How to connect (pick what matches your setup)
- **Built-in connectors (claude.ai / Claude desktop)**: if your data source has a native connector or MCP server (HubSpot, Notion, Google Drive, some CMSs and analytics tools), connect it in Settings > Connectors and this skill can read it directly. No Claude Code setup needed for read-only runs.
- **Claude Code + API key**: needed when the skill must crawl a site at scale, call platform APIs (CMS write-back, Search Console, PageSpeed) or run scripts. Keep keys in environment variables or a local key file; never paste them into shared chats.
- **No connection at all**: every skill runs in degraded mode on manual inputs (CSV exports, screenshots, pasted content). The skill will state exactly what quality is lost so you can decide.
- **CMS-agnostic**: where a CMS is involved, the skill first discovers YOUR platform's structure (Webflow, WordPress, Contentful, HubSpot CMS, Framer, custom) and adapts its method to it. If no API access exists, it produces a hand-off file a human can apply instead.

**Minimum to start:** just your domain for the audit; company facts are needed before schema generation.

## Method
1. **Audit**: extract all existing JSON-LD/microdata sitewide sample; flag: missing types, invalid syntax, schema-vs-visible-text mismatches, duplicate entities.
2. **Entity map**: define the Organization node once (single @id), referenced by all other schema - not re-declared per page.
3. **Generate per page type**: Organization (home), SoftwareApplication/Product (+offers, aggregateRating only if real and visible), Article/BlogPosting (headline, author, datePublished, dateModified), FAQPage (paired to on-page FAQ text, plain-text answers), BreadcrumbList, Event/JobPosting where relevant.
4. **Parity check**: every schema value must exist in the page's visible content. Anything that doesn't gets a note: "publish this on-page first."
5. **Validate**: run each block through schema.org validation logic and Google Rich Results eligibility rules; fix before delivering.
6. Deliver per-template blocks (one per page type, with template variables marked) plus per-unique-page blocks for home/pricing.

## Output
- Schema audit table (what exists, what's broken, what's missing).
- Ready-to-paste JSON-LD per page type with CMS-specific deployment notes.
- Parity warnings list (facts that must be made visible before schema ships).

## Rules
- Nothing in schema that isn't visible on the page. No invented ratings, prices, or dates.
- One Organization entity with a stable @id across the site.
- Plain text inside FAQPage answers (no HTML), matching on-page wording exactly.
