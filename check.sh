#!/usr/bin/env bash
# Build the proof entry point, audit its coverage and replay its entire import closure.
set -euo pipefail
cd "$(dirname "$0")"
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-2}"
lean --version
sha256sum -c PROOFS.sha256
diff -u <(awk '{print $2}' PROOFS.sha256) <(printf "%s\n" Obstructions.lean Obstructions/*.lean check.sh lake-manifest.json lakefile.toml lean-toolchain scripts/Audit.lean | LC_ALL=C sort)
if [[ ! -f .lake/packages/mathlib/.lake/build/lib/lean/Mathlib/Analysis/SpecialFunctions/Log/Basic.olean ]]; then
  lake exe cache get Mathlib.Analysis.SpecialFunctions.Log.Basic
fi
lake build Obstructions
lake env lean scripts/Audit.lean
lake env leanchecker -v --fresh Obstructions
