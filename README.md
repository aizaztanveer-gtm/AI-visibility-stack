# AI Visibility Stack

16 Claude skills that get you found on Google and recommended by AI engines (ChatGPT, Claude, Perplexity, Gemini). They interview you for context, audit your site, fix it, and prove it worked. SEO + AEO + GEO, end to end.

## What each file is

| File | What it does |
|---|---|
| what-buyers-ask-ai.md | Build the questions your buyers ask AI |
| ai-visibility-tracker.md | See if AI recommends you or your competitor |
| competitor-teardown.md | Map what competitors do that you don't |
| can-ai-read-you.md | Check AI crawler access + write your llms.txt |
| broken-title-finder.md | Find every broken title/meta/H1, with fixes |
| slow-site-detective.md | Name the exact files slowing your site down |
| content-x-ray.md | Inventory + classify all your content |
| lost-visitor-test.md | Find pages visitors can't reach |
| trust-builder.md | Build the credibility signals AI rewards |
| the-autofixer.md | Push fixes into your CMS at scale, verified live |
| speak-machine.md | Generate structured data (JSON-LD) |
| missed-click-miner.md | Win back clicks you already rank for |
| faq-machine.md | Write FAQs AI quotes as answers |
| quote-me-rewriter.md | Make your pages citable by AI |
| next-best-content.md | Know what to publish next |
| ceo-report.md | Turn it all into a leadership one-pager |

## Install (one time)

These files are named for browsing. To use them as skills, each needs to sit in its own folder as `SKILL.md`. The installer does that for you:

```bash
bash install.sh
```

That copies every skill into `~/.claude/skills/<name>/SKILL.md`. Then open Claude Code and ask for one by name (for example: "audit my titles" or "does ChatGPT recommend us?").

Prefer to do it by hand? For any file, create a folder with the same name inside `~/.claude/skills/` and save the file inside it as `SKILL.md`.

## Connections (to run them at full power)

- Connect Claude Code to your AI engines' APIs and run prompts with **Web Search mode ON** to see what buyers actually get today.
- Fixes scale with your stack. Example: on Webflow, connecting the Webflow + Claude Code APIs lets you fix pages in bulk instead of one by one.
- No connections? Every skill still runs on manual inputs (CSV exports, screenshots, pasted content) and tells you what precision you lose.

The more connected your tools, the more these skills do, not just recommend.
