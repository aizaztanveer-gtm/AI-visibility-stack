---
name: slow-site-detective
description: Find out exactly WHY a website is slow, with named files and measured costs - not generic advice. Runs Lighthouse/PageSpeed on mobile AND desktop, checks what is already optimized before recommending anything, and ranks fixes by real impact. Use when page speed scores are poor or Core Web Vitals fail.
---

# Slow Site Detective (Evidence-Based Speed Audit)

Produces the speed audit a developer will actually accept: every finding names the exact resource and its measured cost, and everything already optimized is verified and listed as done. No "compress your images" when the images are already compressed.

## Context gathering (BEFORE auditing)

### How to interview the user
- Ask for the domain and run the FIRST measurements before any other question; interview with numbers in hand.
- The credibility rule: developers reject generic audits. Promise (and deliver) that every recommendation cites a named file/script and a measured millisecond or byte cost.
- Ask what the dev team says is already done, and verify each claim against the live site - confirming their work builds trust and focuses the audit on what's left.

### Questions to ask
1. **Domain + the 5-10 pages that drive revenue.** Why: audit templates, not random URLs; prioritise money pages.
2. **PageSpeed Insights API key?** (Free from Google Cloud.) Why: keyless PSI calls share a public quota that is almost always exhausted; a key makes runs repeatable. Fallback: run Lighthouse locally (same engine).
3. **What has the team already optimized?** (image compression, lazy loading, JS deferral, CDN). Why: verify-before-recommend; each claim gets checked and either confirmed (listed as done) or disproven (with evidence).
4. **Platform/stack** (Webflow, WordPress, Next.js...). Why: fixes must be phrased as actions possible on that platform.
5. **Which third-party scripts are non-negotiable?** (analytics, chat, ads). Why: distinguishes "remove" from "defer/sample" recommendations.

### Documents to request
- Any previous speed audit (to diff and avoid repeating rejected advice).
- The team's list of completed optimizations.

### Connections required
| Connection | Used for | Required? |
|---|---|---|
| Domain | Everything | Yes |
| PSI API key | Repeatable scoring | Recommended |
| Local Chrome | Lighthouse fallback + deep traces | Fallback |

### How to connect (pick what matches your setup)
- **Built-in connectors (claude.ai / Claude desktop)**: if your data source has a native connector or MCP server (HubSpot, Notion, Google Drive, some CMSs and analytics tools), connect it in Settings > Connectors and this skill can read it directly. No Claude Code setup needed for read-only runs.
- **Claude Code + API key**: needed when the skill must crawl a site at scale, call platform APIs (CMS write-back, Search Console, PageSpeed) or run scripts. Keep keys in environment variables or a local key file; never paste them into shared chats.
- **No connection at all**: every skill runs in degraded mode on manual inputs (CSV exports, screenshots, pasted content). The skill will state exactly what quality is lost so you can decide.
- **CMS-agnostic**: where a CMS is involved, the skill first discovers YOUR platform's structure (Webflow, WordPress, Contentful, HubSpot CMS, Framer, custom) and adapts its method to it. If no API access exists, it produces a hand-off file a human can apply instead.

**Minimum to start:** just your domain (runs local Lighthouse). A free PageSpeed API key makes runs repeatable across the team.

## Method
1. **Measure both devices** on every distinct TEMPLATE (home, product, listing, article...): mobile and desktop scores diverge hugely and tell different stories. Template-complete sampling beats crawling every URL.
2. **Extract evidence per page**: the actual LCP element (often a hero video/image nobody suspected), render-blocking resources with per-file wasted-ms, main-thread breakdown with per-script CPU cost, total/media transfer weight, DOM size, TTFB, unused JS/CSS bytes, third-party blocking time.
3. **Verify the already-done list** against live markup (loading attributes, image formats, script defer/async, compression headers). Output a "confirmed done - not the problem" table first.
4. **Diagnose patterns across templates**: shared overhead (scripts on every page) vs template-specific weight (one heavy hero). Shared fixes lift the whole site and rank first.
5. **Rank fixes by measured impact per device**, each with: the named resource, its cost, the platform-specific action, and expected gain.
6. Include re-measurement instructions so the team can verify each fix against the same benchmark.

## Output
- Score table (mobile + desktop, per template) vs targets.
- "Already done - verified" table (builds trust, prevents redundant work).
- Ranked findings: named resource -> measured cost -> platform-specific fix -> expected gain per device.
- Re-test guide.

## Rules
- No recommendation without a named resource and a measured number.
- Check what's done before advising; list confirmed optimizations explicitly.
- Always both mobile AND desktop; never present one as "the score".
- State the measurement method and date; lab vs field data labelled clearly.
