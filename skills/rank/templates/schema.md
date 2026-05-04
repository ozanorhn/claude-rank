# JSON-LD Schema Templates

Reference for the `/rank schema` mode. All templates follow Google's structured data guidelines.

## How to Embed

Place inside `<head>`:
```html
<script type="application/ld+json">
{ ... your schema here ... }
</script>
```

Multiple schemas on one page = multiple `<script>` blocks, or use a `@graph` array.

---

## Organization + WebSite (every site should have this)

```json
{
  "@context": "https://schema.org",
  "@graph": [
    {
      "@type": "Organization",
      "@id": "https://example.com/#org",
      "name": "Company Name",
      "url": "https://example.com",
      "logo": {
        "@type": "ImageObject",
        "url": "https://example.com/logo.png",
        "width": 200,
        "height": 60
      },
      "sameAs": [
        "https://twitter.com/yourhandle",
        "https://linkedin.com/company/yourco",
        "https://github.com/yourco"
      ]
    },
    {
      "@type": "WebSite",
      "@id": "https://example.com/#website",
      "url": "https://example.com",
      "name": "Company Name",
      "publisher": {"@id": "https://example.com/#org"},
      "potentialAction": {
        "@type": "SearchAction",
        "target": "https://example.com/search?q={search_term_string}",
        "query-input": "required name=search_term_string"
      }
    }
  ]
}
```

---

## Article / Blog Post

```json
{
  "@context": "https://schema.org",
  "@type": "Article",
  "headline": "Article Title Here (max 110 characters)",
  "description": "Meta description or article summary (120-160 chars)",
  "url": "https://example.com/blog/article-slug",
  "datePublished": "2025-01-15T09:00:00+00:00",
  "dateModified": "2025-03-20T14:30:00+00:00",
  "author": {
    "@type": "Person",
    "name": "Author Full Name",
    "url": "https://example.com/author/name",
    "sameAs": "https://twitter.com/authorhandle"
  },
  "publisher": {
    "@type": "Organization",
    "name": "Publication Name",
    "logo": {
      "@type": "ImageObject",
      "url": "https://example.com/logo.png"
    }
  },
  "image": {
    "@type": "ImageObject",
    "url": "https://example.com/images/article-cover.jpg",
    "width": 1200,
    "height": 630
  },
  "mainEntityOfPage": {
    "@type": "WebPage",
    "@id": "https://example.com/blog/article-slug"
  }
}
```

---

## SoftwareApplication (SaaS tools)

```json
{
  "@context": "https://schema.org",
  "@type": "SoftwareApplication",
  "name": "App Name",
  "description": "What the app does in one or two sentences.",
  "url": "https://example.com",
  "applicationCategory": "BusinessApplication",
  "operatingSystem": "Web, iOS, Android",
  "offers": {
    "@type": "Offer",
    "price": "0",
    "priceCurrency": "USD",
    "description": "Free plan available. Pro from $29/month."
  },
  "screenshot": "https://example.com/screenshots/dashboard.png",
  "featureList": "Feature one, Feature two, Feature three",
  "softwareVersion": "3.0",
  "publisher": {
    "@type": "Organization",
    "name": "Company Name",
    "url": "https://example.com"
  }
}
```

---

## LocalBusiness

```json
{
  "@context": "https://schema.org",
  "@type": "LocalBusiness",
  "name": "Business Name",
  "description": "What the business does.",
  "url": "https://example.com",
  "telephone": "+1-555-123-4567",
  "email": "hello@example.com",
  "address": {
    "@type": "PostalAddress",
    "streetAddress": "123 Main Street",
    "addressLocality": "City",
    "addressRegion": "CA",
    "postalCode": "90210",
    "addressCountry": "US"
  },
  "geo": {
    "@type": "GeoCoordinates",
    "latitude": 34.0522,
    "longitude": -118.2437
  },
  "openingHoursSpecification": [
    {
      "@type": "OpeningHoursSpecification",
      "dayOfWeek": ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"],
      "opens": "09:00",
      "closes": "18:00"
    }
  ],
  "image": "https://example.com/storefront.jpg",
  "priceRange": "$$"
}
```

---

## Product (E-commerce)

```json
{
  "@context": "https://schema.org",
  "@type": "Product",
  "name": "Product Name",
  "description": "Product description.",
  "image": [
    "https://example.com/products/img1.jpg",
    "https://example.com/products/img2.jpg"
  ],
  "brand": {
    "@type": "Brand",
    "name": "Brand Name"
  },
  "sku": "SKU-12345",
  "offers": {
    "@type": "Offer",
    "url": "https://example.com/products/slug",
    "priceCurrency": "USD",
    "price": "49.99",
    "availability": "https://schema.org/InStock",
    "itemCondition": "https://schema.org/NewCondition",
    "seller": {
      "@type": "Organization",
      "name": "Store Name"
    }
  },
  "aggregateRating": {
    "@type": "AggregateRating",
    "ratingValue": "4.7",
    "reviewCount": "234"
  }
}
```

---

## FAQPage

```json
{
  "@context": "https://schema.org",
  "@type": "FAQPage",
  "mainEntity": [
    {
      "@type": "Question",
      "name": "What is [Product/Service]?",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "Complete answer text here. Can include HTML. Be thorough — this is what appears in Google's FAQ rich results and what AI systems cite."
      }
    },
    {
      "@type": "Question",
      "name": "How much does it cost?",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "Pricing details here."
      }
    }
  ]
}
```

---

## BreadcrumbList (add to every page)

```json
{
  "@context": "https://schema.org",
  "@type": "BreadcrumbList",
  "itemListElement": [
    {
      "@type": "ListItem",
      "position": 1,
      "name": "Home",
      "item": "https://example.com"
    },
    {
      "@type": "ListItem",
      "position": 2,
      "name": "Category",
      "item": "https://example.com/category"
    },
    {
      "@type": "ListItem",
      "position": 3,
      "name": "Current Page Title",
      "item": "https://example.com/category/page"
    }
  ]
}
```

---

## Speakable (GEO / AEO — mark answer content for voice & AI)

Add inside an `Article` or `WebPage` schema. Points AI systems and voice assistants to the "answer" section.

```json
{
  "@context": "https://schema.org",
  "@type": "Article",
  "headline": "Article Title",
  "url": "https://example.com/article",
  "speakable": {
    "@type": "SpeakableSpecification",
    "cssSelector": [
      ".article-headline",
      ".article-summary",
      ".answer-block"
    ]
  },
  "datePublished": "2025-01-15T09:00:00+00:00",
  "dateModified": "2025-04-28T12:00:00+00:00",
  "author": {
    "@type": "Person",
    "name": "Author Name",
    "sameAs": "https://linkedin.com/in/authorname"
  },
  "publisher": {
    "@type": "Organization",
    "name": "Brand Name",
    "sameAs": [
      "https://en.wikipedia.org/wiki/Brand_Name",
      "https://linkedin.com/company/brand-name"
    ]
  }
}
```

**When to use:** Any article, blog post, or page with a defined "answer" section. The `cssSelector` values must match real CSS classes/IDs on your page.

---

## HowTo (for procedural content)

```json
{
  "@context": "https://schema.org",
  "@type": "HowTo",
  "name": "How to [Do X]",
  "description": "Learn how to [do X] in [timeframe].",
  "totalTime": "PT30M",
  "supply": [
    {"@type": "HowToSupply", "name": "Tool or resource needed"}
  ],
  "step": [
    {
      "@type": "HowToStep",
      "name": "Step 1 Title",
      "text": "Full explanation of this step.",
      "image": "https://example.com/step1.jpg",
      "url": "https://example.com/how-to#step-1"
    },
    {
      "@type": "HowToStep",
      "name": "Step 2 Title",
      "text": "Full explanation of this step."
    }
  ]
}
```
