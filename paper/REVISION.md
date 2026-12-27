# Changes following the review of version 1

The [certXiv record](https://certxiv.org/abs/certxiv:2612.00183v1) contains the provisional review and the independent replay for the published edition. This note identifies the changes in the [revised manuscript](tensor-cascade-obstructions.tex). Theorem numbers 1–11 are unchanged.

## Physical meaning of the connection

The abstract now separates general graphs of rational coordinate changes from stopped-clock exchanges in an initialized cascade. Proposition 12 answers the corresponding realization question for reversal of three labelled sections. Two sets of primes cover the designated primes, and a set of tests can share a walk precisely when it lies in one of those sets. The converse constructs positive rational odds and a single pair of integral endpoints that realizes both supports, even under the uniform test on all endpoint pairs.

The eight maximal restrictions of Theorem 2 therefore rule out a three-section reversal realization. The question about needing three branches for longer cascades remains open.

## Proofs and exposition

| Review point | Change |
| --- | --- |
| Real lengths and ties in §2 | A finite rounding proof replaces the choice of a rational basis. [Rounding](../Obstructions/Rounding.lean) verifies the argument starting from the two integer gap bounds. |
| Category equations in §2.1 | Forward and strict arrows are defined first. [Equations](../Obstructions/Equations.lean) constructs the exposed interfaces, closes the terms and checks the two edge differences. |
| Uniformity on the full endpoint group in §4 | [Endpoint](../Obstructions/Endpoint.lean) constructs the residue representatives and the scaled axes, then proves the equivalence between a finite denominator test and the test for all compatible sources. |
| General cascade in §5.2 | [Basis](../Obstructions/Basis.lean) proves linearity, inversion and composition. [Descent](../Obstructions/Descent.lean) derives prime-local closure and the uniform path bound from the valuation ordering. |
| Integral targets in Theorem 10 | The explicit integer matrix sending a target back to its source is proved in [Cascade.target_to_source](../Obstructions/Cascade.lean). |
| Actual filter restrictions in §6.1 | [TwoFaces](../Obstructions/TwoFaces.lean) checks the first move for arbitrary walks, the prime cover and the construction of prescribed supports. |

## Sources and scope

- The published [Mallows–Vanderbei paper](https://cs.uwaterloo.ca/journals/JIS/VOL18/Vanderbei/vand3.pdf#page=5) appeared in 2015. Theorem 2 is a counterexample to the sufficiency of the printed patterns when tested on selected rows and columns. It leaves the reported total of realizable tableaux unchanged.
- Section 1.1 distinguishes section ordering, retiming and recovery of initial states. Section 4 locates the gcd argument in the usual local criterion for vanishing in a quotient module.
- The [Wheeler preprint, Definition 2.5](https://arxiv.org/pdf/1605.08343#page=4) defines the prime divisor complex. [Ghrist, Gould and Lopez, Example 3, Figure 2](https://arxiv.org/pdf/2410.00315#page=5) shows a join of path values that no individual path attains. The bibliography adds the Baez–Erbele DOI.

## Reproducibility

The earlier manuscript linked to the [v1 proof commit](https://github.com/kummahiih/tensor-cascade-obstructions/tree/247ca5ffb8c1a1932b974f2922ad32ddbebe7b9b). The journal replayed [the v1 submission](https://github.com/kummahiih/tensor-cascade-obstructions/tree/086d0231135a2f34b6c8d5536add441bb55227ae). The revised §7.1 identifies the proof snapshot separately. The [checksum manifest](../PROOFS.sha256) covers the Lean sources, build configuration, pinned toolchain and audit scripts. The [replay script](../check.sh) uses a fresh kernel environment and checks compiled declarations instead of parsing source lines.
