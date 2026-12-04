#!/usr/bin/env bash
# Post-render (see _quarto.yml): copy luq-tchi into the rendered site for local preview.
#
# In production luq-tchi is served from its own repo (github.com/luqmanblukman/luq-tchi) by
# GitHub Pages at /luq-tchi/, and the About page's Pet tab embeds it from there. Locally that
# path doesn't exist, so if a checkout sits next to this repo, copy the files the game needs
# into _site/luq-tchi/. In CI there is no checkout and this does nothing.
set -euo pipefail
src="$(dirname "$0")/../../luq-tchi"
out="${QUARTO_PROJECT_OUTPUT_DIR:-_site}/luq-tchi"
[ -f "$src/index.html" ] || exit 0
rm -rf "$out"
mkdir -p "$out/assets"
cp "$src/index.html" "$src/style.css" "$out/"
cp -R "$src/src" "$out/src"
cp -R "$src/assets/sprites" "$out/assets/sprites"
echo "local-luq-tchi: copied ../luq-tchi into $out (local preview only)"
