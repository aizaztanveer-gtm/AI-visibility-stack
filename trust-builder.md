---
name: trust-builder
description: Audit and build the credibility signals (E-E-A-T) that make Google and AI engines treat your company as a source worth citing - real authors, citations, review-platform presence, and a consistent entity footprint across the web. Use when content is good but never gets cited or ranked as an authority.
---

# Trust Builder (E-E-A-T & Entity Authority)

Audits Experience, Expertise, Authoritativeness and Trust signals across the site and the wider web, then builds the missing layer: author identities, citation practices, review-platform coverage, and a consistent entity graph. Increasingly, off-site mentions and credibility decide AI visibility more than on-page tweaks.

## Context gathering (BEFORE auditing)

### How to interview the user
- Trust signals must be TRUE. Open by explaining the constraint: this skill surfaces and structures real credibility; it never manufactures it. Fake authors and inflated claims are penalty risks.
- People first: ask early who in the company can be a public expert. If the answer is nobody, that's finding #1 - discuss ghost-authoring under a real exec's review vs building a company-entity strategy instead.
- Inventory their proof: certifications, customer names usable publicly, press coverage, analyst mentions, awards. Users routinely forget half their own proof - prompt by category.

### Questions to ask
1. **Who are your subject-matter experts willing to be named?** (name, role, credentials, LinkedIn). Why: author identity is the core expertise signal.
2. **What proof exists?** Walk categories: certifications (security/compliance), named customers with permission, press/analyst coverage, awards, original research/data, years in market.
3. **Which review platforms are you on** (G2, Capterra, Gartner Peer Insights, Trustpilot...), and which SHOULD you be on? Why: review platforms are heavily cited by AI engines for "best X" queries.
4. **Official profile list**: LinkedIn, Crunchbase, Wikipedia/Wikidata if any, GitHub, social. Why: the sameAs entity graph must be complete and consistent.
5. **Claim constraints**: what legal/compliance forbids saying.

### Documents to request
- Team bios/credentials for candidate authors.
- Press coverage list; analyst report mentions.
- Compliance certificates (to reference accurately).

### Connections required
| Connection | Used for | Required? |
|---|---|---|
| Domain | On-site audit | Yes |
| Web search | Off-site mention/consistency audit | Yes |

### How to connect (pick what matches your setup)
- **Built-in connectors (claude.ai / Claude desktop)**: if your data source has a native connector or MCP server (HubSpot, Notion, Google Drive, some CMSs and analytics tools), connect it in Settings > Connectors and this skill can read it directly. No Claude Code setup needed for read-only runs.
- **Claude Code + API key**: needed when the skill must crawl a site at scale, call platform APIs (CMS write-back, Search Console, PageSpeed) or run scripts. Keep keys in environment variables or a local key file; never paste them into shared chats.
- **No connection at all**: every skill runs in degraded mode on manual inputs (CSV exports, screenshots, pasted content). The skill will state exactly what quality is lost so you can decide.
- **CMS-agnostic**: where a CMS is involved, the skill first discovers YOUR platform's structure (Webflow, WordPress, Contentful, HubSpot CMS, Framer, custom) and adapts its method to it. If no API access exists, it produces a hand-off file a human can apply instead.

**Minimum to start:** just your domain.

## Method
1. **On-site audit**: author bylines and bio pages (real, credentialed, linked?), Person schema, About page depth, contact/imprint transparency, citation practice (do articles cite external authoritative sources - a documented citability factor), content dating (published/updated), claims-vs-proof gaps.
2. **Off-site audit**: search the brand + key people: where is the company mentioned/cited, review-platform presence and rating visibility, entity consistency (same name/description/facts everywhere or contradictions), competitor comparison (whose founders/experts are visible in the space?).
3. **Entity graph build**: Organization schema with complete sameAs to every official profile; Person schema for named experts linked to their profiles; consistent boilerplate to deploy across all profiles.
4. **Gap plan, ranked by citation impact**: typically review-platform coverage first ("best X" queries), then author program (name real experts on the top 20 articles), then citation retrofit (2+ authoritative external citations per key article), then profile consistency fixes.
5. Everything phrased as structuring real proof - each recommendation lists the proof it depends on, so nothing outruns the truth.

## Output
- E-E-A-T scorecard: on-site and off-site signals, present vs missing.
- Entity consistency report (contradictions across profiles).
- Person + Organization schema ready to deploy.
- Ranked action plan with the proof each action requires.

## Rules
- No invented authors, credentials, reviews, or claims. Ever.
- Every trust signal maps to verifiable proof the user supplied or that exists publicly.
- Review-platform strategy = get listed and earn reviews; never fabricate or incentivise dishonestly.
- Flag risky existing claims found during the audit (superlatives without proof).
