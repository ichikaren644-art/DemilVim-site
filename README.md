# DemilVim website

Install / landing page for **DemilVim** — Neovide for Android.

- Live site: <https://ichikaren644-art.github.io/DemilVim-site/>
- App repo: <https://github.com/ichikaren644-art/DemilVim>

Static HTML + CSS, served by GitHub Pages from `master` (see `.nojekyll`).

## SEO / indexing

Search engines have to discover the site before they can rank it. This repo ships:

- `robots.txt` (allow all + sitemap pointer)
- `sitemap.xml`
- JSON-LD (`SoftwareApplication` + `WebSite`) in `index.html`
- `9387d53b78795055d45102ff8c57018f.txt` — IndexNow key file
- `.github/workflows/indexnow.yml` — submits the homepage to IndexNow on every push

### One-time manual step: Google Search Console

The only step that cannot be automated is verifying ownership with Google, because it
is tied to *your* Google account:

1. Go to <https://search.google.com/search-console> → **Add property** → **URL prefix**
   → `https://ichikaren644-art.github.io/DemilVim-site/`.
2. Choose **HTML tag** verification, copy the token.
3. In `index.html`, replace `PASTE_GSC_TOKEN_HERE` and uncomment the
   `google-site-verification` meta tag.
4. Push, then click **Verify** in Search Console.
5. Submit `https://ichikaren644-art.github.io/DemilVim-site/sitemap.xml`.
6. Use **URL Inspection → Request Indexing** on the homepage.

### Bing Webmaster Tools

Add the same URL at <https://www.bing.com/webmasters> and submit the same sitemap, or
just rely on IndexNow (the workflow runs automatically). Bing feeds DuckDuckGo and
several AI search tools.
