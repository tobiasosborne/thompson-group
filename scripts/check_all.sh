#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

max_lines="${MAX_LINES:-220}"
status=0

mapfile -t checked_files < <(
  {
    printf '%s\n' \
      AGENTS.md \
      CONVENTIONS.md \
      GLOSSARY.md \
      PRD.md \
      PROVENANCE.md \
      RESEARCH_NOTES.md \
      Project.toml \
      Manifest.toml \
      report.tex
    find docs handoff notes references scripts src test report \
      -type f \( \
        -name '*.jl' -o \
        -name '*.md' -o \
        -name '*.sh' -o \
        -name '*.tex' \
      \)
  } | sort -u
)

printf '== line counts <= %s ==\n' "$max_lines"
for file in "${checked_files[@]}"; do
  [ -f "$file" ] || continue
  lines=$(wc -l < "$file")
  if [ "$lines" -gt "$max_lines" ]; then
    printf 'line-count-fail: %s has %s lines, max %s\n' "$file" "$lines" "$max_lines" >&2
    status=1
  fi
done

if [ "$status" -ne 0 ]; then
  exit "$status"
fi

printf '== ascii scan ==\n'
if LC_ALL=C rg --files-with-matches '[^\x00-\x7F]' "${checked_files[@]}"; then
  printf 'ascii-fail: non-ASCII text found in project-authored files\n' >&2
  exit 1
fi

printf '== julia tests ==\n'
julia --project=. -e 'using Pkg; Pkg.test()'

printf '== H4 tessellation TikZ reproducibility ==\n'
tmp_tessellation=$(mktemp)
tmp_actions=$(mktemp)
tmp_pph4_actions=$(mktemp)
trap 'rm -f "$tmp_tessellation" "$tmp_actions" "$tmp_pph4_actions"' EXIT
julia --project=. scripts/generate_h4_tessellation.jl --output "$tmp_tessellation"
diff -u report/figures/h4-tessellation-neighborhood.tikz "$tmp_tessellation"

printf '== H4 generator-action TikZ reproducibility ==\n'
julia --project=. scripts/generate_h4_generator_actions.jl --output "$tmp_actions"
diff -u report/figures/h4-generator-actions.tikz "$tmp_actions"

printf '== PPH4 example-action TikZ reproducibility ==\n'
julia --project=. scripts/generate_pph4_example_actions.jl --output "$tmp_pph4_actions"
diff -u report/figures/pph4-example-actions.tikz "$tmp_pph4_actions"

printf '== report build ==\n'
scripts/check_report.sh

printf 'all checks passed\n'
