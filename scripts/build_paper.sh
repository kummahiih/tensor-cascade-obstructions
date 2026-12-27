#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../paper"
export SOURCE_DATE_EPOCH=1798372800
export FORCE_SOURCE_DATE=1
job=tensor-cascade-obstructions-v2
compile_pdf() {
  pdflatex -halt-on-error -interaction=nonstopmode -jobname="$job" tensor-cascade-obstructions.tex
}
compile_pdf
bibtex "$job"
compile_pdf
compile_pdf
if grep -E 'undefined|multiply defined|Overfull|Rerun to get|LaTeX Warning|Package .* Warning' "$job.log"; then
  exit 1
fi
pdfinfo "$job.pdf"
