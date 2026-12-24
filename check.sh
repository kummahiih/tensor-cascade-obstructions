#!/usr/bin/env bash
# Replay every project module. Then audit each public theorem in the source files.
set -euo pipefail
cd "$(dirname "$0")"
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-2}"
lean --version
lake build
lake env leanchecker -v Obstructions
scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT
{
  echo "import Obstructions"
  awk '/^namespace / { ns=$2 }
       /^theorem / { print "#print axioms " ns "." $2 }' Obstructions/*.lean
} >"$scratch/Audit.lean"
lake env lean "$scratch/Audit.lean" | tee "$scratch/report"
python3 - "$scratch" <<'PY'
from pathlib import Path
import re, sys
root = Path(sys.argv[1])
requested = (root / "Audit.lean").read_text().count("#print axioms ")
answers = re.findall(r"^'([^']+)' (?:does not depend on any axioms|depends on axioms: \[([^\]]*)\])",
                     (root / "report").read_text(), re.M)
if not answers or len(answers) != requested:
    sys.exit(f"Expected {requested} reports, found {len(answers)}")
for name, raw in answers:
    extra = {a.strip() for a in raw.split(",")} - {"", "propext", "Classical.choice", "Quot.sound"}
    if extra:
        sys.exit(f"Unexpected dependencies in {name}: {extra}")
print(f"Verified the axiom reports for {requested} public theorems.")
PY
