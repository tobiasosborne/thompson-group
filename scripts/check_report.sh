#!/usr/bin/env bash
set -euo pipefail

max_lines=220
status=0

while IFS= read -r file; do
  lines=$(wc -l < "$file")
  if [ "$lines" -gt "$max_lines" ]; then
    printf 'line-count-fail: %s has %s lines, max %s\n' "$file" "$lines" "$max_lines" >&2
    status=1
  fi
done < <(printf '%s\n' report.tex report/*.tex)

if [ "$status" -ne 0 ]; then
  exit "$status"
fi

mkdir -p build/report
latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=build/report report.tex
