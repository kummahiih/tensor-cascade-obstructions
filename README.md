# Local-to-Global Obstructions in Tensor Filtrations and Digital Filter Cascades

**Pauli Rikula · Research draft · 24 December 2026**

[Manuscript](paper/tensor-cascade-obstructions.tex) · [Bibliography](paper/references.bib) · [Proof entry point](Obstructions.lean) · [Verification workflow](.github/workflows/replay.yml)

Which tests can share a witness? In a tensor order the witness is one pair of score lists. In an initialized cascade it is one route through section orders. The paper represents all jointly feasible restrictions by a graph of scalar charts. It then studies the more constrained case where each move has to exchange adjacent sections and preserve the initialized output.

The proofs and manuscript are self-contained. No data downloads, generated certificates, external Lean packages or numerical solvers are required. The only Lean imports outside this project are from the pinned toolchain.

## Reproduce the proofs

Use Lean 4.34.0 with Lake. An installation managed by elan reads [lean-toolchain](lean-toolchain) automatically. Run the following in the project root.

```sh
lake build
lake env leanchecker -v Obstructions
```

For the build, replay and public theorem dependency audit together, use Bash and Python 3.

```sh
bash check.sh
```

The script generates `#print axioms` queries for the public theorem declarations and checks each report against `propext`, `Classical.choice` and `Quot.sound`. The current proofs contain no admitted steps or project-defined axioms. To replay the complete imported environment into a fresh kernel environment as an additional check, run the following command after the build.

```sh
lake env leanchecker -v --fresh Obstructions
```

The evidence targets TCB-0 kernel replay. External certification and editorial review are separate steps. The proof revision cited in the paper is [247ca5ffb8c1a1932b974f2922ad32ddbebe7b9b](https://github.com/kummahiih/tensor-cascade-obstructions/tree/247ca5ffb8c1a1932b974f2922ad32ddbebe7b9b).

## Where to start

All theorem names below are in the namespace `Obstructions`. The right-hand column gives a selection of entry points in each module.

| Claim | Lean module and declarations |
| --- | --- |
| Balanced lists, the strict 4 × 4 table and every proper rectangle | [Tensor](Obstructions/Tensor.lean) · `cancellation`, `table_strict`, `witness_iff` |
| The closed graph tests in the category equations | [Equations](Obstructions/Equations.lean) · `certificate_iff` |
| Complementary prime supports and facet covers | [Transfer](Obstructions/Transfer.lean) · `joint_iff`, `split_iff_cover` |
| Realization of any finite downward-closed family, necessity of facets and the eight-vertex bound | [Link](Obstructions/Link.lean) · `realize`, `necessary`, `tensor_transfer`, `eight_routes`, `eight_vertices` |
| Clearing physical entries simultaneously | [Weights](Obstructions/Weights.lean) · `least_positive`, `route_iff` |
| Signed scalar coefficients and all attainable totals | [Scalar](Obstructions/Scalar.lean) · `plan_iff`, `local_iff` |
| Local routes and uniform recombination for lists of physical entries | [Routes](Obstructions/Routes.lean) · `totals`, `local_to_split` |
| Connecting orders using at most n(n−1) exchanges under descent closure | [Sorting](Obstructions/Sorting.lean) · `connected` |
| Unique rational clock intertwiner, exact reachability for odds 2, 3, 10 and the uniform 3 and −2 split | [Cascade](Obstructions/Cascade.lean) · `commutes_iff`, `all_paths_iff`, `endpoint_split`, `isolated` |
| Uniform reversal for three rational odds | [Reversal](Obstructions/Reversal.lean) · `Chart.upper_iff`, `Chart.lower_iff`, `two_routes` |
| Coordinate splitting, flat and nested domains and the physical five-edge execution | [Parity](Obstructions/Parity.lean) · `coordinate_split`, `flat_sink_iff`, `nested_sink_iff`, `execution_iff`, `no_swap_split` |

## Interpretation of the proofs

The tensor model starts from additive integer scores. Section 2 proves the reduction from the order of squared lengths. The graph test uses closed sets of directed edges and checks balance on a separate list. The restriction theorem takes a complete finite list of labels and an injective prime assignment. The support at a prime is defined by nondivisibility.

The route arithmetic takes finite lists of fractions. The manuscript explains why the physical coordinates of endpoint generators give exactly those lists. The sorting proof takes descent closure as a hypothesis. The suffix polynomial argument and the valuation check for arbitrary cascade length are written in Section 5. The three-label example checks the rational chart equations and all finite sequences of integer moves directly, including repeated orders. Rewrites occur between ticks. Future outputs are compared in exact rational arithmetic.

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
