# Version 2 progress

Continue on revision/v2, based on the unmerged PR 2 tip. See
[the historical audit](verification/HISTORY.md). Version 1 remains the
only published edition observed. No submission or agreement has been made.

Run `bash check.sh` with Lean 4.34.0. The dependency manifest pins Mathlib
4.34.0. The first workflow used a cache file path relative to the wrong
checkout. This revision uses the module name. The declaration audit now
avoids a notation conflict with Mathlib. Set OBSTRUCTIONS_TYPES to a file
path to export every public theorem type and its axioms.

The integrated proofs cover real lengths, printed patterns, arbitrary
matrix charts, cycle reduction, valuation sorting, initialized transport,
sharp reversal and classification. Remaining work includes the scalar
minimum, further parity checks, manuscript and response, exact claim
inventory, clean build and fresh replay, proof freeze, and author preview.
