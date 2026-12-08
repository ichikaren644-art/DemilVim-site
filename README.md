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
2. Choose **HTML tag** verification, copy the full `<meta ...>` tag (use the copy button).
3. Run one of these (the script validates the token is 43 characters):
   ```sh
   sh tools/gsc-verify.sh '<meta name="google-site-verification" content="..." />'
   # or, to avoid shell quoting/wrapping:
   cat > ~/gsc.txt        # paste the tag, Enter, Ctrl-D
   sh tools/gsc-verify.sh < ~/gsc.txt
   ```
4. Wait for the Pages deploy, then click **Verify** in Search Console.
5. Submit `https://ichikaren644-art.github.io/DemilVim-site/sitemap.xml`.
6. Use **URL Inspection → Request Indexing** on the homepage.

### Bing Webmaster Tools

Add the same URL at <https://www.bing.com/webmasters> and submit the same sitemap, or
just rely on IndexNow (run `sh tools/indexnow.sh`, or re-add the CI workflow below).
Bing feeds DuckDuckGo and several AI search tools.

### Optional: automate IndexNow on every push

A workflow file is not committed because the current `gh` token lacks the `workflow`
scope. The workflow is ready at `tools/indexnow.workflow.yml`; enable it with:

```sh
gh auth refresh -s workflow
sh tools/enable-indexnow-ci.sh
```
