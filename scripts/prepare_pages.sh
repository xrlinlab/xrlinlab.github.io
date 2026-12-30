#!/usr/bin/env bash
set -euo pipefail

# Run from the repository root, with a fresh output directory.
source_dir="${1:?source directory required}"
output_dir="${2:?output directory required}"
mode="$(< maintenance-mode.txt)"
case "$mode" in
  on|off) ;;
  *) echo "maintenance-mode.txt must contain on or off" >&2; exit 1 ;;
esac

# A fresh directory is essential: never leave a previous site's files in it.
mkdir "$output_dir"

if [[ "$mode" == on ]]; then
  cp scripts/maintenance.html "$output_dir/index.html"
  cp scripts/maintenance.html "$output_dir/404.html"
  touch "$output_dir/.nojekyll"
  if [[ -f CNAME ]]; then cp CNAME "$output_dir/CNAME"; fi
  echo "Maintenance artifact: only maintenance pages and hosting metadata."
elif [[ "$source_dir" == "." ]]; then
  cp ./*.html .nojekyll "$output_dir/"
  cp -R assets "$output_dir/assets"
else
  cp -R "$source_dir/." "$output_dir/"
fi

# WeCom domain ownership verification is hosting metadata and remains available in maintenance mode.
if [[ -f "WW_verify_5CSBRZfGd4fedXhT.txt" ]]; then
  cp "WW_verify_5CSBRZfGd4fedXhT.txt" "$output_dir/"
fi
