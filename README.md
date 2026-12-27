# Local-to-Global Obstructions in Tensor Filtrations and Digital Filter Cascades

**Pauli Rikula · Revised manuscript · 24 December 2026**

[Published v1](https://certxiv.org/abs/certxiv:2612.00183v1) · [Revised LaTeX](paper/tensor-cascade-obstructions.tex) · [Bibliography](paper/references.bib) · [Revision notes](paper/REVISION.md) · [Proof entry point](Obstructions.lean)

A three-section digital filter can have integral states at both ends of a reversal even when either first exchange would make a register fractional. Two fixed routes with signed integer multipliers always suffice. Proposition 12 characterizes exactly which sets of primes can share a route. It also explains why the eight maximal restrictions of the 4 × 4 tensor example require more freedom than a three-section reversal allows.

## Reproduce the proofs

Check out the [proof revision cited in §7.1](https://github.com/kummahiih/tensor-cascade-obstructions/tree/fd84f49e61b363d1a29083bdca47e1cd1bcc0a8a) or use this checkout. Both carry the same [proof manifest](PROOFS.sha256). With Lean 4.34.0, Lake, Bash and GNU coreutils, run these commands from the repository root.

```sh
sha256sum -c PROOFS.sha256
bash check.sh
```

The check builds the root module, runs [the declaration audit](scripts/Audit.lean) and replays the root and its imports with `lake env leanchecker -v --fresh Obstructions`. No external Lean packages, data downloads, Python scripts or numerical solvers are required. The proofs use the bundled Init library. The audit uses Lean's own elaboration and environment APIs.

The audit checks every compiled declaration in each project proof module, including private and generated declarations. It rejects missing imports and axiom dependencies outside `propext`, `Classical.choice` and `Quot.sound`. The current count is 145 public source theorems. This count includes supporting lemmas. It is separate from the number of claims listed by an archive.

The [certXiv v1 record](https://certxiv.org/abs/certxiv:2612.00183v1#verification-record) reports TCB-0 for [the v1 submission commit](https://github.com/kummahiih/tensor-cascade-obstructions/tree/086d0231135a2f34b6c8d5536add441bb55227ae). The revised manuscript and its additional proofs await a separate archive replay.

## Where to start

All theorem names below are in the namespace `Obstructions`. The right-hand column gives a selection of entry points in each module.

| Claim | Lean module and declarations |
| --- | --- |
| Integer scores from sample gaps and translation to nonnegative scores | [Rounding](Obstructions/Rounding.lean) · `integer_fit`, `nonnegative` |
| Balanced lists, the strict 4 × 4 table and every proper rectangle | [Tensor](Obstructions/Tensor.lean) · `cancellation`, `table_strict`, `witness_iff` |
| Assembling and closing category equations | [Equations](Obstructions/Equations.lean) · `Term.edges_iff`, `closed_certificate` |
| Complementary prime supports and facet covers | [Transfer](Obstructions/Transfer.lean) · `joint_iff`, `split_iff_cover` |
| Realization of any finite downward-closed family, necessity of facets and the eight-vertex bound | [Link](Obstructions/Link.lean) · `realize`, `necessary`, `tensor_transfer`, `eight_routes`, `eight_vertices` |
| Uniform testing on the endpoint group from integer matrix rows | [Endpoint](Obstructions/Endpoint.lean) · `finite_test`, `route_iff` |
| Clearing physical entries simultaneously | [Weights](Obstructions/Weights.lean) · `least_positive`, `route_iff` |
| Signed scalar coefficients and all attainable totals | [Scalar](Obstructions/Scalar.lean) · `plan_iff`, `local_iff` |
| Local routes and uniform recombination for lists of physical entries | [Routes](Obstructions/Routes.lean) · `totals`, `local_to_split` |
| Connecting orders using at most n(n−1) exchanges under descent closure | [Sorting](Obstructions/Sorting.lean) · `connected` |
| Suffix coordinates, triangular inversion and path independence | [Basis](Obstructions/Basis.lean) · `readings_eq_iff`, `readings_decode`, `transport_comp` |
| Prime-local arithmetic, descent closure and a route for all compatible columns | [Descent](Obstructions/Descent.lean) · `row_swap`, `ratio_local`, `closed`, `uniform_route` |
| Unique rational clock intertwiner, exact reachability for odds 2, 3, 10 and the uniform 3 and −2 split | [Cascade](Obstructions/Cascade.lean) · `commutes_iff`, `target_to_source`, `all_paths_iff`, `endpoint_split`, `isolated` |
| Uniform reversal for three rational odds | [Reversal](Obstructions/Reversal.lean) · `Chart.upper_iff`, `Chart.lower_iff`, `two_routes` |
| Coordinate splitting, flat and nested domains and the physical five-edge execution | [Parity](Obstructions/Parity.lean) · `coordinate_split`, `flat_sink_iff`, `nested_sink_iff`, `execution_iff`, `no_swap_split` |
| Two covering sets of primes in a physical reversal | [TwoFaces](Obstructions/TwoFaces.lean) · `joint_iff`, `covers`, `exact_supports`, `realize` |

## Interpretation of the proofs

The text takes logarithms, chooses a real scale and bounds the floor errors. Lean uses the resulting inequalities on integer samples to preserve ties and strict comparisons simultaneously. The graph equations operate on closed edge sets. Balance still counts repeated arrows.

For general rational charts the inputs are coordinate matrices relative to the source, each given by integer rows over a positive common denominator. Lean constructs the finite test set and proves it works for the entire endpoint group. The passage to these matrices and the finite choice of simple routes are explained in the manuscript.

For each prime the labels are indexed in nondecreasing valuation order. Lean proves the local arithmetic and the descent condition for rational suffix readings. The three-section reversal results admit arbitrary walks. In Proposition 12 the same walk must satisfy every requested prime and every specified pair. All rewrites take place between ticks.

## Build the paper

Use a TeX Live installation with pdfLaTeX, BibTeX, Latin Modern, the AMS packages, PGF/TikZ and the standard LaTeX extra packages.

```sh
cd paper
pdflatex -halt-on-error tensor-cascade-obstructions.tex
bibtex tensor-cascade-obstructions
pdflatex -halt-on-error tensor-cascade-obstructions.tex
pdflatex -halt-on-error tensor-cascade-obstructions.tex
```

The PDF contains the statement-to-proof table and the pinned verification revision. ChatGPT and Codex assisted with the mathematical arguments, literature review, manuscript and Lean development.
