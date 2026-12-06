# Search discovery status

Store: https://itsxwang.github.io/cash-register/
Property in Google Search Console (URL-prefix): `https://itsxwang.github.io/cash-register/`
Verified via HTML file `site/google9f09114e25b7f264.html` (already committed; do not remove).

## 2026-12-06 fixes

- **Sitemap was broken for Google.** GSC showed the sitemap submitted 2026-11-29 with status
  "Couldn't fetch", 0 discovered pages — while the file itself returned HTTP 200 and valid XML.
  Re-submitted `sitemap.xml` on 2026-12-06; Google has not re-read it yet.
- **Sitemap was missing the two revenue pages.** Added
  `tools/agency-audit-white-label/` (priority 0.95) and `tools/mcp-private-report/` (0.9).
  Sitemap now has 14 URLs; deploy confirmed live 2026-12-06T05:40Z.
- **IndexNow submitted** all 14 URLs at ~05:34Z with key
  `f1716ad68b7543aaad3fb5183d77e8a5` (key file live at
  `/cash-register/f1716ad68b7543aaad3fb5183d77e8a5.txt`). Response: HTTP 200.
  This feeds Bing, DuckDuckGo and ChatGPT search.
- **URL Inspection requests** ("priority crawl queue"): the `$149` audit landing and the `$19`
  MCP private report page. The store homepage was already on Google; deeper pages were not.

## Next checks

1. In 24–48h, open GSC → Sitemaps. If still "Couldn't fetch", inspect
   `https://itsxwang.github.io/cash-register/sitemap.xml` in URL Inspection and read the fetch error.
2. Check GSC → Pages for indexed count. Expect the tool/landing pages to appear after the
   sitemap is read.
3. Re-run IndexNow only when pages are added or materially changed (not on a schedule — repeated
   submissions of unchanged URLs are against IndexNow guidance).
4. The MCP Health Index (https://itsxwang.github.io/mcp-health/) is already indexed and every
   server page links to the `$19` checkout; that funnel needs no SEO work.
