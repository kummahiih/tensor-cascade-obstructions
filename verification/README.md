# Verification record · Version 2

27 December 2026 · [Article](https://certxiv.org/abs/certxiv:2612.00183v1) · [Review response](../paper/REVISION.md)

## Local proof check

The [transcript](clean-replay.log) comes from a new detached Git worktree
at the exact public [proof commit](https://github.com/kummahiih/tensor-cascade-obstructions/commit/4f97313daf4a30ddcd1b557a48491f3ec37b88ab).
It started with no local project build products. Only pinned dependency
checkouts and their caches were reused. The initial and final status
commands cover tracked and untracked files outside Git's ignore rules.
The project build covered all 37 modules through the root import. The
fresh replay reads the import closure in a fresh environment. The
[GitHub job](https://github.com/kummahiih/tensor-cascade-obstructions/actions/runs/52111793686)
installed the pinned Lean release on a separate runner and [passed](github-actions.log).

Reproduce in a clean checkout of that revision, writing the optional
compiled inventory outside the worktree.

```bash
git rev-parse HEAD
git status --porcelain
lean --version
lake --version
sha256sum -c PROOFS.sha256
# Populate the pinned cache on a machine without a Mathlib build.
lake exe cache get Mathlib.Analysis.SpecialFunctions.Log.Basic
git -C .lake/packages/mathlib rev-parse HEAD
lake build
OBSTRUCTIONS_TYPES=../types.jsonl lake env lean scripts/Audit.lean
bash check.sh
git diff --exit-code
git status --porcelain
```

The [compiled audit](../scripts/Audit.lean) checks every constant,
including private definitions and generated declarations. It rejects a
local module missing from the import closure, a missing compiled name or
an additional axiom. The [manifest](../PROOFS.sha256) covers all 37 proof
modules plus the audit, check script, toolchain, Lake file and dependency
lock. The final command inside the check script is
`lake env leanchecker -v --fresh Obstructions`. The last line of the saved
transcript is printed only if the commands succeeded.

| Scope | Count |
|---|---:|
| Project modules including the import root | 37 |
| All project constants | 1,810 |
| Theorem constants including internal results | 1,075 |
| Public source theorems | 334 |
| No axiom dependencies among those 334 | 14 |
| Only propext | 16 |
| propext and Quot.sound | 35 |
| propext, Quot.sound and Classical.choice | 269 |

A separate [name resolution check](resolve.log) imports Obstructions
and runs Lean's `#check` once for each of the 186 results in the
[correspondence](COVERAGE.md). The [compiled types](declarations.jsonl)
also list axiom sets by full name. The counts measure different things.
The root itself introduces no public theorem.

## Packaging and manuscript

The PDF, source and bibliography are fixed at
[66c2d5ec1f20f9070cd1c433d06b49aa4fd73f00](https://github.com/kummahiih/tensor-cascade-obstructions/commit/66c2d5ec1f20f9070cd1c433d06b49aa4fd73f00).
The [field package](https://github.com/kummahiih/tensor-cascade-obstructions/commit/c0ce8b9dbd3705c70a568763396403dbb963b9b7)
adds the mapping, validation, scripts and documentation. Later packaging
includes the replay evidence and the form helper. The Git difference
from the proof snapshot is limited to manuscript, documentation,
validation, mapping data and logs. No Lean file or proof input changes.
From this branch the following comparison must give no proof difference.

```bash
proof=4f97313daf4a30ddcd1b557a48491f3ec37b88ab
git diff --name-status "$proof" HEAD
git diff --exit-code "$proof" HEAD -- Obstructions.lean Obstructions/ \
  PROOFS.sha256 scripts/Audit.lean lake-manifest.json lakefile.toml \
  lean-toolchain check.sh .github/workflows/
git show "${proof}:PROOFS.sha256" | sha256sum -c -
```

The paper was built by pdfLaTeX, BibTeX and two more pdfLaTeX runs.
The final log has no unresolved citations or references and no overfull
boxes. All 15 rendered pages were viewed after the last rebuild, including
the diagrams, formulas, table, headers, footers and references. No
watermark, unwanted status label or clipping was visible. The PDF
retrieved from GitHub matched the local bytes. The [package checks](validation.log)
include SHA-256 digests, a text and metadata scan, 31 labels, 54
cross-references, 15 bibliography entries, 64 unique selected names and
the exact UTF-8 ranges. The [source checks](citations.log) record title
and DOI metadata where available. See the [response](../paper/REVISION.md)
for substantive locators and limits. [Numerical diagnostics](examples.log)
use exact arithmetic and do not replace formal arguments.

## Revision fields and subsequent verification

[revision.json](revision.json) is a credential-free field package for
the existing article. The PDF is identified by its path and separate
commit. The website takes the file itself. No publication consent or
verification code is recorded. The [form helper](../scripts/prepare_form.py)
only prepares and checks the controls. It [passed an offline browser test](form-test.log)
on the public revision HTML retrieved on 27 December. The fields also
validated against the ReviseRequestPreview schema from the
[API specification](https://certxiv.org/api/openapi.json). This check
did not use the authenticated preview service. To restore the fields in a fresh
browser on a machine with Python Playwright and its Chromium installed,
run `python3 scripts/prepare_form.py` from the package checkout. The
author handles access, the agreement and the final button. Closing the
browser loses unsubmitted edits.

The [journal instructions](https://certxiv.org/submit) describe a root
Lean 4 project, compiled modules, dependency inspection and kernel
replay. The [claim specification](https://certxiv.org/developers#author-claims)
permits 64 mappings and requires exact passages and names. The project
requests TCB-0. Downloading Mathlib, runner resources, the journal's
interpretation of the bibliography and its own per-name check results
remain subject to the hosted run. No Version 2 result has been issued.
The [history](HISTORY.md) reports only the earlier edition.
