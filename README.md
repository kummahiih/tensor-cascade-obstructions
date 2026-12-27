# Local-to-Global Obstructions in Tensor Filtrations and Digital Filter Cascades

**Pauli Rikula · Version 2 · 27 December 2026**

[Read the paper](paper/tensor-cascade-obstructions-v2.pdf) · [LaTeX](paper/tensor-cascade-obstructions.tex) · [Bibliography](paper/references.bib) · [Review response](paper/REVISION.md) · [Proof correspondence](verification/COVERAGE.md)

At odds (2, 3, 10), reversing three initialized sections takes (9, 5, 0)
to (3, 1, 0). Either first move needs a fraction. The two shortest words
can instead carry three copies and minus two copies. Adding the results
before the next input recovers the required registers. Every three-section
reversal with positive rational odds has a two-word solution. The two
signed coefficients can be chosen before the compatible pair is known.

Proposition 12 characterizes exactly the prime sets one walk can serve
simultaneously. They are the subsets of either member of a two-set cover.
Every cover occurs, with the same odds and witness for individual and
uniform testing. Freely chosen scalar charts realize any finite nonempty
downward-closed family. Our strict 4 × 4 tensor table needs eight maximal
feasible sets and separates these models.

For longer cascades, one word per prime takes at most n(n−1) exchanges
uniformly on all compatible pairs. Finitely many such words allow signed
recombination. For any fixed finite catalogue, the minimum number of
active branches, when feasible, equals the size of a smallest sublist
whose weights have gcd one. Whether any two orders of four or more
sections require three branches remains open.

## Status and immutable inputs

[Version 2](https://certxiv.org/abs/certxiv:2612.00183v2) was published
on 27 December 2026 and earned **TCB-0 · Kernel-Verified**. The
[hosted replay](verification/HOSTED.md) checked all 37 proof modules.
All 64 author mappings and 15 of 26 automatic entries have individual
checks. The remaining 11 entries came from the earlier edition.
The [Version 2 AI review](https://certxiv.org/abs/certxiv:2612.00183v2#ai-review)
scored the article 80/100 and recommended minor revisions.
See the [review notes](verification/REVIEW-V2.md) and the separate
[Version 1 history](verification/HISTORY.md).

| Input | Snapshot |
|---|---|
| Proof revision cited in §7.1 and selected for the journal | [4f97313daf4a30ddcd1b557a48491f3ec37b88ab](https://github.com/kummahiih/tensor-cascade-obstructions/tree/4f97313daf4a30ddcd1b557a48491f3ec37b88ab) |
| Publication PDF, TeX and BibTeX | [66c2d5ec1f20f9070cd1c433d06b49aa4fd73f00](https://github.com/kummahiih/tensor-cascade-obstructions/tree/66c2d5ec1f20f9070cd1c433d06b49aa4fd73f00/paper) |
| Lean | 4.34.0, Linux x86-64 |
| Mathlib | v4.34.0, 5ed2965256430c3649e86755f9576b54eca72435 |

The paper is packaged after the proof commit so it can cite that commit
without a circular hash. Use the paper from the packaging revision and
the Lean files from the proof revision. Both share the [same manifest](PROOFS.sha256).
See [verification instructions and evidence](verification/README.md).

## Replay

From the repository root with the pinned Lean and Lake available, run

```bash
bash check.sh
```

This checks the manifest, obtains the Mathlib cache for the real logarithm
import when needed, builds the root library, audits every compiled project
constant and runs a fresh kernel replay. The first run requires network
access to the pinned dependencies. The inventory includes 1,810 constants
in 37 project modules. Of 1,075 theorem constants, 334 are public source
theorems. All axiom dependencies belong to the allowed set of
`propext`, `Classical.choice` and `Quot.sound`.

## Read and reproduce the results

The [correspondence](verification/COVERAGE.md) links 186 entries to exact
source passages and compiled types. It includes all twelve numbered
results, the transitions between them and the surviving keys from
Version 1. The [64 mappings](paper/claims.json) selected for the journal
use 64 distinct full declaration names. See the [individual outcomes](verification/hosted-checks.log)
and [journal evidence](https://certxiv.org/abs/certxiv:2612.00183v2#claims-heading).

| Topic | Main proofs | Further detail |
|---|---|---|
| Positive products, ties, certificates and deletions | [Lengths](Obstructions/Lengths.lean), [Equations](Obstructions/Equations.lean), [Patterns](Obstructions/Patterns.lean), [Tensor](Obstructions/Tensor.lean) | [Exact arithmetic diagnostics](verification/examples.log) |
| Rational charts, generated endpoint groups, walks and active terms | [ScalarChart](Obstructions/ScalarChart.lean), [ScalarPlans](Obstructions/ScalarPlans.lean), [ScalarMinimum](Obstructions/ScalarMinimum.lean) | [Scalar proofs](paper/scalar-notes.md) |
| Initialized ticks, suffixes, local words and recombination | [FilterClock](Obstructions/FilterClock.lean), [FilterSplit](Obstructions/FilterSplit.lean), [FilterMinimum](Obstructions/FilterMinimum.lean) | [Filter and parity proofs](paper/filter-notes.md) |
| Three-section walks and joint supports | [Physical](Obstructions/Physical.lean), [PhysicalSplit](Obstructions/PhysicalSplit.lean), [PhysicalWalk](Obstructions/PhysicalWalk.lean) | [Physical proofs](paper/physical-notes.md) |

Use Python 3.10 or later, Poppler, pdfLaTeX and BibTeX. The LaTeX source
uses Latin Modern, AMS packages, TikZ, booktabs, geometry, microtype,
titlesec, fancyhdr and hyperref. The build fixes the PDF date. Different
TeX distributions may produce different bytes.

```bash
bash scripts/build_paper.sh
python3 scripts/check_examples.py --certificates
python3 -B scripts/map_claims.py
python3 -B scripts/validate_release.py
```

The Python checks supplement the Lean proofs. ChatGPT and Codex assisted
with research, proofs, the manuscript and computation. Pauli Rikula
supplied the original article and the research questions and retains the
publication decision.
