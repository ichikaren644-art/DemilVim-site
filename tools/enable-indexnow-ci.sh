#!/usr/bin/env sh
# Enable the IndexNow GitHub Actions workflow.
#
# GitHub refuses to let an OAuth token without the `workflow` scope push files
# under .github/workflows/. Grant it once, then run this script:
#
#   gh auth refresh -s workflow
#   sh tools/enable-indexnow-ci.sh
set -eu
if ! gh auth status 2>&1 | grep -q "'workflow'"; then
  echo "Your gh token lacks the 'workflow' scope."
  echo "Run this first (it opens a browser/device-code prompt):"
  echo
  echo "    gh auth refresh -s workflow"
  echo
  echo "Then re-run: sh tools/enable-indexnow-ci.sh"
  exit 1
fi
mkdir -p .github/workflows
cp tools/indexnow.workflow.yml .github/workflows/indexnow.yml
git add .github/workflows/indexnow.yml
git commit -m "ci: submit to IndexNow on push"
git push
echo "IndexNow CI enabled."
