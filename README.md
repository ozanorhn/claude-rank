# rank — AI & SEO Readiness Auditor for Claude Code

A Claude Code skill that audits whether AI engines (ChatGPT, Perplexity, Gemini, ClaudeBot) and search engines can find, crawl, understand, and cite your website or local project — and fixes what's broken automatically.

**Zero dependencies. Pure Claude + standard shell tools.**

## What It Does

```
/rank https://example.com          → full audit report with scores & fixes
/rank https://example.com quick    → scores + top 3 issues only
/rank ./my-site fix                → scan + auto-generate missing files
/rank https://example.com llms     → generate/fix llms.txt
/rank ./my-site schema             → detect type + generate JSON-LD
/rank https://example.com geo      → AI search engine readiness
```

## Checks (5 categories, 100-point scale each)

| Category | Weight | What it checks |
|----------|--------|---------------|
| **AI Crawler Access** | 30% | robots.txt, GPTBot/ClaudeBot/PerplexityBot blocking, llms.txt, X-Robots headers |
| **Content Citability** | 20% | Title, meta description, H1, word count, author signals, E-E-A-T |
| **Technical SEO** | 20% | HTTPS, canonical, sitemap, Open Graph, noindex (with intent check) |
| **Structured Data** | 10% | JSON-LD presence, type correctness, required fields |
| **Security & Performance** | 20% | HSTS, CSP, X-Frame-Options, viewport, responsive images, internal links |

## Install

**One-line install:**

```bash
curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/claude-rank/main/install.sh | bash
```

**Manual install:**

```bash
mkdir -p ~/.claude/skills/rank
curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/claude-rank/main/skills/rank/SKILL.md \
  -o ~/.claude/skills/rank/SKILL.md
curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/claude-rank/main/skills/rank/checks.md \
  -o ~/.claude/skills/rank/checks.md
mkdir -p ~/.claude/skills/rank/templates
curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/claude-rank/main/skills/rank/templates/llms.md \
  -o ~/.claude/skills/rank/templates/llms.md
curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/claude-rank/main/skills/rank/templates/schema.md \
  -o ~/.claude/skills/rank/templates/schema.md
```

Then restart Claude Code (or wait a moment — skills reload live).

## Uninstall

```bash
rm -rf ~/.claude/skills/rank
```

## Why This Exists

Most websites unknowingly block AI crawlers like GPTBot and ClaudeBot through misconfigured `robots.txt` files. Others miss `llms.txt` entirely — a file that tells AI systems what your site is about. This skill finds and fixes both issues in under 5 minutes.

**Built on lessons from the community:**
- No Node.js dependency (common pain point with tool-heavy skills)
- Proper `allowed-tools` frontmatter (no permission prompts mid-audit)
- `disable-model-invocation: true` (you control when it runs)
- Front-loaded description keywords (Claude finds it reliably)
- Single focused skill with argument-based routing (not 12 separate commands)
- Supporting files loaded on demand (checks.md, templates) to stay within context limits

## Sample Output

```
╔══════════════════════════════════════════════════════╗
║              RANK AUDIT REPORT                       ║
╠══════════════════════════════════════════════════════╣
║  Target : https://example.com                        ║
╠═══════════════════╦═══════╦═══════╦══════════════════╣
║ Category          ║ Score ║ Grade ║ Issues Found     ║
╠═══════════════════╬═══════╬═══════╬══════════════════╣
║ AI Crawler Access ║  45   ║   F   ║ 2 crit / 1 high  ║
║ Content Citability║  72   ║   C   ║ 1 high / 2 med   ║
║ Technical SEO     ║  88   ║   B   ║ 0 crit / 1 med   ║
║ Structured Data   ║  60   ║   D   ║ 1 high / 2 low   ║
║ Security & Perf   ║  55   ║   F   ║ 2 high / 1 med   ║
╠═══════════════════╬═══════╬═══════╬══════════════════╣
║ OVERALL RANK      ║  64   ║   D   ║                  ║
╚═══════════════════╩═══════╩═══════╩══════════════════╝
Grades: A 90-100 | B 80-89 | C 70-79 | D 60-69 | F <60

🔴 Critical:
• GPTBot is blocked in robots.txt → Remove the GPTBot Disallow block
• ClaudeBot is blocked in robots.txt → Remove the ClaudeBot Disallow block

🟠 High:
• llms.txt is missing → Run `/rank https://example.com fix` to generate it
• JSON-LD schema absent → Run `/rank https://example.com schema`
```

## How It Compares to the Original claude-rank

| Feature | claude-rank (original) | rank (this skill) |
|---------|----------------------|-------------------|
| Node.js required | ✅ Yes (18+) | ❌ No — pure shell + Claude |
| npm install | ✅ Required | ❌ Not needed |
| Plugin system | Old `.claude-plugin/` format | Standard `skills/` format |
| SKILL.md frontmatter | Minimal | Full (allowed-tools, effort, argument-hint) |
| Separate commands | 12 separate markdown files | 1 skill, 6 modes via `$ARGUMENTS` |
| Description front-loaded | No | Yes (Claude matches it reliably) |
| disable-model-invocation | Not set | `true` (you control invocation) |
| Verification after fixes | No | Yes |
| Context: fork | No | Considered (inline for speed) |

## License

MIT
