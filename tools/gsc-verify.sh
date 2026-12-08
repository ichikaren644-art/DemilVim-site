#!/usr/bin/env sh
# Enable Google Search Console verification.
#
# 1. Search Console -> Add property -> URL prefix
#    -> https://ichikaren644-art.github.io/DemilVim-site/
# 2. Choose "HTML tag" and copy the full <meta ...> tag (or just the token).
# 3. Run either:
#      sh tools/gsc-verify.sh '<meta name="google-site-verification" content="..." />'
#    or, to avoid shell quoting/wrapping:
#      cat > ~/gsc.txt        # paste the tag/token, Enter, then Ctrl-D
#      sh tools/gsc-verify.sh < ~/gsc.txt
#
# The script strips whitespace, validates that the token is 43 chars, updates
# index.html, then commits and pushes. A malformed token is refused.
set -eu
FILE="index.html"

if [ "$#" -ge 1 ]; then
  RAW="$1"
else
  RAW="$(cat)"
fi

TOKEN="$(printf '%s' "$RAW" | node -e '
let s = "";
process.stdin.on("data", d => s += d).on("end", () => {
  s = s.replace(/\s+/g, "");
  const m = s.match(/content=["\x27]([^"\x27]+)["\x27]/);
  process.stdout.write(m ? m[1] : s);
});')"

LEN="$(printf '%s' "$TOKEN" | wc -c | tr -d ' ')"
if [ "$LEN" -ne 43 ]; then
  echo "Refusing to use token: length is $LEN, expected 43." >&2
  echo "Re-copy the full <meta ...> tag from Search Console (use its copy button)." >&2
  exit 1
fi

node -e '
const fs = require("fs");
const token = process.argv[1];
const file = "index.html";
let html = fs.readFileSync(file, "utf8");
const tag = `<meta name="google-site-verification" content="${token}">`;
const re = /<!--\s*<meta name="google-site-verification" content="PASTE_GSC_TOKEN_HERE">\s*-->|<meta name="google-site-verification" content="[^"]*">/;
if (!re.test(html)) { console.error("No placeholder or existing tag found."); process.exit(1); }
fs.writeFileSync(file, html.replace(re, tag));
console.log("Set verification tag (43 chars).");
' "$TOKEN"

git add index.html
git commit -m "seo: verify Google Search Console"
git push
echo
echo "Pushed. Now click Verify in Search Console, then submit sitemap.xml and Request Indexing."
