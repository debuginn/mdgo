#!/bin/sh
# Check that mdgo renders its legacy homepage and publishes its local resources.
set -eu

repo=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT HUP INT TERM
mkdir -p "$work/site/themes" "$work/site/content/posts"
ln -s "$repo" "$work/site/themes/mdgo"
cat > "$work/site/config.toml" <<'CONFIG'
baseURL = "https://example.invalid/demo/"
title = "mdgo compatibility smoke"
theme = "mdgo"
CONFIG
cat > "$work/site/content/posts/example.md" <<'CONTENT'
+++
title = "Example article"
date = "2022-05-29"
tags = ["sample"]
+++

Example article body.
CONTENT

hugo_bin=${HUGO_BIN:-hugo}
"$hugo_bin" version
"$hugo_bin" --source "$work/site" --destination "$work/public"
test -s "$work/public/index.html"
font=mdui/icons/material-icons/material_2_icon_font.woff2
cmp "$repo/assets/js/common.js" "$work/public/js/common.js"
cmp "$repo/assets/$font" "$work/public/$font"
grep -Fq '/demo/js/common.js' "$work/public/index.html"
grep -Fq "/demo/$font" "$work/public/index.html"
printf 'mdgo homepage and local resource smoke test passed.\n'
