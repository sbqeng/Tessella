#!/usr/bin/env bash
# Fetch Mosaic Market, the demo shop Tessella is shown on, into examples/demo_shop.
#
#   bash scripts/get-demo-shop.sh            the version Tessella's CI is tested against
#   bash scripts/get-demo-shop.sh master     any branch, tag or commit of the shop
#
# The folder is git-ignored here, so the shop keeps its own history, and from inside it
# Tessella still finds this repository's models in .tessella/models. Files the shop does
# not track (your tessella.yaml, .tessella, reports, logs) are left as they are.
set -euo pipefail
cd "$(dirname "$0")/.."

SHOP_URL="https://github.com/sbqeng/mosaic-market"
# Keep in step with the shop's ref in .github/workflows/ci.yml.
SHOP_REF="e09597df71e8a5c5fbcc3c8dbd27f055e91a6f9a"
FOLDER="examples/demo_shop"

ref="${1:-$SHOP_REF}"
mkdir -p "$FOLDER"
if [ ! -d "$FOLDER/.git" ]; then
  git -C "$FOLDER" init -q
  git -C "$FOLDER" remote add origin "$SHOP_URL"
fi
git -C "$FOLDER" fetch -q origin "$ref"
git -C "$FOLDER" checkout -q FETCH_HEAD
echo "Mosaic Market $(git -C "$FOLDER" rev-parse --short HEAD) is in $FOLDER"
