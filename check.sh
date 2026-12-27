#!/usr/bin/env bash
# Build the proof entry point, audit its coverage and replay its entire import closure.
set -euo pipefail
cd "$(dirname "$0")"
export LEAN_NUM_THREADS="${LEAN_NUM_THREADS:-2}"
lean --version
lake build Obstructions
lake env lean scripts/Audit.lean
lake env leanchecker -v --fresh Obstructions
