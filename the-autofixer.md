---
name: the-autofixer
description: Take an approved SEO fix list and write the changes directly into the CMS (Webflow, WordPress, Contentful, etc.) via API - publishing safely item by item and verifying each change live. Use after an audit skill has produced a fix list and the user wants it executed, not handed to a backlog.
---

# The Autofixer (CMS Write-Back)

Executes approved fixes (titles, meta descriptions, CMS field values) directly in the CMS via its API. Built around one principle: change exactly what was approved, publish as narrowly as possible, verify everything live, and never release anyone's unfinished work.

## Context gathering (BEFORE touching anything)

### How to interview the user
- This skill MODIFIES a live website. Be explicit about that up front and get affirmative approval of the exact fix list before any write.
- Ask safety questions first, capability questions second. If any safety answer is unclear, stop and clarify.
- Discover before writing: read the CMS structure via API (collections, fields, publish model) and REPORT what is editable vs not, before promising anything.

### Questions to ask (safety first)
1. **Which CMS, and can you provide an API token?** Ask for the minimum scope needed (content read/write). Store it securely; never echo it back in output.
2. **Is there unpublished work in the CMS right now?** Why: on platforms where publishing is site-wide, a publish could release someone's half-finished redesign. Determines per-item vs staged strategy.
3. **Which environment?** (production / staging). If staging exists, offer to run there first.
4. **The approved fix list** - confirm it row by row for small lists, or by pattern + spot-checks for large ones ("all 38 blog metas per the audit CSV - approve?").
5. **Are any items drafts?** Why: draft items must be updated WITHOUT publishing them.
6. **Who should be told before publishing?** (Some teams need a heads-up to dev/marketing.)

### Inputs to request
- The fix CSV from the audit (url, field, current, replacement).
- CMS API token (minimum scope).

### Connections required
| Connection | Used for | Required? |
|---|---|---|
| CMS API token | Read schema + write fixes | Yes |
| Fix list file | What to change | Yes |

### How to connect (pick what matches your setup)
- **Built-in connectors (claude.ai / Claude desktop)**: if your data source has a native connector or MCP server (HubSpot, Notion, Google Drive, some CMSs and analytics tools), connect it in Settings > Connectors and this skill can read it directly. No Claude Code setup needed for read-only runs.
- **Claude Code + API key**: needed when the skill must crawl a site at scale, call platform APIs (CMS write-back, Search Console, PageSpeed) or run scripts. Keep keys in environment variables or a local key file; never paste them into shared chats.
- **No connection at all**: every skill runs in degraded mode on manual inputs (CSV exports, screenshots, pasted content). The skill will state exactly what quality is lost so you can decide.
- **CMS-agnostic**: where a CMS is involved, the skill first discovers YOUR platform's structure (Webflow, WordPress, Contentful, HubSpot CMS, Framer, custom) and adapts its method to it. If no API access exists, it produces a hand-off file a human can apply instead.

**Minimum to start:** an approved fix list plus a CMS API token. Without a token it produces a manual implementation pack instead of writing changes.

## Method
1. **Discovery**: enumerate collections/post-types and their fields via API. Determine which target fields exist and are per-item editable, and how each page type's SEO values are actually bound (dedicated SEO fields vs template bindings). Report the editable/not-editable split BEFORE writing.
2. **Reconciliation**: match every fix-list row to a CMS item id. Report unmatched rows; never guess a match.
3. **Dry run**: produce the exact change plan (item, field, old -> new) and get final approval.
4. **Execute**: apply changes item by item with rate-limit throttling and retry-on-429. Publish using the narrowest mechanism the platform offers (per-item live update where available). Draft items: update staged only, never publish. Log every API response.
5. **Verify**: after propagation, fetch the live URLs and confirm the new values render. Report verified / pending / failed per item.
6. **Rollback readiness**: the log contains every old value, so any change can be reverted on request.

## Output
- Execution report: applied + verified (with live proof), staged (drafts), failed (with API errors), and not-possible-via-API (needs CMS admin - with exact manual instructions).
- Rollback file (old values).

## Rules
- No write without explicit approval of the exact change set.
- Never trigger a site-wide publish if any unpublished third-party work may exist; prefer per-item publishing or leave changes staged and say so.
- Drafts stay drafts.
- Verify live after writing; "the API said 200" is not "it's live".
- Report honestly what the API cannot reach instead of forcing workarounds that alter visible content.
