---
name: lost-visitor-test
description: Audit a website's navigation and information architecture - find pages visitors literally cannot reach, duplicate sections, confusing menus - and recommend a simpler structure benchmarked against competitors. Use when a site has grown organically and nobody remembers why the menu looks the way it does.
---

# Lost Visitor Test (Navigation & IA Audit)

Maps how the site's navigation ACTUALLY works (from the real source, not assumptions), finds orphaned and duplicated content, and recommends a simpler structure a first-time visitor can navigate without thinking.

## Context gathering (BEFORE auditing)

### How to interview the user
- Navigation is often JavaScript-rendered and invisible to simple fetching. Establish ground truth early: ask the user for SCREENSHOTS of the nav and every dropdown open. If CMS access exists, read the nav component from the CMS as the authoritative source. Never present an inferred nav as fact - if you had to infer, say so and get it confirmed before building on it.
- Ask "why" questions about oddities you find ("Events is a top-level tab - deliberate strategy or historical accident?"). The answers separate intentional choices from drift.
- Keep the user's simplicity preference explicit: ask whether they want minimal-and-conventional or differentiated navigation. Do not impose clever/novel schemes (persona-based menus, unconventional labels) unless asked; conventional patterns are conventions because they work.

### Questions to ask
1. **Domain + CMS access (read-only is enough)?** Why: the nav component + collection routing in the CMS is the source of truth.
2. **Screenshots of the nav with each dropdown open.** Why: verification against the CMS read; catches personalisation/JS differences.
3. **Who is the primary visitor and what should they do?** (demo, download, read). Why: IA is judged by how fast that visitor reaches that action.
4. **Which 3-6 competitors should we benchmark?** Why: "everyone in your space nests X under Y" is the most persuasive evidence for change.
5. **Sacred structure**: URLs/sections that cannot move (campaigns, SEO equity, exec attachment).
6. **Known complaints**: what do sales/customers say they can't find?

### Documents to request
- Analytics: top landing pages + site search queries (what users hunt for = what the nav hides).
- Any past IA/UX research.

### Connections required
| Connection | Used for | Required? |
|---|---|---|
| Domain | Crawl, URL structure | Yes |
| CMS read access | Authoritative nav + collections | Strongly recommended |
| Nav screenshots | Ground truth | Yes if no CMS access |

### How to connect (pick what matches your setup)
- **Built-in connectors (claude.ai / Claude desktop)**: if your data source has a native connector or MCP server (HubSpot, Notion, Google Drive, some CMSs and analytics tools), connect it in Settings > Connectors and this skill can read it directly. No Claude Code setup needed for read-only runs.
- **Claude Code + API key**: needed when the skill must crawl a site at scale, call platform APIs (CMS write-back, Search Console, PageSpeed) or run scripts. Keep keys in environment variables or a local key file; never paste them into shared chats.
- **No connection at all**: every skill runs in degraded mode on manual inputs (CSV exports, screenshots, pasted content). The skill will state exactly what quality is lost so you can decide.
- **CMS-agnostic**: where a CMS is involved, the skill first discovers YOUR platform's structure (Webflow, WordPress, Contentful, HubSpot CMS, Framer, custom) and adapts its method to it. If no API access exists, it produces a hand-off file a human can apply instead.

**Minimum to start:** your domain plus screenshots of your navigation with each dropdown open.

## Method
1. **Map current state from sources of truth**: nav structure (CMS component / confirmed screenshots), full URL inventory (sitemap), content collections and their routing. Label every claim with its source.
2. **Find the failures**:
   - Orphans: live + indexed pages unreachable from any navigation.
   - Duplicates: same content under two URL systems; duplicate H1s/titles across sections.
   - Redundancy: same destination in multiple menus; single-item sections.
   - Fragmentation: related content split across disconnected places.
   - Jargon: menu labels visitors wouldn't use (internal-speak as navigation).
3. **Benchmark competitors** (direct fetch): top-nav item count, where resources/events/case studies sit, grouping patterns. Report pattern frequency ("5 of 6 nest events under Resources").
4. **Recommend**: the simplest structure that fixes the failures - typically 4-6 top items and one consolidated resources area with a small number of plain-language buckets. Every recommendation tied to an observed failure or competitor pattern, never taste.
5. **Implementation notes** for the platform: what changes in the nav component, what needs redirects, what merges.

## Output
- Verified current-state map (nav + content locations), sources cited.
- Failure list: orphans, duplicates, redundancies - each with evidence (URLs, HTTP checks).
- Competitor benchmark table.
- Recommended structure + migration/redirect notes, ordered by impact.

## Rules
- Never present inferred navigation as fact; verify via CMS or screenshots.
- Every recommendation traces to evidence (a failure found, or a benchmark pattern).
- Bias to simple and conventional; novelty only on explicit request.
- Orphan claims include proof (HTTP 200 + sitemap presence + absence from nav).
