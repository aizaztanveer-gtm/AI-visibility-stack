---
name: what-buyers-ask-ai
description: Build the library of 100-200 real questions your buyers ask AI engines (ChatGPT, Perplexity, Gemini) before they find you. Use when a company wants to measure or improve how AI engines recommend them, and needs the prompt foundation first. Run this before any AI visibility tracking.
---

# What Buyers Ask AI (Buyer-Prompt Library Builder)

Builds a structured library of the questions a company's real buyers type into AI engines. This library is the foundation for AI visibility tracking: without realistic prompts, every "AI SEO score" is fiction. Output is a tiered CSV/JSON prompt library.

## Context gathering (do this BEFORE generating anything)

The quality of the prompt library depends entirely on how well you understand the company. Follow this protocol:

### How to interview the user
- Ask questions in small batches (3-4 at a time), conversationally. Never dump the full questionnaire at once.
- After each answer, reflect it back in one line so the user can correct you ("So a Head of Risk at a bank would search for early-warning tooling, correct?").
- If the user cannot answer a question, offer the fallback: "Share your website URL and I'll derive it, then you correct me." Deriving + correcting beats a blank answer.
- Push past marketing language. If the user says buyers search for "synergistic intelligence solutions", ask: "Would a real person type that into ChatGPT? What words would they actually use?"

### Questions to ask (with why, and fallback)
1. **What do you sell, in one plain sentence?** Why: anchors every prompt. Fallback: derive from homepage.
2. **Who are your top 3-5 buyer roles/titles?** Why: prompts differ by persona (a CFO asks about ROI, an analyst asks about features). Fallback: derive from the site's use-case pages or ask for their ICP document.
3. **What are the top 3-5 problems buyers hire you to solve?** Why: problem-phrased prompts ("how do I detect risks earlier") outnumber category prompts in real AI usage. Fallback: derive from case studies.
4. **What category words would a stranger use for your product?** Why: category prompts ("best X software") are the money queries. Get 3-6 variants including clumsy ones. Fallback: check how review sites (G2, Capterra) categorise them.
5. **Which 3-5 competitors do buyers compare you against?** Why: comparison prompts ("X vs Y", "alternatives to X") are high intent. Fallback: search "[category] tools" and confirm the list with the user.
6. **Which industries/regions matter most?** Why: adds industry-flavoured prompts. Fallback: derive from customer logos.
7. **What does a buyer type into ChatGPT the week BEFORE they know you exist?** Why: this surfaces early-funnel prompts nobody else models. No fallback; make the user think about this one.

### Documents to request (each adds real signal)
- **ICP / persona documents**: turns generic personas into precise role language.
- **Sales call notes or discovery transcripts**: real buyer phrasing beats invented phrasing. This is the single highest-value upload.
- **Win/loss notes**: reveals the comparison and objection prompts.
- **Keyword research files** (if they have them): map search terms to conversational prompts.
Explain when asking: "The more of these you share, the more the prompts sound like your actual buyers instead of a template."

### Connections required
| Connection | Used for | Required? |
|---|---|---|
| Company website URL | Deriving anything the user can't answer | Yes |
| Uploaded docs above | Real buyer language | Optional, high value |

### How to connect (pick what matches your setup)
- **Built-in connectors (claude.ai / Claude desktop)**: if your data source has a native connector or MCP server (HubSpot, Notion, Google Drive, some CMSs and analytics tools), connect it in Settings > Connectors and this skill can read it directly. No Claude Code setup needed for read-only runs.
- **Claude Code + API key**: needed when the skill must crawl a site at scale, call platform APIs (CMS write-back, Search Console, PageSpeed) or run scripts. Keep keys in environment variables or a local key file; never paste them into shared chats.
- **No connection at all**: every skill runs in degraded mode on manual inputs (CSV exports, screenshots, pasted content). The skill will state exactly what quality is lost so you can decide.
- **CMS-agnostic**: where a CMS is involved, the skill first discovers YOUR platform's structure (Webflow, WordPress, Contentful, HubSpot CMS, Framer, custom) and adapts its method to it. If no API access exists, it produces a hand-off file a human can apply instead.

**Minimum to start:** your website URL and 15 minutes of answering questions. Full prompt library out.

## Method
1. Build a matrix: personas x problems x categories x industries x funnel stages (awareness, consideration, comparison, decision).
2. Generate prompts per cell. Rules: category-grounded phrasing, NEVER brand-leading (a buyer who doesn't know the brand can't ask about it). Include natural-language, question-form prompts, not keyword strings.
3. Tier them: Tier 1 (~25% highest-intent: category + comparison), Tier 2 (problem/use-case), Tier 3 (early awareness).
4. Deduplicate, vary phrasing (some short, some detailed with context, some with constraints like "for a mid-size bank").
5. Review pass with the user: show 15 samples across tiers, ask "would your buyer say this?", adjust tone before generating the rest.

## Output
- `prompt_library.csv` / `.json` with columns: id, prompt, persona, funnel_stage, category, industry, tier.
- A one-page summary: distribution counts per tier/persona, and 10 example prompts for the user to sanity-check.

## Rules
- No brand names in Tier 2-3 prompts (buyers who'd mention the brand already know it).
- Every prompt must pass the "would a human type this" test.
- 100 minimum, 200 target. If context is thin, generate 60 and tell the user what extra context would unlock the rest.
