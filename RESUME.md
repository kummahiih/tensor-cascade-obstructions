# Version 2 progress

Continue on revision/v2, based on the unmerged PR 2 tip. See
[the historical audit](verification/HISTORY.md). Version 1 remains the
only published edition observed. No submission or agreement has been made.

The first new proof is Obstructions/Lengths.lean. Run `lake exe cache get Mathlib/Analysis/SpecialFunctions/Log/Basic.lean` and `lake build` using
Lean 4.34.0 and the pinned Mathlib 4.34.0. The source compiled locally.

Remaining work includes integrating the graph, cascade and reversal proofs,
checking the printed tableau tests, revising the paper and response, generating
the full claim inventory, auditing every module from a clean checkout, freezing
the proof commit, and preparing the revision for author approval.
