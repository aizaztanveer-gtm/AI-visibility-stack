---
name: can-ai-read-you
description: Check whether AI crawlers (GPTBot, ClaudeBot, PerplexityBot, Google-Extended) can actually access and read your site, then write a production-ready llms.txt entity brief. Use as the first technical step of any GEO effort - if AI can't read the site, nothing else matters.
---

# Can AI Read You? (Crawler Access + llms.txt)

Verifies AI-crawler access bot by bot, checks the machine-readability basics (sitemap, canonicals, rendering), and authors an llms.txt file that tells AI engines exactly who the company is and where the proof lives.

## Context gathering (BEFORE running)

### How to interview the user
- Only the domain is needed to START; run the access checks first, then interview for the llms.txt content with findings in hand (users engage far better when shown "here's what AI currently sees").
- For llms.txt questions, push for numbers: "trusted by enterprises" is weak; "used by 40+ enterprises including two Fortune 500 banks" is what AI quotes. Ask explicitly: "What numbers are you proud of and allowed to publish?"

### Questions to ask (after the technical scan)
1. **Describe the company in one sentence a stranger would understand.** Why: the llms.txt opening line; jargon here poisons every AI answer about you.
2. **Quantified proof points you may publish** (customers, scale, funding, certifications). Why: AI engines weight concrete claims.
3. **For each main product/section: which single page best explains it?** Why: llms.txt is an annotated link map; one best link per topic beats ten.
4. **Who are your audiences?** Why: llms.txt entries phrased per audience help engines route the right page to the right question.
5. **Anything AI should NOT ingest?** (legal pages, deprecated products, regional restrictions). Why: informs both robots.txt advice and llms.txt scope.

### Documents to request
- Boilerplate/about copy and messaging doc (mine for the entity description).
- A list of official profiles (LinkedIn, Crunchbase, review platforms) for cross-reference.

### Connections required
| Connection | Used for | Required? |
|---|---|---|
| Domain | Everything | Yes |
| Ability to deploy files to site root | Publishing llms.txt / robots.txt fixes | Needed at the end (or hand to dev) |

### How to connect (pick what matches your setup)
- **Built-in connectors (claude.ai / Claude desktop)**: if your data source has a native connector or MCP server (HubSpot, Notion, Google Drive, some CMSs and analytics tools), connect it in Settings > Connectors and this skill can read it directly. No Claude Code setup needed for read-only runs.
- **Claude Code + API key**: needed when the skill must crawl a site at scale, call platform APIs (CMS write-back, Search Console, PageSpeed) or run scripts. Keep keys in environment variables or a local key file; never paste them into shared chats.
- **No connection at all**: every skill runs in degraded mode on manual inputs (CSV exports, screenshots, pasted content). The skill will state exactly what quality is lost so you can decide.
- **CMS-agnostic**: where a CMS is involved, the skill first discovers YOUR platform's structure (Webflow, WordPress, Contentful, HubSpot CMS, Framer, custom) and adapts its method to it. If no API access exists, it produces a hand-off file a human can apply instead.

**Minimum to start:** just your domain.

## Method
1. **robots.txt audit**: fetch it; evaluate rules for each AI agent explicitly: GPTBot, OAI-SearchBot, ClaudeBot, Claude-Web, PerplexityBot, Google-Extended, CCBot, plus Googlebot/Bingbot as baseline. Report per-bot: allowed, blocked, or unspecified.
2. **Fetch-as-bot test**: request key pages with each bot's user-agent; detect 403s, CAPTCHAs, or CDN/WAF blocks that robots.txt doesn't show (the most common silent failure - firewalls blocking AI bots while robots.txt says allow).
3. **Renderability**: compare raw HTML to rendered content on key pages. Content that only exists after JavaScript is invisible to most AI crawlers; list affected pages.
4. **Sitemap + canonicals**: valid XML, referenced from robots.txt, no dead or redirected URLs, canonical tags consistent.
5. **llms.txt authoring**: write it as an entity brief in markdown: one-line identity, quantified facts block, then annotated links grouped by topic/audience (one line of context per link). Include an llms-full.txt only if the site is large.
6. Deliverables reviewed with user, then provide exact deployment instructions (site root, content-type, verify by fetching).

## Output
- Per-bot access matrix (allowed / blocked / silently blocked at CDN).
- Renderability findings with affected URLs.
- Fix list with exact robots.txt lines to add or remove.
- Production-ready `llms.txt` (and deployment steps).

## Rules
- Test behaviour, don't just read config: a WAF can block what robots.txt allows.
- Never recommend blanket-allowing all bots; present the crawl-consent tradeoff (visibility vs content control) and let the user decide per bot.
- llms.txt claims must come from the user or their site; nothing invented.
