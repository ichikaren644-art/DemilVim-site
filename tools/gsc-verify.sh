#!/usr/bin/env sh
# Enable Google Search Console verification in one step.
#
# 1. Search Console -> Add property -> URL prefix
#    -> https://ichikaren644-art.github.io/DemilVim-site/
# 2. Choose "HTML tag", copy the token.
# 3. Run:  sh tools/gsc-verify.sh <TOKEN>
# 4. Click "Verify" in Search Console, then submit sitemap.xml and
#    request indexing for the homepage.
set -eu
[ $# -eq 1 ] || { echo "usage: sh tools/gsc-verify.sh <verification-token>"; exit 1; }
TOKEN="$1"
node -e '
const fs = require("fs");
const token = process.argv[1];
const file = "index.html";
let html = fs.readFileSync(file, "utf8");
const re = /<!-- <meta name="google-site-verification" content="PASTE_GSC_TOKEN_HERE"> -->/;
if (!re.test(html)) { console.error("Placeholder not found; already verified?"); process.exit(1); }
html = html.replace(re, `<meta name="google-site-verification" content="${token}">`);
fs.writeFileSync(file, html);
console.log("Added verification tag.");
' "$TOKEN"
git add index.html
git commit -m "seo: verify Google Search Console"
git push
echo
echo "Pushed. Now click Verify in Search Console, submit the sitemap, and request indexing."
