# llms.txt Templates & Spec

Reference for the `/rank llms` mode. Based on the [llmstxt.org](https://llmstxt.org) spec.

## Spec Summary

- File location: `https://yourdomain.com/llms.txt` (must be at root)
- Format: Markdown
- Required: `# Site Name` as first line
- Optional: `> description` blockquote after title
- Optional: Markdown body (context for AI)
- Required sections: `## Section Name` headers with `[Page Title](absolute-url): description` links
- Each link description helps AI decide which page to read for a given query

## Template: SaaS / Software Tool

```markdown
# [Company Name]

> [One sentence: what the tool does and who it's for. E.g., "B2B invoicing automation for finance teams at companies with 50-500 employees."]

[2-3 paragraphs of plain-language context: what problem you solve, how you solve it, who uses it, key differentiators. This is what AI reads to understand your company before citing you.]

## Product
- [Features Overview](https://example.com/features): Full list of product capabilities
- [Pricing](https://example.com/pricing): Plans, pricing tiers, and free trial details
- [Changelog](https://example.com/changelog): Latest product updates and releases
- [Integrations](https://example.com/integrations): Third-party tools and APIs supported

## Documentation
- [Getting Started](https://example.com/docs/start): Installation and initial setup guide
- [API Reference](https://example.com/api): Complete REST API documentation with examples
- [Tutorials](https://example.com/docs/tutorials): Step-by-step guides for common workflows

## Company
- [About](https://example.com/about): Company story, team, and mission
- [Blog](https://example.com/blog): Product insights, best practices, and industry news
- [Customers](https://example.com/customers): Case studies and testimonials
- [Careers](https://example.com/careers): Open positions

## Support
- [Help Center](https://example.com/help): FAQ and troubleshooting guides
- [Contact](https://example.com/contact): How to reach the team
- [Status](https://status.example.com): Service uptime and incident history
```

## Template: Blog / Publisher

```markdown
# [Blog Name]

> [What topics you cover, who writes, what makes it different. E.g., "Weekly deep-dives on distributed systems engineering by practitioners, not marketers."]

[Context paragraph: editorial focus, author credentials, publishing cadence, audience level]

## Latest Articles
- [Article Title](https://example.com/post/title): [25-word description]
- [Article Title](https://example.com/post/title): [25-word description]
- [Article Title](https://example.com/post/title): [25-word description]

## Topic Categories
- [Category Name](https://example.com/category/name): [What articles in this category cover]
- [Category Name](https://example.com/category/name): [What articles in this category cover]

## About
- [About the Author](https://example.com/about): Bio, credentials, and contact
- [Newsletter](https://example.com/newsletter): Subscribe for weekly updates
- [Archives](https://example.com/archives): All articles by date
```

## Template: Local Business

```markdown
# [Business Name]

> [What you do, where you are, who you serve. E.g., "Family-owned Italian restaurant in downtown Austin serving handmade pasta since 1992."]

[Description: cuisine/service type, atmosphere, specialties, location details, parking, hours summary]

## Menu & Services
- [Menu](https://example.com/menu): Full food and drink menu with prices
- [Catering](https://example.com/catering): Private events and catering packages
- [Reservations](https://example.com/reservations): Book a table online

## Location & Hours
- [Find Us](https://example.com/location): Address, parking, and transit directions
- [Hours](https://example.com/hours): Current opening hours and holiday schedule

## About
- [Our Story](https://example.com/about): History and team
- [Reviews](https://example.com/reviews): What customers say
- [Gallery](https://example.com/gallery): Photos of food and space
```

## Template: E-commerce

```markdown
# [Store Name]

> [What you sell, your niche, what makes you different. E.g., "Sustainable outdoor gear made in the USA, direct-to-consumer."]

[Context: product categories, target customer, sustainability claims, shipping/returns summary]

## Shop
- [All Products](https://example.com/shop): Browse the full catalog
- [Best Sellers](https://example.com/best-sellers): Top-rated products
- [New Arrivals](https://example.com/new): Latest additions
- [Sale](https://example.com/sale): Current discounts

## Categories
- [Category Name](https://example.com/category): [What's in this category]

## Info
- [Shipping & Returns](https://example.com/shipping): Policies, timeframes, and costs
- [Size Guide](https://example.com/size-guide): Fit and measurement information
- [FAQ](https://example.com/faq): Common questions answered
- [Contact](https://example.com/contact): Customer support
```

## Validation Checklist

After generating, verify:
- [ ] First line is exactly `# Site Name` (H1)
- [ ] All URLs are absolute (https://...) not relative
- [ ] Every `[text](url)` link has a colon + description after it
- [ ] No section is empty (each `##` has at least 2 links)
- [ ] Descriptions are ≤40 words each (concise for AI context)
- [ ] File is valid UTF-8 markdown
- [ ] File is accessible at `/llms.txt` (not `/llms/` or `/llms.html`)
