# Rank — Full Check Reference

This file is loaded by [SKILL.md](SKILL.md) when detailed check logic is needed.

## AI Crawler Access Checks (30% weight)

### robots.txt Checks

**Parse robots.txt for each user-agent block:**

Look for these patterns that BLOCK AI crawlers (each is a Critical/High issue):

```
# BLOCKS all bots (including AI):
User-agent: *
Disallow: /

# EXPLICITLY blocks AI bots:
User-agent: GPTBot
Disallow: /

User-agent: ClaudeBot
Disallow: /

User-agent: PerplexityBot
Disallow: /

User-agent: Google-Extended
Disallow: /

User-agent: anthropic-ai
Disallow: /

User-agent: cohere-ai
Disallow: /

User-agent: meta-externalagent
Disallow: /
```

Also check for `Crawl-delay:` values >10 (slows crawling significantly).

**Verify Sitemap directive:**
```
Sitemap: https://example.com/sitemap.xml
```
Missing this directive is a Medium issue.

### llms.txt Checks

The llms.txt spec (llmstxt.org) requires:
1. First line: `# Site Name` (H1)
2. Optional: `> Brief description` (blockquote)
3. Optional extra markdown content
4. One or more `## Section` headers with markdown links

Valid example:
```markdown
# Acme Corp

> B2B SaaS that automates invoice processing for finance teams.

Acme Corp builds AI-powered accounts payable automation used by 500+ companies.

## Docs
- [Getting Started](https://acme.com/docs/start): Setup guide for new users
- [API Reference](https://acme.com/api): Full REST API documentation

## About
- [About Us](https://acme.com/about): Company history and team
- [Blog](https://acme.com/blog): Product updates and insights
```

Invalid patterns to flag:
- File exists but is empty
- No `#` H1 at top
- Links not in markdown format `[text](url)`
- Links are relative (should be absolute URLs)
- Last updated >6 months ago (check `<meta>` or file mtime)

### X-Robots-Tag Checks

Check HTTP response headers for:
```
X-Robots-Tag: noindex          ← Critical: blocks all indexing
X-Robots-Tag: none             ← Critical: blocks crawl + index
X-Robots-Tag: nofollow         ← High: blocks link equity
X-Robots-Tag: noimageindex     ← Low: blocks image indexing
```

---

## Content Citability Checks (20% weight)

### Title Tag Analysis

Extract `<title>` content and check:
- Length 50-60 characters (optimal for AI citation context)
- Not generic: "Home", "Untitled", "Page 1"
- Contains primary keyword/topic near the front
- Not duplicated across pages (cross-page check)

```bash
grep -o '<title>[^<]*</title>' page.html
```

### Meta Description

Extract `<meta name="description">` and check:
- Length 120-160 characters
- Reads as a complete sentence
- Contains call to value (what you get, not what the company does)
- Not duplicated across pages

```bash
grep -o 'name="description"[^>]*content="[^"]*"' page.html
```

### Heading Structure

```bash
grep -oE '<h[1-6][^>]*>[^<]+</h[1-6]>' page.html
```

Check:
- Exactly one `<h1>` per page (multiple H1s = High issue)
- H1 is descriptive (not "Welcome" or "Home")
- Heading hierarchy is logical (H1→H2→H3, no skipping)
- No heading >70 characters

### Content Depth

Word count (exclude nav, footer, boilerplate):
```bash
# Rough word count from HTML
cat page.html | sed 's/<[^>]*>//g' | wc -w
```

- <150 words = Critical (thin content, not citable)
- 150-300 words = High (borderline thin)
- 300-800 words = OK for landing pages
- >800 words = Good for articles/docs

### Author & E-E-A-T Signals

Look for:
- `<meta name="author">` or visible author name near byline
- Author bio section with credentials
- `"author": {"@type": "Person", "name": "..."}` in JSON-LD
- Publication date: `<time datetime="YYYY-MM-DD">` or in schema
- Last modified date in schema

---

## Technical SEO Checks (20% weight)

### HTTPS Check

```bash
curl -sI --max-time 5 "http://$DOMAIN" | grep -i "location"
```

- HTTP without redirect to HTTPS = Critical
- HTTP redirects to HTTPS = OK

### Canonical Tag

```bash
grep -o '<link rel="canonical"[^>]*>' page.html
```

- Missing = High issue
- Canonical points to different domain = Critical
- Canonical is HTTP while page is HTTPS = High

### Open Graph Tags

```bash
grep -oE 'property="og:[^"]*"[^>]*content="[^"]*"' page.html
```

Minimum required:
- `og:title`
- `og:description`
- `og:image` (with absolute URL)
- `og:url`

### noindex Check

```bash
grep -oiE '<meta[^>]*name="robots"[^>]*content="[^"]*"' page.html
grep -i "noindex" page.html
```

`noindex` found = High issue. **Always verify intent before flagging**: noindex is intentional and correct on `/admin`, `/staging`, `/thank-you`, `/cart`, `/checkout`, `/login`, and similar non-public pages. Only flag as an issue when noindex appears on pages that should be publicly indexed and cited (home, about, product, blog, landing pages). Mention in the report: "Confirm this is intentional for this URL."

### Sitemap Validation

For XML sitemaps, check:
- Valid XML structure
- `<url>` entries have `<loc>` with absolute URLs
- `<loc>` URLs are HTTPS
- `<lastmod>` dates are in ISO 8601 format
- Not >50,000 URLs in a single file (split if so)

---

## Structured Data Checks (10% weight)

### Extract JSON-LD

```bash
grep -oP '(?<=<script type="application/ld\+json">).*?(?=</script>)' page.html
```

Or parse all `<script type="application/ld+json">` blocks.

### Schema Type Appropriateness

| Site Type | Expected Schema |
|-----------|----------------|
| Blog/News | `Article`, `BlogPosting`, `NewsArticle` |
| Product page | `Product`, `Offer` |
| Company homepage | `Organization`, `WebSite` |
| Local business | `LocalBusiness` (or subtype) |
| Person/Portfolio | `Person` |
| Software | `SoftwareApplication` |
| FAQ page | `FAQPage` |
| How-to | `HowTo` |
| Recipe | `Recipe` |

### Required Fields by Type

**Organization:**
```json
{
  "@type": "Organization",
  "name": "required",
  "url": "required",
  "logo": "recommended",
  "sameAs": ["social profiles — recommended"]
}
```

**Article:**
```json
{
  "@type": "Article",
  "headline": "required (≤110 chars)",
  "author": {"@type": "Person", "name": "required"},
  "datePublished": "required (ISO 8601)",
  "dateModified": "recommended",
  "publisher": {"@type": "Organization", "name": "required", "logo": "required"}
}
```

**LocalBusiness:**
```json
{
  "@type": "LocalBusiness",
  "name": "required",
  "address": {
    "@type": "PostalAddress",
    "streetAddress": "required",
    "addressLocality": "required",
    "addressRegion": "required",
    "postalCode": "required",
    "addressCountry": "required"
  },
  "telephone": "recommended",
  "openingHours": "recommended"
}
```

**SoftwareApplication:**
```json
{
  "@type": "SoftwareApplication",
  "name": "required",
  "operatingSystem": "required",
  "applicationCategory": "required",
  "offers": {
    "@type": "Offer",
    "price": "required",
    "priceCurrency": "required"
  }
}
```

---

## Security & Performance Checks (20% weight)

### Security Headers

Fetch via `curl -sI`. Check for presence of each header:

```bash
curl -sI --max-time 6 "https://example.com" | grep -i "strict-transport\|x-frame\|x-content-type\|content-security-policy\|referrer-policy"
```

| Header | Required value | Severity | Deduction |
|--------|---------------|----------|-----------|
| `Strict-Transport-Security` | Any value, e.g. `max-age=31536000` | High | −10 |
| `X-Frame-Options` | `SAMEORIGIN` or `DENY` | Medium | −5 |
| `X-Content-Type-Options` | `nosniff` | Medium | −5 |
| `Content-Security-Policy` | Any non-empty policy | High | −10 |
| `Referrer-Policy` | Any value | Low | −3 |

Note: CSP absence is common and not always critical — flag as High but note it requires careful configuration. Sites on CDNs (Cloudflare, Fastly) may have these set at the edge, not in the HTML response.

### Viewport & Mobile Signals

```bash
grep -o '<meta name="viewport"[^>]*>' page.html
grep -oiE 'srcset="[^"]*"|<picture' page.html | head -5
grep -oi 'loading="lazy"' page.html | head -5
```

| Check | Pass condition | Severity | Deduction |
|-------|---------------|----------|-----------|
| Viewport meta tag | Contains `width=device-width` | High | −10 |
| Responsive images | At least one `srcset` attribute or `<picture>` element | Medium | −5 |
| Lazy loading | At least one `loading="lazy"` on `<img>` | Low | −3 |

### Internal Links

```bash
grep -oiE 'href="(/[^"]*|https?://[^"]*)"' page.html | grep -v "^href=\"http" | head -20
```

Count links with `href="/"` or `href="/path"` (relative internal links) or links to the same domain.

| Check | Pass condition | Severity | Deduction |
|-------|---------------|----------|-----------|
| Internal links ≥3 | At least 3 internal links on page | Medium | −5 |

Pages with fewer than 3 internal links are likely orphaned or thin on navigation — AI crawlers and search bots may not discover deeper content.

---

## GEO Checks (applied in GEO mode and audit scoring)

### 1. Featured Snippet Paragraph

The single highest-impact GEO change. AI systems (ChatGPT, Perplexity, Google AI Overviews) extract the first relevant passage after a heading. Structure it as a direct answer.

**Pass condition:** A paragraph of 40-60 words that directly answers the page's primary question, placed immediately after the H1 or primary H2 — before any preamble, background, or navigation.

**Detection:**
```bash
# Extract first ~300 chars after each H1/H2
grep -A5 '<h[12][^>]*>' page.html | head -30
```

**Fail patterns:**
- First paragraph starts with "In this article we will..." or "Welcome to..."
- Background/history before the direct answer
- Answer buried in paragraph 4 or later

**Fix template:**
```html
<h1>What is [Topic]?</h1>
<p>[Topic] is [direct answer in 1-2 sentences, ≤60 words, no filler words].</p>
<!-- supporting detail follows -->
```

---

### 2. sameAs Entity Disambiguation

AI models use `sameAs` to resolve which real-world entity your content is about. Without it, citations may be attributed to the wrong organization or person.

**Pass condition:** `Organization` or `Person` schema includes `sameAs` array with ≥1 link to an authoritative external identifier (Wikipedia, Wikidata, LinkedIn company page, Crunchbase, Twitter/X profile).

**Detection:**
```bash
grep -i "sameAs" page.html
```

**Fix template:**
```json
{
  "@type": "Organization",
  "name": "Acme Corp",
  "sameAs": [
    "https://en.wikipedia.org/wiki/Acme_Corp",
    "https://www.wikidata.org/wiki/Q12345",
    "https://linkedin.com/company/acme-corp",
    "https://twitter.com/acmecorp"
  ]
}
```

---

### 3. dateModified Freshness

Perplexity, ChatGPT with Browse, and Google AI Overviews heavily rank freshness. A page with no `dateModified` is treated as potentially stale.

**Pass condition:**
- `dateModified` present in JSON-LD schema
- For articles/news/blog posts: `dateModified` within last 90 days
- Visible date on page (not only hidden in schema)

**Detection:**
```bash
grep -i "dateModified\|datePublished\|<time" page.html
```

**Fail patterns:**
- No date in schema at all
- Only `datePublished` but never updated
- Date in schema but not visible on page

**Fix:** Add `dateModified` to Article/BlogPosting schema and display a "Last updated: [date]" line near the article header.

---

### 4. Speakable Schema (SpeakableSpecification)

Marks specific content sections for voice assistants (Google Assistant), AEO surfaces, and AI systems that look for explicitly flagged "answer" content. Google uses this for news-to-audio features.

**Pass condition:** `SpeakableSpecification` present in schema, pointing to the main answer section via `cssSelector` or `xpath`.

**Detection:**
```bash
grep -i "speakable\|SpeakableSpecification" page.html
```

**Fix template (add inside Article or WebPage schema):**
```json
{
  "@context": "https://schema.org",
  "@type": "Article",
  "speakable": {
    "@type": "SpeakableSpecification",
    "cssSelector": [".article-headline", ".article-summary"]
  },
  "headline": "Article Title",
  "url": "https://example.com/article"
}
```

Note: Speakable is especially impactful for news sites and long-form articles. For SaaS/landing pages, FAQ schema achieves similar results.

---

### 5. Brand Name Consistency

AI entity resolution fails when brand name differs across surfaces. ChatGPT and Perplexity may cite "Acme" for one result and "Acme Corp" for another, splitting citation authority.

**Pass condition:** The brand name is identical (same capitalization, no abbreviations) across all of:
- `<title>` tag
- `<h1>` (homepage)
- `Organization.name` in JSON-LD
- `# Title` line in llms.txt
- `og:site_name` meta tag
- Footer copyright text

**Detection:**
```bash
grep -oiE '(og:site_name|<title>|"name":)[^<"]*' page.html | head -10
```

**Flag:** Any mismatch between 2+ surfaces = Medium issue. Provide a table showing each surface and the name found.

---

## Scoring Formula

```
Category Score = 100 - sum(deductions for triggered checks, min 0)

Overall Score = (AI_Crawler × 0.30) + (Citability × 0.20) + (TechSEO × 0.20) + (Schema × 0.10) + (Security × 0.20)

Grade: A=90-100, B=80-89, C=70-79, D=60-69, F=<60
```

For cross-page audits: use the median score across pages, with critical issues on any page dragging the overall score down.
