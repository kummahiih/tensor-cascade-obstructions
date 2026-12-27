# Version 2 · Response to the reviews of Version 1

27 December 2026 · Pauli Rikula

The [public review record](https://certxiv.org/abs/certxiv:2612.00183v1#ai-review)
contains two assessments of Version 1. The primary review of 26 December
(`rev-2772897342a0`) superseded the provisional review of 24 December
(`rev-3eb2e7cf196d`). Both concern the same article. This response addresses
the primary review first and identifies the additional changes prompted
by the earlier report. Passage numbers refer to the
[Version 2 manuscript](tensor-cascade-obstructions.tex). Lean names below
omit the common prefix `Obstructions.`.

## Primary review · 26 December

### 1. What the correspondence establishes

The abstract and §1 now open with the two physical reversal words. At odds
(2, 3, 10), the two possible first exchanges write 23/3 and 3/2. Every
integral execution fails at its first step. At 3 the lower word works,
and at every other prime the upper word works. The signed multiples 3
and −2 give integral branches whose sum restores the target. This locates
both the obstruction and the use of cancellation.

Theorem 3 allows an independent scalar denominator for each facet. In
§6.1, Proposition 12 derives the two physical supports from the two
possible first exchanges. One itinerary must work for all requested
primes and all states in scope. Its first exchange fixes which of the
two shortest words can replace it. The converse uses the same odds and
one endpoint pair to attain both prescribed supports in the individual
and uniform tests. Empty products also cover empty, equal and nested
supports. The eight-facet example in §3 therefore separates the two
models. The existence of a pair of longer orders requiring three scalar
branches remains open.

The relevant proofs are `ScalarSupport.realize`,
`Physical.joint_iff`, `Physical.two_faces_iff`, `Physical.realize`
and `Physical.no_tensor`. The [physical verification notes](physical-notes.md)
explain the order of the quantifiers.

### 2. Which revision was checked

The [history and comparisons](../verification/HISTORY.md) reconcile the
two pairs of snapshots. Between the proof commit cited in Version 1
(`247ca5ffb8c1`) and the commit used for its replay (`086d0231135a`),
only the README, TeX and bibliography were added. Between the proof
changes in [PR 2](https://github.com/kummahiih/tensor-cascade-obstructions/pull/2)
(`fd84f49e61b3`) and its manuscript revision (`3dfffb14ea70`), those
three files changed and the review response was added. The proof files
are identical within each pair.

Section 7.1 gives the full [Version 2 proof commit](https://github.com/kummahiih/tensor-cascade-obstructions/tree/4f97313daf4a30ddcd1b557a48491f3ec37b88ab).
The [manifest](../PROOFS.sha256) identifies the files whose contents
must match that snapshot. The [local replay log](../verification/clean-replay.log)
and [compiled theorem inventory](../verification/declarations.jsonl)
distinguish the project audit from individual journal checks.

The [Version 1 claim list](https://certxiv.org/abs/certxiv:2612.00183v1#claims-heading)
had 15 automatic entries with individual checks and 23 author mappings
with paper-level evidence only. All 23 full names
[resolved locally](../verification/v1-types.log). The inspection list
was capped at 50 names, lacked namespace prefixes and included private
helpers. The 15 automatic entries coincide with its first 15 names.
These facts support an indexing explanation. The public evidence does
not identify the journal's internal matching algorithm. A resolvable
name can still have a weaker statement than the passage requires.

### 3. Formal coverage and assessment of PR 2

PR 2 improved the prose, corrected the interface convention and supplied
several useful intermediate theorems. Its successful checks established
those statements under their stated hypotheses. Comparing those types
with the primary review revealed the following remaining steps. Table 1
and the interpretation paragraph in §7 identify the new entry points.

| Passage | Boundary at PR 2 | Evidence added in Version 2 |
|---|---|---|
| §2, integer scores including ties | The rounding lemma started from integer gap bounds. | `Lengths.floor_error` and `Lengths.restriction_iff` derive the bounds from positive real products, handle the case of no positive gaps, preserve ties on finite restrictions and construct positive lengths in reverse. |
| §3, Theorem 3 and Corollary 4 | A support model and an abstract vertex injection left the directed graph and endpoint exclusion implicit. | `ScalarSupport.unlabeled_realization` supplies primes and a graph of invertible scalar charts. `facet_necessary`, `eight_lower` and `eight_upper` establish necessity and sharpness with shared routes and both endpoints excluded. |
| §4, endpoint group and weights | The finite residue test assumed integer rows with a common denominator. The route arithmetic began with fraction lists. | `ScalarChart.execution_iff`, `clear_matrix`, `normalize` and `finite_generators` start from mutually inverse rational chart matrices. `uniform_weight` and `uniform_prime` apply the reading tests to the entire endpoint group. |
| §4, arbitrary walks and active branches | Passing to a finite simple catalogue and counting nonzero coefficients needed justification. | `ScalarWalk.erase_cycles` returns a simple sublist with the same endpoints. `ScalarChart.walk_totals` and `endpoint_split` quantify over all finite walks. `ScalarSupport.matrix_minimum` and `minimum_active` prove the gcd and facet-cover minima. |
| §§5.1–5.2, initialized behavior and sorting | The recursive readings had an inverse. The local descent proof assumed labels already ranked by valuation. | `Filter.suffix_chart` links polynomial coefficients, readings, decoding and actual exchanges. `Filter.Execution.future` preserves output for every rational input stream. `Filter.valuation_sort` orders by valuation and then label. `Filter.prime_transport` gives one bounded word per prime for all compatible pairs. |
| §5.2, finite recombination | Local reachability alone left the choice of a finite uniform plan open. | `Filter.signed_transport` multiplies clearing factors along both forward sorts. Keeping the factor at 2 and a factor for every prime up to it suffices for gcd one. Each branch has at most n(n−1) exchanges. These factors need not be minimal. |
| §§5.3–5.4 and §6.1, reversal | The two route equations and first-move tests still needed a connection to actual register executions. | `Physical.uniform_pairs` selects signed coefficients before the endpoints. `word_weights` includes detours. `sharp_weights` attains both bounds for suitable third odds. `numerical_reversal` and `minimum_two` prove both directions of the congruence test and the sharp branch count. `joint_iff` connects the earlier support tests to physical walks. |

For the detailed assumptions and dependencies see the [scalar](scalar-notes.md),
[filter](filter-notes.md) and [three-section](physical-notes.md) notes.
The tensor statements concern marked product orders. The mathematical
model makes no claim about arbitrary unmarked filtrations or finite
precision hardware.

For a fixed catalogue of longer words, §6.1 also gives the argument for the minimum number of active terms. The least positive uniform multiplier exists by successive denominator clearing. Division with remainder gives the divisibility test. In Lean, `Filter.clears_iff_run` identifies this property with actual register executions and `Filter.physical_minimum` proves both the budget equivalence and attainment. This result leaves the question about three necessary branches open.

### 4. Comparison counts, participating levels and deletions

Section 1.1 uses Fishburn's cancellation index for distinct ordered pairs
with multiplicities allowed. His abstract (p. 2) gives the same value
four for the 3 × 4 and 4 × 4 weak-order cases. Section 2.2 now isolates
three properties of this particular strict table. Four distinct arrows
are sufficient and necessary, every obstruction uses eight levels, and
every proper rectangle admits strictly increasing nonnegative factor
scores. The lower bound follows because each row must occur among the
tails of a balanced obstruction. See `Lengths.distinct_comparisons`,
`Patterns.all_levels` and `Tensor.witness_iff`. The article makes no
priority claim or global claim of smallest shape.

### 5. Sources and limits of the attributions

The [bibliography](references.bib) and §§1.1, 2.2, 3 and 6 give the
following checks. Abstract-level citations support only the specific
background statements indicated here.

| Source | Passage and scope |
|---|---|
| Mallows and Vanderbei | §2.2 uses the [2015 article](https://cs.uwaterloo.ca/journals/JIS/VOL18/Vanderbei/vand3.pdf). Remark 6, p. 3 defines deletion and reranking. Example 4 and §§3.1–3.2 give the three printed tests and the 4 × 4 summary. `Patterns.printed_tests` checks both inequality directions and transposition on every selection. The counterexample concerns sufficiency of this list under that convention. The separate count 6,660 is left untouched. |
| Araujo et al. | §2.2 identifies the two disjoint transversals in Proposition 2.1, p. 4 of the [preprint](https://arxiv.org/pdf/2302.09194). `Lengths.disjoint_arrows` checks the cell sets. Conjecture 4.1, p. 13 remains open in this discussion. |
| Black and Sanyal | §1.1 cites [preprint Theorem 5, p. 4](https://arxiv.org/pdf/2207.12221#page=4) for coherent indicator-directed paths and rectangular tableaux. No theorem about register transport is attributed to it. |
| Wheeler | §§1.1 and 3 cite [Definition 2.5, p. 4](https://arxiv.org/pdf/1605.08343#page=4). Common prime divisors describe a face. Our denominator uses the complementary product. |
| Liu and Peled | §1.1 cites the abstract, p. 464, for section ordering, roundoff noise and dynamic-range constraints. Our exchange model uses exact rational states. |
| Maheshwari and Sapatnekar | §1.1 cites the abstract, p. 33, for reset behavior under retiming and state re-encoding. The present registers store their last outputs and undergo no reset. |
| Ghrist, Gould and Lopez | §6 narrows the analogy to [Example 3, Figure 2, right panel](https://arxiv.org/pdf/2410.00315#page=5), where a join can exceed individual path values. The subgroup example is proved directly without applying a distributive-lattice duality theorem. |

## Additional points from the provisional review · 24 December

1. **Role of the general arguments.** Sections 1 and 1.1 lead with physical transport and identify the elementary ingredients. Lemma 1 sums inequalities, Theorem 3 uses maximal faces, Theorem 5 uses Bézout's identity and Lemma 8 uses insertion sort. Section 4 relates the ideal calculation to the [Stacks Project, Lemma 10.23.1](https://stacks.math.columbia.edu/tag/00HN). The contribution in Theorem 11 is the execution of the parity example under different splitting rules. `Parity.separation` and `Parity.parity_identity` include the strict inclusion and the advancing-clock obstruction even for nonlinear splitting maps.
2. **Category equations.** Section 2.1 retains PR 2's definition of forward and strict arrows before the graph tests. The term first exposes interfaces, then closes them to an edge set. Only closed edge sets are subtracted. `Equations.closed_certificate` proves the resulting test. `Patterns.repeated_request` exhibits a duplicated request that changes balance while leaving the edge set unchanged.
3. **Endpoint terminology and inverse.** Section 1 defines compatibility at first use through a common rational state. Section 5.4 retains PR 2's explicit integer matrix taking every integral target to its source. `Cascade.target_to_source` checks that formula. Figure 1 locates the actual failure at the first new register.
4. **Foundational references.** Section 1.1 adds Leiserson and Saxe on redistributing delays and Touati and Brayton on equivalent initial states. Section 2.1 uses Baez and Erbele for linear signal relations and supplies [their DOI](https://doi.org/10.70930/tac/d5nq5dv8). The tableau citation above gives the year of the journal article.
5. **Reproducibility.** Section 7.1 retains PR 2's fresh kernel replay and compiled declaration audit. The [audit](../scripts/Audit.lean) inventories modules and inspects axiom dependencies throughout the project. The [replay script](../check.sh) also checks the proof manifest and uses pinned Lean and Mathlib versions for the real-number argument. Historical attributions and the interpretation of the physical model remain matters for readers to assess.
