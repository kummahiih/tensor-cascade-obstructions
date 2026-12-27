# Version 2 claim correspondence

All 186 entries below resolve in the [compiled index](declarations.jsonl) at [the citation commit](https://github.com/kummahiih/tensor-cascade-obstructions/tree/4f97313daf4a30ddcd1b557a48491f3ec37b88ab). The 64 rows marked **Direct** are selected for the [revision form](../paper/claims.json). Other rows record supporting results in this repository. See the [hosted record](HOSTED.md) for individual journal outcomes. The status column records the local proof audit. No mathematical gap is identified within the hypotheses printed for a row.

Passages link to the exact source lines. Byte ranges are zero-based, end exclusive, UTF-8. Each entry gives its mathematical reading, assumptions, prerequisites and the compiled Lean type with explicit quantifiers. Lean may suppress proof arguments in its pretty printer. The linked file defines every predicate. Prerequisites refer to manuscript results. The form contracts paths through supporting rows to the nearest other selected keys. The claim map distinguishes mathematical assertions from cited history, hardware interpretation, definitions and open questions. The existence of a longer reversal requiring three active branches is open. The tableau result concerns the printed tests under reranking. It makes no claim to a new enumeration.

## Numbered results

| Result | Direct entries and relevant supporting statements |
|---|---|
| Lemma 1 | [cancellation](#cancellation) · [integer-cancellation](#integer-cancellation) · [category-equations](#category-equations) |
| Theorem 2 | [tensor-deletion](#tensor-deletion) · [cycle](#cycle) · [row-deletions](#row-deletions) · [column-deletions](#column-deletions) · [real-scores](#real-scores) · [tensor-products](#tensor-products) |
| Theorem 3 | [restriction-supports](#restriction-supports) · [family-realization](#family-realization) · [facet-necessity](#facet-necessity) |
| Corollary 4 | [vertex-bound](#vertex-bound) · [eight-routes](#eight-routes) |
| Theorem 5 | [route-weight](#route-weight) · [scalar-totals](#scalar-totals) · [scalar-local](#scalar-local) · [endpoint-local](#endpoint-local) |
| Corollary 6 | [facet-cover](#facet-cover) · [facet-minimum](#facet-minimum) · [active-minimum](#active-minimum) |
| Lemma 7 | [forced-exchange](#forced-exchange) · [swap-inverse](#swap-inverse) · [future-output](#future-output) |
| Lemma 8 | [descent-paths](#descent-paths) · [valuation-order](#valuation-order) · [descent-closure](#descent-closure) · [prime-word](#prime-word) · [signed-transport](#signed-transport) |
| Theorem 9 | [uniform-reversal](#uniform-reversal) · [triple-compatible](#triple-compatible) · [word-weights](#word-weights) · [sharp-weights](#sharp-weights) |
| Theorem 10 and Figure 1 | [integral-reversal](#integral-reversal) · [endpoint-split](#endpoint-split) · [sharp-multiples](#sharp-multiples) · [numerical-both](#numerical-both) · [numerical-obstruction](#numerical-obstruction) · [two-active](#two-active) |
| Theorem 11 | [parity-scalar](#parity-scalar) · [coordinate-split](#coordinate-split) · [flat-domain](#flat-domain) · [nested-domain](#nested-domain) · [parity-execution](#parity-execution) · [parity-separation](#parity-separation) · [parity-all](#parity-all) · [swap-clock](#swap-clock) |
| Proposition 12 | [physical-joint](#physical-joint) · [physical-classification](#physical-classification) · [physical-supports](#physical-supports) · [physical-converse](#physical-converse) · [overlapping-cover](#overlapping-cover) · [no-tensor](#no-tensor) |

## The 23 surviving keys

All 23 original names [resolved locally at v1](v1-types.log). All had paper-level evidence only. The 15 automatic entries are accounted for [separately](HISTORY.md). A changed target denotes the stronger or more direct application in this edition.

| Key | v1 declaration | Version 2 declaration |
|---|---|---|
| [cancellation](#cancellation) | `Obstructions.Tensor.cancellation` | `Obstructions.Lengths.cancellation_real` |
| [tensor-deletion](#tensor-deletion) | `Obstructions.Tensor.witness_iff` | `Obstructions.Tensor.witness_iff` |
| [restriction-supports](#restriction-supports) | `Obstructions.Link.realize` | `Obstructions.ScalarSupport.realize` |
| [vertex-bound](#vertex-bound) | `Obstructions.Link.eight_vertices` | `Obstructions.ScalarSupport.eight_lower` |
| [route-weight](#route-weight) | `Obstructions.Weights.route_iff` | `Obstructions.ScalarChart.uniform_weight` |
| [scalar-totals](#scalar-totals) | `Obstructions.Routes.totals` | `Obstructions.ScalarChart.totals` |
| [scalar-local](#scalar-local) | `Obstructions.Routes.local_to_split` | `Obstructions.ScalarChart.scalar_criterion` |
| [facet-cover](#facet-cover) | `Obstructions.Transfer.split_iff_cover` | `Obstructions.ScalarSupport.selection` |
| [forced-exchange](#forced-exchange) | `Obstructions.Cascade.commutes_iff` | `Obstructions.Cascade.commutes_iff` |
| [descent-paths](#descent-paths) | `Obstructions.Sorting.connected` | `Obstructions.Sorting.connected` |
| [uniform-reversal](#uniform-reversal) | `Obstructions.Reversal.two_routes` | `Obstructions.Physical.uniform_pairs` |
| [integral-reversal](#integral-reversal) | `Obstructions.Cascade.all_paths_iff` | `Obstructions.Cascade.all_paths_iff` |
| [coordinate-split](#coordinate-split) | `Obstructions.Parity.coordinate_split` | `Obstructions.Parity.coordinate_split` |
| [flat-domain](#flat-domain) | `Obstructions.Parity.flat_sink_iff` | `Obstructions.Parity.flat_sink_iff` |
| [nested-domain](#nested-domain) | `Obstructions.Parity.nested_sink_iff` | `Obstructions.Parity.nested_sink_iff` |
| [parity-separation](#parity-separation) | `Obstructions.Parity.strict_separation` | `Obstructions.Parity.strict_separation` |
| [category-equations](#category-equations) | `Obstructions.Equations.certificate_iff` | `Obstructions.Equations.closed_certificate` |
| [facet-necessity](#facet-necessity) | `Obstructions.Link.necessary` | `Obstructions.ScalarSupport.facet_necessary` |
| [eight-routes](#eight-routes) | `Obstructions.Link.eight_routes` | `Obstructions.ScalarSupport.eight_upper` |
| [endpoint-split](#endpoint-split) | `Obstructions.Cascade.endpoint_split` | `Obstructions.Cascade.endpoint_split` |
| [sharp-multiples](#sharp-multiples) | `Obstructions.Cascade.scalar_reach_iff` | `Obstructions.Cascade.scalar_reach_iff` |
| [parity-scalar](#parity-scalar) | `Obstructions.Parity.scalar_split_iff` | `Obstructions.Parity.scalar_split_iff` |
| [swap-clock](#swap-clock) | `Obstructions.Parity.no_swap_split` | `Obstructions.Parity.no_swap_split` |

## Passage index

| Entry | Source lines | Local | Selection | Fully qualified declaration and source |
|---|---:|---|---|---|
| [compatible](#compatible) | [81–82](../paper/tensor-cascade-obstructions.tex#L81-L82) | Passed | Direct | [`Obstructions.Filter.compatible_iff`](../Obstructions/FilterRoutes.lean) |
| [real-scores](#real-scores) | [174–175](../paper/tensor-cascade-obstructions.tex#L174-L175) | Passed | Direct | [`Obstructions.Lengths.restriction_iff`](../Obstructions/Lengths.lean) |
| [products-to-scores](#products-to-scores) | [174–187](../paper/tensor-cascade-obstructions.tex#L174-L187) | Passed | Supporting | [`Obstructions.Lengths.of_products`](../Obstructions/Lengths.lean) |
| [floor-error](#floor-error) | [178–186](../paper/tensor-cascade-obstructions.tex#L178-L186) | Passed | Direct | [`Obstructions.Lengths.floor_error`](../Obstructions/Lengths.lean) |
| [tie-rounding](#tie-rounding) | [189–192](../paper/tensor-cascade-obstructions.tex#L189-L192) | Passed | Direct | [`Obstructions.Rounding.integer_fit`](../Obstructions/Rounding.lean) |
| [score-translation](#score-translation) | [190–193](../paper/tensor-cascade-obstructions.tex#L190-L193) | Passed | Supporting | [`Obstructions.Rounding.nonnegative`](../Obstructions/Rounding.lean) |
| [scores-to-products](#scores-to-products) | [193–195](../paper/tensor-cascade-obstructions.tex#L193-L195) | Passed | Supporting | [`Obstructions.Lengths.of_scores`](../Obstructions/Lengths.lean) |
| [unrestricted-scores](#unrestricted-scores) | [193–195](../paper/tensor-cascade-obstructions.tex#L193-L195) | Passed | Supporting | [`Obstructions.Lengths.arbitrary_scores`](../Obstructions/Lengths.lean) |
| [cancellation](#cancellation) | [206–207](../paper/tensor-cascade-obstructions.tex#L206-L207) | Passed | Direct | [`Obstructions.Lengths.cancellation_real`](../Obstructions/Lengths.lean) |
| [integer-cancellation](#integer-cancellation) | [210–211](../paper/tensor-cascade-obstructions.tex#L210-L211) | Passed | Supporting | [`Obstructions.Tensor.cancellation`](../Obstructions/Tensor.lean) |
| [assembled-edges](#assembled-edges) | [224–229](../paper/tensor-cascade-obstructions.tex#L224-L229) | Passed | Supporting | [`Obstructions.Equations.Term.edges_iff`](../Obstructions/Equations.lean) |
| [category-equations](#category-equations) | [228–233](../paper/tensor-cascade-obstructions.tex#L228-L233) | Passed | Direct | [`Obstructions.Equations.closed_certificate`](../Obstructions/Equations.lean) |
| [edge-differences](#edge-differences) | [228–235](../paper/tensor-cascade-obstructions.tex#L228-L235) | Passed | Supporting | [`Obstructions.Equations.certificate_iff`](../Obstructions/Equations.lean) |
| [repeat-arrow](#repeat-arrow) | [235–237](../paper/tensor-cascade-obstructions.tex#L235-L237) | Passed | Supporting | [`Obstructions.Patterns.repeated_request`](../Obstructions/Patterns.lean) |
| [tensor-products](#tensor-products) | [246–258](../paper/tensor-cascade-obstructions.tex#L246-L258) | Passed | Direct | [`Obstructions.Lengths.deletion`](../Obstructions/Lengths.lean) |
| [table-strict](#table-strict) | [247–256](../paper/tensor-cascade-obstructions.tex#L247-L256) | Passed | Supporting | [`Obstructions.Tensor.table_strict`](../Obstructions/Tensor.lean) |
| [tensor-deletion](#tensor-deletion) | [247–258](../paper/tensor-cascade-obstructions.tex#L247-L258) | Passed | Direct | [`Obstructions.Tensor.witness_iff`](../Obstructions/Tensor.lean) |
| [cycle](#cycle) | [261–267](../paper/tensor-cascade-obstructions.tex#L261-L267) | Passed | Direct | [`Obstructions.Tensor.cycle_obstructs`](../Obstructions/Tensor.lean) |
| [full-grid-failure](#full-grid-failure) | [261–272](../paper/tensor-cascade-obstructions.tex#L261-L272) | Passed | Supporting | [`Obstructions.Tensor.not_realizable`](../Obstructions/Tensor.lean) |
| [row-deletions](#row-deletions) | [274–282](../paper/tensor-cascade-obstructions.tex#L274-L282) | Passed | Supporting | [`Obstructions.Tensor.row_deletions`](../Obstructions/Tensor.lean) |
| [column-deletions](#column-deletions) | [283–284](../paper/tensor-cascade-obstructions.tex#L283-L284) | Passed | Supporting | [`Obstructions.Tensor.col_deletions`](../Obstructions/Tensor.lean) |
| [restrict-witness](#restrict-witness) | [298–299](../paper/tensor-cascade-obstructions.tex#L298-L299) | Passed | Supporting | [`Obstructions.Tensor.Witness.restrict`](../Obstructions/Tensor.lean) |
| [proper-witness](#proper-witness) | [298–299](../paper/tensor-cascade-obstructions.tex#L298-L299) | Passed | Supporting | [`Obstructions.Tensor.proper_realizable`](../Obstructions/Tensor.lean) |
| [levels](#levels) | [303–305](../paper/tensor-cascade-obstructions.tex#L303-L305) | Passed | Direct | [`Obstructions.Patterns.all_levels`](../Obstructions/Patterns.lean) |
| [comparison-length](#comparison-length) | [303–308](../paper/tensor-cascade-obstructions.tex#L303-L308) | Passed | Supporting | [`Obstructions.Patterns.comparison_minimum`](../Obstructions/Patterns.lean) |
| [comparison-count](#comparison-count) | [306–308](../paper/tensor-cascade-obstructions.tex#L306-L308) | Passed | Direct | [`Obstructions.Lengths.distinct_comparisons`](../Obstructions/Lengths.lean) |
| [taboo-tests](#taboo-tests) | [319–323](../paper/tensor-cascade-obstructions.tex#L319-L323) | Passed | Direct | [`Obstructions.Patterns.printed_tests`](../Obstructions/Patterns.lean) |
| [transversals](#transversals) | [327–328](../paper/tensor-cascade-obstructions.tex#L327-L328) | Passed | Supporting | [`Obstructions.Lengths.disjoint_arrows`](../Obstructions/Lengths.lean) |
| [scalar-division](#scalar-division) | [337–339](../paper/tensor-cascade-obstructions.tex#L337-L339) | Passed | Supporting | [`Obstructions.ScalarSupport.divide_read`](../Obstructions/ScalarSupport.lean) |
| [scalar-identity](#scalar-identity) | [339–341](../paper/tensor-cascade-obstructions.tex#L339-L341) | Passed | Supporting | [`Obstructions.ScalarSupport.identity_read`](../Obstructions/ScalarSupport.lean) |
| [unit-test](#unit-test) | [339–342](../paper/tensor-cascade-obstructions.tex#L339-L342) | Passed | Supporting | [`Obstructions.ScalarSupport.unit_iff`](../Obstructions/ScalarSupport.lean) |
| [branch-prime](#branch-prime) | [339–342](../paper/tensor-cascade-obstructions.tex#L339-L342) | Passed | Supporting | [`Obstructions.ScalarSupport.branch_support`](../Obstructions/ScalarSupport.lean) |
| [prime-labels](#prime-labels) | [344–346](../paper/tensor-cascade-obstructions.tex#L344-L346) | Passed | Supporting | [`Obstructions.ScalarSupport.prime_assignment`](../Obstructions/ScalarMinimum.lean) |
| [branch-joint](#branch-joint) | [346–349](../paper/tensor-cascade-obstructions.tex#L346-L349) | Passed | Supporting | [`Obstructions.ScalarSupport.works_iff`](../Obstructions/ScalarSupport.lean) |
| [restriction-supports](#restriction-supports) | [352–359](../paper/tensor-cascade-obstructions.tex#L352-L359) | Passed | Direct | [`Obstructions.ScalarSupport.realize`](../Obstructions/ScalarSupport.lean) |
| [family-realization](#family-realization) | [352–359](../paper/tensor-cascade-obstructions.tex#L352-L359) | Passed | Supporting | [`Obstructions.ScalarSupport.unlabeled_realization`](../Obstructions/ScalarMinimum.lean) |
| [facet-necessity](#facet-necessity) | [359–360](../paper/tensor-cascade-obstructions.tex#L359-L360) | Passed | Direct | [`Obstructions.ScalarSupport.facet_necessary`](../Obstructions/ScalarSupport.lean) |
| [branch-walks](#branch-walks) | [363–369](../paper/tensor-cascade-obstructions.tex#L363-L369) | Passed | Supporting | [`Obstructions.ScalarSupport.complete_walk`](../Obstructions/ScalarSupport.lean) |
| [facet-divisors](#facet-divisors) | [363–369](../paper/tensor-cascade-obstructions.tex#L363-L369) | Passed | Supporting | [`Obstructions.Transfer.divisor_iff`](../Obstructions/Transfer.lean) |
| [facet-support](#facet-support) | [365–369](../paper/tensor-cascade-obstructions.tex#L365-L369) | Passed | Supporting | [`Obstructions.Transfer.supported`](../Obstructions/Transfer.lean) |
| [tensor-transfer](#tensor-transfer) | [382–384](../paper/tensor-cascade-obstructions.tex#L382-L384) | Passed | Supporting | [`Obstructions.Link.tensor_transfer`](../Obstructions/Link.lean) |
| [fit-restrictions](#fit-restrictions) | [382–388](../paper/tensor-cascade-obstructions.tex#L382-L388) | Passed | Supporting | [`Obstructions.Tensor.realizable_iff`](../Obstructions/Tensor.lean) |
| [eight-routes](#eight-routes) | [389–392](../paper/tensor-cascade-obstructions.tex#L389-L392) | Passed | Direct | [`Obstructions.ScalarSupport.eight_upper`](../Obstructions/ScalarSupport.lean) |
| [vertex-bound](#vertex-bound) | [395–397](../paper/tensor-cascade-obstructions.tex#L395-L397) | Passed | Direct | [`Obstructions.ScalarSupport.eight_lower`](../Obstructions/ScalarSupport.lean) |
| [proper-construction](#proper-construction) | [400–407](../paper/tensor-cascade-obstructions.tex#L400-L407) | Passed | Supporting | [`Obstructions.ScalarSupport.proper_upper`](../Obstructions/ScalarSupport.lean) |
| [general-vertices](#general-vertices) | [406–408](../paper/tensor-cascade-obstructions.tex#L406-L408) | Passed | Supporting | [`Obstructions.ScalarSupport.proper_lower`](../Obstructions/ScalarSupport.lean) |
| [matrix-product](#matrix-product) | [412–415](../paper/tensor-cascade-obstructions.tex#L412-L415) | Passed | Supporting | [`Obstructions.ScalarChart.product_act`](../Obstructions/ScalarChart.lean) |
| [chart-transfer](#chart-transfer) | [412–415](../paper/tensor-cascade-obstructions.tex#L412-L415) | Passed | Supporting | [`Obstructions.ScalarChart.telescope`](../Obstructions/ScalarChart.lean) |
| [chart-execution](#chart-execution) | [412–422](../paper/tensor-cascade-obstructions.tex#L412-L422) | Passed | Direct | [`Obstructions.ScalarChart.execution_iff`](../Obstructions/ScalarChart.lean) |
| [walk-endpoints](#walk-endpoints) | [418–422](../paper/tensor-cascade-obstructions.tex#L418-L422) | Passed | Supporting | [`Obstructions.ScalarWalk.endpoints`](../Obstructions/ScalarWalk.lean) |
| [cycle-sublist](#cycle-sublist) | [421–426](../paper/tensor-cascade-obstructions.tex#L421-L426) | Passed | Supporting | [`Obstructions.ScalarWalk.erase_cycles`](../Obstructions/ScalarWalk.lean) |
| [cycle-erasure](#cycle-erasure) | [422–428](../paper/tensor-cascade-obstructions.tex#L422-L428) | Passed | Direct | [`Obstructions.ScalarWalk.finite_reduction`](../Obstructions/ScalarWalk.lean) |
| [simple-catalogue](#simple-catalogue) | [426–428](../paper/tensor-cascade-obstructions.tex#L426-L428) | Passed | Supporting | [`Obstructions.ScalarWalk.mem_simple`](../Obstructions/ScalarWalk.lean) |
| [domain-sums](#domain-sums) | [426–428](../paper/tensor-cascade-obstructions.tex#L426-L428) | Passed | Supporting | [`Obstructions.ScalarWalk.sums_reduction`](../Obstructions/ScalarWalk.lean) |
| [finite-family](#finite-family) | [430–432](../paper/tensor-cascade-obstructions.tex#L430-L432) | Passed | Supporting | [`Obstructions.ScalarChart.finite_test`](../Obstructions/ScalarPlans.lean) |
| [common-denominator](#common-denominator) | [432–435](../paper/tensor-cascade-obstructions.tex#L432-L435) | Passed | Supporting | [`Obstructions.ScalarChart.clear_matrix`](../Obstructions/ScalarChart.lean) |
| [matrix-rows](#matrix-rows) | [432–435](../paper/tensor-cascade-obstructions.tex#L432-L435) | Passed | Direct | [`Obstructions.ScalarChart.normalize`](../Obstructions/ScalarChart.lean) |
| [scaled-coordinate](#scaled-coordinate) | [433–435](../paper/tensor-cascade-obstructions.tex#L433-L435) | Passed | Supporting | [`Obstructions.ScalarChart.integral_mul_iff`](../Obstructions/ScalarChart.lean) |
| [closed-row-test](#closed-row-test) | [435–439](../paper/tensor-cascade-obstructions.tex#L435-L439) | Passed | Supporting | [`Obstructions.Endpoint.Chart.closed`](../Obstructions/Endpoint.lean) |
| [generators](#generators) | [436–440](../paper/tensor-cascade-obstructions.tex#L436-L440) | Passed | Direct | [`Obstructions.ScalarChart.finite_generators`](../Obstructions/ScalarChart.lean) |
| [residue-generators](#residue-generators) | [436–440](../paper/tensor-cascade-obstructions.tex#L436-L440) | Passed | Supporting | [`Obstructions.Endpoint.finite_test`](../Obstructions/Endpoint.lean) |
| [reduced-coordinate](#reduced-coordinate) | [442–444](../paper/tensor-cascade-obstructions.tex#L442-L444) | Passed | Supporting | [`Obstructions.ScalarChart.reduced`](../Obstructions/ScalarChart.lean) |
| [route-weight](#route-weight) | [442–448](../paper/tensor-cascade-obstructions.tex#L442-L448) | Passed | Direct | [`Obstructions.ScalarChart.uniform_weight`](../Obstructions/ScalarPlans.lean) |
| [finite-route-weight](#finite-route-weight) | [442–448](../paper/tensor-cascade-obstructions.tex#L442-L448) | Passed | Supporting | [`Obstructions.ScalarChart.route_weight`](../Obstructions/ScalarChart.lean) |
| [raw-coordinate](#raw-coordinate) | [449–450](../paper/tensor-cascade-obstructions.tex#L449-L450) | Passed | Supporting | [`Obstructions.Weights.Entry.cleared_iff`](../Obstructions/Weights.lean) |
| [least-weight](#least-weight) | [449–452](../paper/tensor-cascade-obstructions.tex#L449-L452) | Passed | Supporting | [`Obstructions.ScalarChart.least_annihilator`](../Obstructions/ScalarPlans.lean) |
| [generator-choice](#generator-choice) | [450–455](../paper/tensor-cascade-obstructions.tex#L450-L455) | Passed | Supporting | [`Obstructions.ScalarChart.generator_independent`](../Obstructions/ScalarPlans.lean) |
| [physical-plan](#physical-plan) | [457–462](../paper/tensor-cascade-obstructions.tex#L457-L462) | Passed | Direct | [`Obstructions.ScalarChart.physical_plan`](../Obstructions/ScalarPlans.lean) |
| [target-sum](#target-sum) | [457–462](../paper/tensor-cascade-obstructions.tex#L457-L462) | Passed | Supporting | [`Obstructions.ScalarChart.recombine`](../Obstructions/ScalarPlans.lean) |
| [scalar-totals](#scalar-totals) | [465–466](../paper/tensor-cascade-obstructions.tex#L465-L466) | Passed | Direct | [`Obstructions.ScalarChart.totals`](../Obstructions/ScalarPlans.lean) |
| [scalar-local](#scalar-local) | [465–472](../paper/tensor-cascade-obstructions.tex#L465-L472) | Passed | Direct | [`Obstructions.ScalarChart.scalar_criterion`](../Obstructions/ScalarPlans.lean) |
| [weight-plan](#weight-plan) | [475–479](../paper/tensor-cascade-obstructions.tex#L475-L479) | Passed | Supporting | [`Obstructions.ScalarChart.plan_iff`](../Obstructions/ScalarPlans.lean) |
| [bezout](#bezout) | [476–479](../paper/tensor-cascade-obstructions.tex#L476-L479) | Passed | Supporting | [`Obstructions.Scalar.bezout`](../Obstructions/Scalar.lean) |
| [common-primes](#common-primes) | [479–481](../paper/tensor-cascade-obstructions.tex#L479-L481) | Passed | Supporting | [`Obstructions.Scalar.common_divisor`](../Obstructions/Scalar.lean) |
| [route-prime](#route-prime) | [479–483](../paper/tensor-cascade-obstructions.tex#L479-L483) | Passed | Supporting | [`Obstructions.ScalarChart.uniform_prime`](../Obstructions/ScalarPlans.lean) |
| [active-budget](#active-budget) | [493–496](../paper/tensor-cascade-obstructions.tex#L493-L496) | Passed | Direct | [`Obstructions.ScalarSupport.matrix_budget`](../Obstructions/ScalarMinimum.lean) |
| [active-minimum](#active-minimum) | [497–498](../paper/tensor-cascade-obstructions.tex#L497-L498) | Passed | Direct | [`Obstructions.ScalarSupport.matrix_minimum`](../Obstructions/ScalarMinimum.lean) |
| [walk-totals](#walk-totals) | [498–501](../paper/tensor-cascade-obstructions.tex#L498-L501) | Passed | Supporting | [`Obstructions.ScalarChart.walk_totals`](../Obstructions/ScalarPlans.lean) |
| [walk-local](#walk-local) | [498–501](../paper/tensor-cascade-obstructions.tex#L498-L501) | Passed | Supporting | [`Obstructions.ScalarChart.walk_local`](../Obstructions/ScalarPlans.lean) |
| [endpoint-local](#endpoint-local) | [498–501](../paper/tensor-cascade-obstructions.tex#L498-L501) | Passed | Direct | [`Obstructions.ScalarChart.endpoint_split`](../Obstructions/ScalarPlans.lean) |
| [facet-cover](#facet-cover) | [504–506](../paper/tensor-cascade-obstructions.tex#L504-L506) | Passed | Direct | [`Obstructions.ScalarSupport.selection`](../Obstructions/ScalarMinimum.lean) |
| [facet-minimum](#facet-minimum) | [504–508](../paper/tensor-cascade-obstructions.tex#L504-L508) | Passed | Direct | [`Obstructions.ScalarSupport.minimum_active`](../Obstructions/ScalarMinimum.lean) |
| [facet-budget](#facet-budget) | [504–508](../paper/tensor-cascade-obstructions.tex#L504-L508) | Passed | Supporting | [`Obstructions.ScalarSupport.active_iff_cover`](../Obstructions/ScalarMinimum.lean) |
| [branch-multiple](#branch-multiple) | [511–513](../paper/tensor-cascade-obstructions.tex#L511-L513) | Passed | Supporting | [`Obstructions.ScalarSupport.branch_coefficient`](../Obstructions/ScalarSupport.lean) |
| [two-distinct](#two-distinct) | [516–517](../paper/tensor-cascade-obstructions.tex#L516-L517) | Passed | Supporting | [`Obstructions.ScalarSupport.distinct_pair`](../Obstructions/ScalarMinimum.lean) |
| [three-minus-two](#three-minus-two) | [517–519](../paper/tensor-cascade-obstructions.tex#L517-L519) | Passed | Supporting | [`Obstructions.ScalarSupport.three_minus_two`](../Obstructions/ScalarMinimum.lean) |
| [unbounded-branches](#unbounded-branches) | [520–522](../paper/tensor-cascade-obstructions.tex#L520-L522) | Passed | Direct | [`Obstructions.ScalarSupport.arbitrary_minimum`](../Obstructions/ScalarMinimum.lean) |
| [singleton-facets](#singleton-facets) | [520–522](../paper/tensor-cascade-obstructions.tex#L520-L522) | Passed | Supporting | [`Obstructions.ScalarSupport.singleton_minimum`](../Obstructions/ScalarMinimum.lean) |
| [pole-odds](#pole-odds) | [528–529](../paper/tensor-cascade-obstructions.tex#L528-L529) | Passed | Supporting | [`Obstructions.Filter.pole_odds`](../Obstructions/FilterExtras.lean) |
| [forced-exchange](#forced-exchange) | [540–547](../paper/tensor-cascade-obstructions.tex#L540-L547) | Passed | Direct | [`Obstructions.Cascade.commutes_iff`](../Obstructions/Cascade.lean) |
| [swap-inverse](#swap-inverse) | [544–548](../paper/tensor-cascade-obstructions.tex#L544-L548) | Passed | Supporting | [`Obstructions.Filter.swap_inverse`](../Obstructions/FilterClock.lean) |
| [tick-preimage](#tick-preimage) | [551–552](../paper/tensor-cascade-obstructions.tex#L551-L552) | Passed | Supporting | [`Obstructions.Filter.clock_preimage`](../Obstructions/FilterExtras.lean) |
| [swap-test](#swap-test) | [554–559](../paper/tensor-cascade-obstructions.tex#L554-L559) | Passed | Supporting | [`Obstructions.Cascade.swap_tick`](../Obstructions/Cascade.lean) |
| [next-swap](#next-swap) | [560–563](../paper/tensor-cascade-obstructions.tex#L560-L563) | Passed | Supporting | [`Obstructions.Cascade.swap_next`](../Obstructions/Cascade.lean) |
| [embedded-tick](#embedded-tick) | [567–569](../paper/tensor-cascade-obstructions.tex#L567-L569) | Passed | Supporting | [`Obstructions.Filter.Exchange.advance_eq`](../Obstructions/FilterClock.lean) |
| [future-output](#future-output) | [567–570](../paper/tensor-cascade-obstructions.tex#L567-L570) | Passed | Direct | [`Obstructions.Filter.Execution.future`](../Obstructions/FilterClock.lean) |
| [integral-exchange](#integral-exchange) | [570–571](../paper/tensor-cascade-obstructions.tex#L570-L571) | Passed | Supporting | [`Obstructions.Cascade.integral_swap_iff`](../Obstructions/Cascade.lean) |
| [clock-limit](#clock-limit) | [570–573](../paper/tensor-cascade-obstructions.tex#L570-L573) | Passed | Supporting | [`Obstructions.Filter.clock_limits`](../Obstructions/FilterExtras.lean) |
| [suffix-product](#suffix-product) | [577–582](../paper/tensor-cascade-obstructions.tex#L577-L582) | Passed | Direct | [`Obstructions.Filter.suffix_product`](../Obstructions/FilterPolynomial.lean) |
| [padded-row](#padded-row) | [577–582](../paper/tensor-cascade-obstructions.tex#L577-L582) | Passed | Supporting | [`Obstructions.Filter.padded_reading`](../Obstructions/FilterExtras.lean) |
| [suffix-degree](#suffix-degree) | [581–585](../paper/tensor-cascade-obstructions.tex#L581-L585) | Passed | Supporting | [`Obstructions.Filter.suffix_degree`](../Obstructions/FilterExtras.lean) |
| [suffix-chart](#suffix-chart) | [585–602](../paper/tensor-cascade-obstructions.tex#L585-L602) | Passed | Direct | [`Obstructions.Filter.suffix_chart`](../Obstructions/FilterPolynomial.lean) |
| [adjacent-rows](#adjacent-rows) | [586–589](../paper/tensor-cascade-obstructions.tex#L586-L589) | Passed | Supporting | [`Obstructions.Filter.Adj.exchange`](../Obstructions/FilterClock.lean) |
| [word-independence](#word-independence) | [586–590](../paper/tensor-cascade-obstructions.tex#L586-L590) | Passed | Supporting | [`Obstructions.Filter.Execution.transport`](../Obstructions/FilterClock.lean) |
| [recursive-row](#recursive-row) | [592–598](../paper/tensor-cascade-obstructions.tex#L592-L598) | Passed | Supporting | [`Obstructions.Filter.pair_suffix`](../Obstructions/FilterPolynomial.lean) |
| [triangular-step](#triangular-step) | [599–602](../paper/tensor-cascade-obstructions.tex#L599-L602) | Passed | Supporting | [`Obstructions.Basis.row_difference`](../Obstructions/Basis.lean) |
| [reading-uniqueness](#reading-uniqueness) | [599–602](../paper/tensor-cascade-obstructions.tex#L599-L602) | Passed | Supporting | [`Obstructions.Basis.readings_eq_iff`](../Obstructions/Basis.lean) |
| [register-inverse](#register-inverse) | [599–602](../paper/tensor-cascade-obstructions.tex#L599-L602) | Passed | Supporting | [`Obstructions.Basis.readings_decode`](../Obstructions/Basis.lean) |
| [valuation-factor](#valuation-factor) | [604–605](../paper/tensor-cascade-obstructions.tex#L604-L605) | Passed | Supporting | [`Obstructions.Descent.factor_rat`](../Obstructions/Descent.lean) |
| [valuation-order](#valuation-order) | [606–608](../paper/tensor-cascade-obstructions.tex#L606-L608) | Passed | Direct | [`Obstructions.Filter.valuation_sort`](../Obstructions/FilterSort.lean) |
| [descent-paths](#descent-paths) | [611–613](../paper/tensor-cascade-obstructions.tex#L611-L613) | Passed | Direct | [`Obstructions.Sorting.connected`](../Obstructions/Sorting.lean) |
| [inversion-step](#inversion-step) | [616–618](../paper/tensor-cascade-obstructions.tex#L616-L618) | Passed | Supporting | [`Obstructions.Filter.Down.one_inversion`](../Obstructions/FilterExtras.lean) |
| [valuation-ratio](#valuation-ratio) | [622–623](../paper/tensor-cascade-obstructions.tex#L622-L623) | Passed | Supporting | [`Obstructions.Descent.ratio_local`](../Obstructions/Descent.lean) |
| [descent-closure](#descent-closure) | [622–626](../paper/tensor-cascade-obstructions.tex#L622-L626) | Passed | Direct | [`Obstructions.Filter.Down.good`](../Obstructions/FilterRoutes.lean) |
| [prime-word](#prime-word) | [633–635](../paper/tensor-cascade-obstructions.tex#L633-L635) | Passed | Direct | [`Obstructions.Filter.prime_transport`](../Obstructions/FilterSplit.lean) |
| [physical-run](#physical-run) | [633–635](../paper/tensor-cascade-obstructions.tex#L633-L635) | Passed | Supporting | [`Obstructions.Filter.Word.run`](../Obstructions/FilterSplit.lean) |
| [word-clearing](#word-clearing) | [633–642](../paper/tensor-cascade-obstructions.tex#L633-L642) | Passed | Direct | [`Obstructions.Filter.uniform_prime`](../Obstructions/FilterSort.lean) |
| [descent-clearing](#descent-clearing) | [636–637](../paper/tensor-cascade-obstructions.tex#L636-L637) | Passed | Supporting | [`Obstructions.Filter.Down.clears`](../Obstructions/FilterRoutes.lean) |
| [sort-clearing](#sort-clearing) | [638–640](../paper/tensor-cascade-obstructions.tex#L638-L640) | Passed | Supporting | [`Obstructions.Filter.Falls.route`](../Obstructions/FilterSort.lean) |
| [finite-factors](#finite-factors) | [644–647](../paper/tensor-cascade-obstructions.tex#L644-L647) | Passed | Direct | [`Obstructions.Filter.finite_plan`](../Obstructions/FilterSplit.lean) |
| [signed-words](#signed-words) | [644–649](../paper/tensor-cascade-obstructions.tex#L644-L649) | Passed | Supporting | [`Obstructions.Filter.signed_words`](../Obstructions/FilterSplit.lean) |
| [register-sum](#register-sum) | [648–650](../paper/tensor-cascade-obstructions.tex#L648-L650) | Passed | Supporting | [`Obstructions.Filter.recombine_one`](../Obstructions/FilterSplit.lean) |
| [signed-transport](#signed-transport) | [648–651](../paper/tensor-cascade-obstructions.tex#L648-L651) | Passed | Direct | [`Obstructions.Filter.signed_transport`](../Obstructions/FilterSplit.lean) |
| [reduced-odds](#reduced-odds) | [660–662](../paper/tensor-cascade-obstructions.tex#L660-L662) | Passed | Supporting | [`Obstructions.Physical.reduced_ratio`](../Obstructions/PhysicalRat.lean) |
| [uniform-reversal](#uniform-reversal) | [660–668](../paper/tensor-cascade-obstructions.tex#L660-L668) | Passed | Direct | [`Obstructions.Physical.uniform_pairs`](../Obstructions/PhysicalPairs.lean) |
| [odds-uniformity](#odds-uniformity) | [660–668](../paper/tensor-cascade-obstructions.tex#L660-L668) | Passed | Supporting | [`Obstructions.Physical.for_positive_odds`](../Obstructions/PhysicalSplit.lean) |
| [triple-compatible](#triple-compatible) | [671–678](../paper/tensor-cascade-obstructions.tex#L671-L678) | Passed | Supporting | [`Obstructions.Physical.compatible_iff`](../Obstructions/PhysicalPairs.lean) |
| [six-orders](#six-orders) | [679–690](../paper/tensor-cascade-obstructions.tex#L679-L690) | Passed | Supporting | [`Obstructions.Physical.six_orders`](../Obstructions/PhysicalWalk.lean) |
| [upper-reading](#upper-reading) | [694–695](../paper/tensor-cascade-obstructions.tex#L694-L695) | Passed | Supporting | [`Obstructions.Physical.up_iff`](../Obstructions/PhysicalWalk.lean) |
| [lower-reading](#lower-reading) | [694–695](../paper/tensor-cascade-obstructions.tex#L694-L695) | Passed | Supporting | [`Obstructions.Physical.down_iff`](../Obstructions/PhysicalWalk.lean) |
| [cross-identities](#cross-identities) | [695–699](../paper/tensor-cascade-obstructions.tex#L695-L699) | Passed | Supporting | [`Obstructions.Reversal.Chart.ratio_identities`](../Obstructions/Reversal.lean) |
| [shortest-words](#shortest-words) | [706–707](../paper/tensor-cascade-obstructions.tex#L706-L707) | Passed | Supporting | [`Obstructions.Physical.shortest`](../Obstructions/PhysicalPairs.lean) |
| [first-orders](#first-orders) | [707–709](../paper/tensor-cascade-obstructions.tex#L707-L709) | Passed | Supporting | [`Obstructions.Physical.first_order`](../Obstructions/PhysicalWalk.lean) |
| [unsplit-reversal](#unsplit-reversal) | [707–710](../paper/tensor-cascade-obstructions.tex#L707-L710) | Passed | Supporting | [`Obstructions.Physical.integral_iff`](../Obstructions/PhysicalWalk.lean) |
| [word-weights](#word-weights) | [710–713](../paper/tensor-cascade-obstructions.tex#L710-L713) | Passed | Direct | [`Obstructions.Physical.word_weights`](../Obstructions/PhysicalSplit.lean) |
| [integral-reversal](#integral-reversal) | [728–734](../paper/tensor-cascade-obstructions.tex#L728-L734) | Passed | Direct | [`Obstructions.Cascade.all_paths_iff`](../Obstructions/Cascade.lean) |
| [numerical-both](#numerical-both) | [728–737](../paper/tensor-cascade-obstructions.tex#L728-L737) | Passed | Supporting | [`Obstructions.Physical.numerical_reversal`](../Obstructions/PhysicalRat.lean) |
| [endpoint-split](#endpoint-split) | [735–737](../paper/tensor-cascade-obstructions.tex#L735-L737) | Passed | Direct | [`Obstructions.Cascade.endpoint_split`](../Obstructions/Cascade.lean) |
| [numerical-pair](#numerical-pair) | [744–749](../paper/tensor-cascade-obstructions.tex#L744-L749) | Passed | Supporting | [`Obstructions.Cascade.endpoint_iff`](../Obstructions/Cascade.lean) |
| [inverse-endpoint](#inverse-endpoint) | [745–755](../paper/tensor-cascade-obstructions.tex#L745-L755) | Passed | Direct | [`Obstructions.Cascade.target_to_source`](../Obstructions/Cascade.lean) |
| [numerical-first](#numerical-first) | [757–762](../paper/tensor-cascade-obstructions.tex#L757-L762) | Passed | Supporting | [`Obstructions.Cascade.first_iff`](../Obstructions/Cascade.lean) |
| [numerical-upper](#numerical-upper) | [764–768](../paper/tensor-cascade-obstructions.tex#L764-L768) | Passed | Supporting | [`Obstructions.Cascade.via102_iff`](../Obstructions/Cascade.lean) |
| [numerical-lower](#numerical-lower) | [769–774](../paper/tensor-cascade-obstructions.tex#L769-L774) | Passed | Supporting | [`Obstructions.Cascade.via021_iff`](../Obstructions/Cascade.lean) |
| [obstruction-values](#obstruction-values) | [786–791](../paper/tensor-cascade-obstructions.tex#L786-L791) | Passed | Supporting | [`Obstructions.Physical.obstruction_values`](../Obstructions/Physical.lean) |
| [numerical-obstruction](#numerical-obstruction) | [797–800](../paper/tensor-cascade-obstructions.tex#L797-L800) | Passed | Supporting | [`Obstructions.Physical.sharp_example`](../Obstructions/PhysicalRat.lean) |
| [obstruction-supports](#obstruction-supports) | [804–806](../paper/tensor-cascade-obstructions.tex#L804-L806) | Passed | Direct | [`Obstructions.Physical.obstruction_supports`](../Obstructions/Physical.lean) |
| [sharp-multiples](#sharp-multiples) | [806–807](../paper/tensor-cascade-obstructions.tex#L806-L807) | Passed | Direct | [`Obstructions.Cascade.scalar_reach_iff`](../Obstructions/Cascade.lean) |
| [two-active](#two-active) | [808–810](../paper/tensor-cascade-obstructions.tex#L808-L810) | Passed | Direct | [`Obstructions.Physical.minimum_two`](../Obstructions/Physical.lean) |
| [nested-endpoints](#nested-endpoints) | [819–823](../paper/tensor-cascade-obstructions.tex#L819-L823) | Passed | Supporting | [`Obstructions.Parity.Nested.endpoints`](../Obstructions/Parity.lean) |
| [parity-guard](#parity-guard) | [831–837](../paper/tensor-cascade-obstructions.tex#L831-L837) | Passed | Supporting | [`Obstructions.Parity.physical_guard`](../Obstructions/FilterExtras.lean) |
| [parity-inverse](#parity-inverse) | [841–845](../paper/tensor-cascade-obstructions.tex#L841-L845) | Passed | Supporting | [`Obstructions.Parity.chart_inverse`](../Obstructions/FilterExtras.lean) |
| [initialized-charts](#initialized-charts) | [841–846](../paper/tensor-cascade-obstructions.tex#L841-L846) | Passed | Supporting | [`Obstructions.Parity.initialized_charts`](../Obstructions/FilterExtras.lean) |
| [parity-stream](#parity-stream) | [841–846](../paper/tensor-cascade-obstructions.tex#L841-L846) | Passed | Supporting | [`Obstructions.Parity.same_stream`](../Obstructions/FilterExtras.lean) |
| [parity-scalar](#parity-scalar) | [849–851](../paper/tensor-cascade-obstructions.tex#L849-L851) | Passed | Direct | [`Obstructions.Parity.scalar_split_iff`](../Obstructions/Parity.lean) |
| [parity-single](#parity-single) | [849–851](../paper/tensor-cascade-obstructions.tex#L849-L851) | Passed | Supporting | [`Obstructions.Parity.single_join_iff`](../Obstructions/Parity.lean) |
| [parity-all](#parity-all) | [849–856](../paper/tensor-cascade-obstructions.tex#L849-L856) | Passed | Supporting | [`Obstructions.Parity.separation`](../Obstructions/FilterExtras.lean) |
| [flat-domain](#flat-domain) | [852–856](../paper/tensor-cascade-obstructions.tex#L852-L856) | Passed | Direct | [`Obstructions.Parity.flat_sink_iff`](../Obstructions/Parity.lean) |
| [coordinate-split](#coordinate-split) | [862–864](../paper/tensor-cascade-obstructions.tex#L862-L864) | Passed | Direct | [`Obstructions.Parity.coordinate_split`](../Obstructions/Parity.lean) |
| [parity-flat-merge](#parity-flat-merge) | [862–864](../paper/tensor-cascade-obstructions.tex#L862-L864) | Passed | Supporting | [`Obstructions.Parity.flat_join`](../Obstructions/Parity.lean) |
| [parity-single-sink](#parity-single-sink) | [866–869](../paper/tensor-cascade-obstructions.tex#L866-L869) | Passed | Supporting | [`Obstructions.Parity.single_sink_iff`](../Obstructions/Parity.lean) |
| [parity-execution](#parity-execution) | [869–871](../paper/tensor-cascade-obstructions.tex#L869-L871) | Passed | Direct | [`Obstructions.Parity.execution_iff`](../Obstructions/Parity.lean) |
| [nested-execution](#nested-execution) | [869–872](../paper/tensor-cascade-obstructions.tex#L869-L872) | Passed | Supporting | [`Obstructions.Parity.nested_iff_execute`](../Obstructions/Parity.lean) |
| [nested-domain](#nested-domain) | [869–872](../paper/tensor-cascade-obstructions.tex#L869-L872) | Passed | Direct | [`Obstructions.Parity.nested_sink_iff`](../Obstructions/Parity.lean) |
| [parity-separation](#parity-separation) | [875–880](../paper/tensor-cascade-obstructions.tex#L875-L880) | Passed | Direct | [`Obstructions.Parity.strict_separation`](../Obstructions/Parity.lean) |
| [parity-identity](#parity-identity) | [875–880](../paper/tensor-cascade-obstructions.tex#L875-L880) | Passed | Supporting | [`Obstructions.Parity.parity_identity`](../Obstructions/FilterExtras.lean) |
| [swap-clock](#swap-clock) | [888–894](../paper/tensor-cascade-obstructions.tex#L888-L894) | Passed | Direct | [`Obstructions.Parity.no_swap_split`](../Obstructions/Parity.lean) |
| [physical-joint](#physical-joint) | [904–910](../paper/tensor-cascade-obstructions.tex#L904-L910) | Passed | Direct | [`Obstructions.Physical.joint_iff`](../Obstructions/Physical.lean) |
| [physical-classification](#physical-classification) | [904–913](../paper/tensor-cascade-obstructions.tex#L904-L913) | Passed | Direct | [`Obstructions.Physical.two_faces_iff`](../Obstructions/Physical.lean) |
| [physical-converse](#physical-converse) | [914–915](../paper/tensor-cascade-obstructions.tex#L914-L915) | Passed | Direct | [`Obstructions.Physical.realize`](../Obstructions/Physical.lean) |
| [word-support-test](#word-support-test) | [918–921](../paper/tensor-cascade-obstructions.tex#L918-L921) | Passed | Supporting | [`Obstructions.Physical.supports_iff`](../Obstructions/Physical.lean) |
| [joint-first](#joint-first) | [918–922](../paper/tensor-cascade-obstructions.tex#L918-L922) | Passed | Supporting | [`Obstructions.Physical.admits_iff`](../Obstructions/Physical.lean) |
| [physical-supports](#physical-supports) | [918–924](../paper/tensor-cascade-obstructions.tex#L918-L924) | Passed | Direct | [`Obstructions.Physical.classification`](../Obstructions/Physical.lean) |
| [witness-readings](#witness-readings) | [934–944](../paper/tensor-cascade-obstructions.tex#L934-L944) | Passed | Supporting | [`Obstructions.Physical.witness_denominators`](../Obstructions/PhysicalRat.lean) |
| [word-denominators](#word-denominators) | [944–947](../paper/tensor-cascade-obstructions.tex#L944-L947) | Passed | Supporting | [`Obstructions.Physical.denominators_dvd`](../Obstructions/PhysicalSplit.lean) |
| [exact-word-supports](#exact-word-supports) | [944–947](../paper/tensor-cascade-obstructions.tex#L944-L947) | Passed | Supporting | [`Obstructions.Physical.exact_local_words`](../Obstructions/Physical.lean) |
| [sharp-weights](#sharp-weights) | [944–951](../paper/tensor-cascade-obstructions.tex#L944-L951) | Passed | Direct | [`Obstructions.Physical.sharp_weights`](../Obstructions/PhysicalSplit.lean) |
| [overlapping-cover](#overlapping-cover) | [954–957](../paper/tensor-cascade-obstructions.tex#L954-L957) | Passed | Direct | [`Obstructions.Physical.overlapping_example`](../Obstructions/Physical.lean) |
| [no-tensor](#no-tensor) | [959–961](../paper/tensor-cascade-obstructions.tex#L959-L961) | Passed | Direct | [`Obstructions.Physical.no_tensor`](../Obstructions/Physical.lean) |
| [physical-facets](#physical-facets) | [959–961](../paper/tensor-cascade-obstructions.tex#L959-L961) | Passed | Supporting | [`Obstructions.Physical.facet_bound`](../Obstructions/Physical.lean) |
| [word-guards](#word-guards) | [965–966](../paper/tensor-cascade-obstructions.tex#L965-L966) | Passed | Supporting | [`Obstructions.Filter.run_iff_visits`](../Obstructions/FilterGuard.lean) |
| [uniform-clearance](#uniform-clearance) | [965–966](../paper/tensor-cascade-obstructions.tex#L965-L966) | Passed | Supporting | [`Obstructions.Filter.clears_iff_run`](../Obstructions/FilterGuard.lean) |
| [least-word](#least-word) | [965–966](../paper/tensor-cascade-obstructions.tex#L965-L966) | Passed | Supporting | [`Obstructions.Filter.wordWeight_spec`](../Obstructions/FilterMinimum.lean) |
| [word-divisor](#word-divisor) | [965–966](../paper/tensor-cascade-obstructions.tex#L965-L966) | Passed | Supporting | [`Obstructions.Filter.clears_iff_weight`](../Obstructions/FilterMinimum.lean) |
| [word-budget](#word-budget) | [965–966](../paper/tensor-cascade-obstructions.tex#L965-L966) | Passed | Supporting | [`Obstructions.Filter.catalogue_budget`](../Obstructions/FilterMinimum.lean) |
| [catalogue-attainment](#catalogue-attainment) | [965–966](../paper/tensor-cascade-obstructions.tex#L965-L966) | Passed | Supporting | [`Obstructions.Filter.catalogue_minimum`](../Obstructions/FilterMinimum.lean) |
| [catalogue-minimum](#catalogue-minimum) | [965–966](../paper/tensor-cascade-obstructions.tex#L965-L966) | Passed | Direct | [`Obstructions.Filter.physical_minimum`](../Obstructions/FilterMinimum.lean) |

## Statements and hypotheses

### compatible

Two register lists are compatible exactly when both are integral, the source length matches, and transport of that source gives the target.

**Assumptions**  Nonzero odds and two permutations of the same labels.

**Prerequisites**  [suffix-chart](#suffix-chart)

**Passage**  [81–82](../paper/tensor-cascade-obstructions.tex#L81-L82) · bytes `[3805,3927)`

```tex
The endpoints are \emph{compatible} when both are integral readings of a
single rational state in their respective orders.
```

```lean
Obstructions.Filter.compatible_iff :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order},
  (∀ (i : ℕ), a i ≠ 0) →
    List.Perm xs ys →
      ∀ (us vs : List ℚ),
        Obstructions.Filter.Compatible a xs ys us vs ↔
          Obstructions.Filter.Integral us ∧
            Obstructions.Filter.Integral vs ∧
              us.length = List.length xs ∧ vs = Obstructions.Basis.transport a xs ys us
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### real-scores

On any finite rectangle, positive real squared lengths realizing the marked product order exist exactly when nonnegative integer additive scores do.

**Assumptions**  The retained row and column sets are finite, possibly empty. Ranks encode the weak order including ties.

**Prerequisites**  [products-to-scores](#products-to-scores) · [scores-to-products](#scores-to-products)

**Passage**  [174–175](../paper/tensor-cascade-obstructions.tex#L174-L175) · bytes `[8976,9083)`

```tex
On any finite restriction the product order is realizable if and only
if it has nonnegative integer scores.
```

```lean
Obstructions.Lengths.restriction_iff :
∀ {R C : Type} (t : R × C → ℕ) (rows : Set R) (cols : Set C),
  rows.Finite →
    cols.Finite →
      ((∃ u v, Obstructions.Lengths.ProductOrder (fun x => t (↑x.1, ↑x.2)) u v) ↔
        ∃ r c, (∀ (i : R), 0 ≤ r i) ∧ (∀ (j : C), 0 ≤ c j) ∧ Obstructions.Tensor.Fits t r c rows cols)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### products-to-scores

A positive product representation on a finite grid gives nonnegative integer scores realizing all weak comparisons.

**Assumptions**  Finite axes and positive real row and column factors representing the given ranks. Empty axes and ties are allowed.

**Prerequisites**  [floor-error](#floor-error) · [tie-rounding](#tie-rounding) · [score-translation](#score-translation)

**Passage**  [174–187](../paper/tensor-cascade-obstructions.tex#L174-L187) · bytes `[8976,9726)`

```tex
On any finite restriction the product order is realizable if and only
if it has nonnegative integer scores. Indeed, if a positive gap occurs
between cell sums, multiply both lists of real scores by four divided
by the least such gap. Otherwise use scale one. This includes the empty
grid. Every positive rescaled gap is at least \(4\). At sample
\(m=0,1,\ldots\) replace the rescaled scores by
\(\lfloor m r_i\rfloor,\lfloor m c_j\rfloor\). For two cells \(x,y\)
write \(g_m(x,y)\) for their rounded sum at \(y\) minus that at \(x\).
If their rescaled gap is \(\delta\), then
\[
             |g_m(x,y)-m\delta|<2.
\]
Indeed each cell loses an amount in \([0,2)\). Thus a tied pair has
\(g_m\in\{-1,0,1\}\), while a positive gap gives \(g_{m+1}>g_m\).
```

```lean
Obstructions.Lengths.of_products :
∀ {R C : Type} [Fintype R] [Fintype C] {t : R × C → ℕ} {u : R → ℝ} {v : C → ℝ},
  Obstructions.Lengths.ProductOrder t u v →
    ∃ r c, (∀ (i : R), 0 ≤ r i) ∧ (∀ (j : C), 0 ≤ c j) ∧ Obstructions.Tensor.Fits t r c
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### floor-error

The rounded difference of two cell sums differs from the scaled real gap by strictly less than two at every natural sample.

**Assumptions**  Real row and column scores, with each coordinate rounded down individually.

**Prerequisites**  None

**Passage**  [178–186](../paper/tensor-cascade-obstructions.tex#L178-L186) · bytes `[9312,9639)`

```tex
At sample
\(m=0,1,\ldots\) replace the rescaled scores by
\(\lfloor m r_i\rfloor,\lfloor m c_j\rfloor\). For two cells \(x,y\)
write \(g_m(x,y)\) for their rounded sum at \(y\) minus that at \(x\).
If their rescaled gap is \(\delta\), then
\[
             |g_m(x,y)-m\delta|<2.
\]
Indeed each cell loses an amount in \([0,2)\).
```

```lean
Obstructions.Lengths.floor_error :
∀ {R C : Type} (r : R → ℝ) (c : C → ℝ) (m : ℕ) (x y : R × C),
  have δ := r y.1 + c y.2 - (r x.1 + c x.2);
  have g := ↑(Obstructions.Rounding.gap (Obstructions.Lengths.sample r) (Obstructions.Lengths.sample c) m x y);
  ↑m * δ - 2 < g ∧ g < ↑m * δ + 2
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### tie-rounding

Two samples among indices zero through 3^h preserve all comparisons on subtraction.

**Assumptions**  The h ordered ties are exhaustive, their integer gaps lie between minus one and one, and strict gaps increase strictly.

**Prerequisites**  [floor-error](#floor-error)

**Passage**  [189–192](../paper/tensor-cascade-obstructions.tex#L189-L192) · bytes `[9728,9992)`

```tex
List the \(h\) ordered tied pairs. Among the samples \(0,\ldots,3^h\)
two indices \(u<v\) have identical vectors of tied gaps. Subtract the
row and column scores at \(u\) from those at \(v\). Every tie now has
gap zero and every strict comparison has positive gap.
```

```lean
Obstructions.Rounding.integer_fit :
∀ {R C : Type} (t : R × C → ℕ) (r : ℕ → R → ℤ) (c : ℕ → C → ℤ) (ties : List (Obstructions.Tensor.Arrow R C)),
  (∀ (p q : R × C), (p, q) ∈ ties ↔ t p = t q) →
    (∀ (j : ℕ) (p q : R × C),
        t p = t q → -1 ≤ Obstructions.Rounding.gap r c j p q ∧ Obstructions.Rounding.gap r c j p q ≤ 1) →
      (∀ (a b : ℕ) (p q : R × C),
          a < b → t p < t q → Obstructions.Rounding.gap r c a p q < Obstructions.Rounding.gap r c b p q) →
        ∃ a b,
          a < b ∧ b ≤ 3 ^ ties.length ∧ Obstructions.Tensor.Fits t (fun i => r b i - r a i) fun k => c b k - c a k
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### score-translation

Two independent integer shifts make all scores nonnegative while preserving the weak order.

**Assumptions**  Integer scores realizing the ranks and exhaustive finite lists of the two axes.

**Prerequisites**  [tie-rounding](#tie-rounding)

**Passage**  [190–193](../paper/tensor-cascade-obstructions.tex#L190-L193) · bytes `[9798,10076)`

```tex
two indices \(u<v\) have identical vectors of tied gaps. Subtract the
row and column scores at \(u\) from those at \(v\). Every tie now has
gap zero and every strict comparison has positive gap. Translate each
list independently to make it nonnegative. Conversely integer scores
```

```lean
Obstructions.Rounding.nonnegative :
∀ {R C : Type} {t : R × C → ℕ} {r : R → ℤ} {c : C → ℤ} (rows : List R) (cols : List C),
  (∀ (i : R), i ∈ rows) →
    (∀ (j : C), j ∈ cols) →
      Obstructions.Tensor.Fits t r c →
        ∃ u v,
          (∀ (i : R), 0 ≤ r i + u) ∧
            (∀ (j : C), 0 ≤ c j + v) ∧ Obstructions.Tensor.Fits t (fun i => r i + u) fun j => c j + v
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### scores-to-products

Exponentiating fitting integer scores gives positive real factors representing the same product order.

**Assumptions**  Integer row and column scores fitting all marked comparisons, with no sign restriction.

**Prerequisites**  None

**Passage**  [193–195](../paper/tensor-cascade-obstructions.tex#L193-L195) · bytes `[10008,10180)`

```tex
list independently to make it nonnegative. Conversely integer scores
give squared lengths \(\exp(r_i)\) and \(\exp(c_j)\). The argument applies
to every finite restriction.
```

```lean
Obstructions.Lengths.of_scores :
∀ {R C : Type} {t : R × C → ℕ} {r : R → ℤ} {c : C → ℤ},
  Obstructions.Tensor.Fits t r c →
    Obstructions.Lengths.ProductOrder t (fun i => Real.exp ↑(r i)) fun j => Real.exp ↑(c j)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### unrestricted-scores

On any finite restriction positive product feasibility is equivalent to feasibility with integer scores of either sign.

**Assumptions**  Finite selected row and column sets in arbitrary ambient types, with the inherited ranks.

**Prerequisites**  [real-scores](#real-scores) · [scores-to-products](#scores-to-products)

**Passage**  [193–195](../paper/tensor-cascade-obstructions.tex#L193-L195) · bytes `[10008,10180)`

```tex
list independently to make it nonnegative. Conversely integer scores
give squared lengths \(\exp(r_i)\) and \(\exp(c_j)\). The argument applies
to every finite restriction.
```

```lean
Obstructions.Lengths.arbitrary_scores :
∀ {R C : Type} (t : R × C → ℕ) (rows : Set R) (cols : Set C),
  rows.Finite →
    cols.Finite →
      ((∃ u v, Obstructions.Lengths.ProductOrder (fun x => t (↑x.1, ↑x.2)) u v) ↔
        ∃ r c, Obstructions.Tensor.Fits t r c rows cols)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### cancellation

A balanced list of weakly forward arrows containing one strict arrow rules out a positive product realization.

**Assumptions**  Both axes are finite. Balance counts row and column occurrences with multiplicity.

**Prerequisites**  [integer-cancellation](#integer-cancellation) · [real-scores](#real-scores)

**Passage**  [206–207](../paper/tensor-cascade-obstructions.tex#L206-L207) · bytes `[10629,10713)`

```tex
A balanced list of forward arrows containing a strict arrow rules out
a realization.
```

```lean
Obstructions.Lengths.cancellation_real :
∀ {R C : Type} [Fintype R] [Fintype C] {t : R × C → ℕ} {xs : List (Obstructions.Tensor.Arrow R C)},
  Obstructions.Tensor.Obstruction t xs → ¬∃ u v, Obstructions.Lengths.ProductOrder t u v
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### integer-cancellation

A balanced list of weakly forward arrows with at least one strict comparison excludes every integer score representation.

**Assumptions**  Natural ranks on arbitrary axes and a finite list in which balance counts multiplicities.

**Prerequisites**  None

**Passage**  [210–211](../paper/tensor-cascade-obstructions.tex#L210-L211) · bytes `[10740,10877)`

```tex
Sum the score inequalities along the list. Balance makes the two sums
identical. A strict term would make the first sum strictly smaller.
```

```lean
Obstructions.Tensor.cancellation :
∀ {R C : Type} {t : R × C → ℕ} {xs : List (Obstructions.Tensor.Arrow R C)},
  Obstructions.Tensor.Obstruction t xs → ¬∃ r c, Obstructions.Tensor.Fits t r c
```

**Axiom dependencies**  propext

### assembled-edges

An edge occurs after assembling and closing the requested terms exactly when its ordered pair occurs in the original list.

**Assumptions**  An arbitrary list of ordered vertex pairs, allowing repetitions.

**Prerequisites**  None

**Passage**  [224–229](../paper/tensor-cascade-obstructions.tex#L224-L229) · bytes `[11236,11594)`

```tex
Thus \(C(x)*C(y)\) contributes precisely the edge \((x,y)\).
Next close the interfaces by taking \(\mathrm{cl}(A)=E_A\).
We use subtraction only on closed terms, where \(D-K\) means
\(D\setminus K\) and \(0=\varnothing\).
For a proposed list let \(D\) be the closure of the sum of its edge
terms, and \(D^{\rm rev}\) its edge reversal. The two graph tests in
```

```lean
Obstructions.Equations.Term.edges_iff :
∀ {α : Type} (xs : List (α × α)) (x y : α), (Obstructions.Equations.Term.assemble xs).edges x y ↔ (x, y) ∈ xs
```

**Axiom dependencies**  propext, Quot.sound

### category-equations

The list is a cancellation certificate precisely when it is balanced and its assembled, closed edges satisfy the two displayed differences.

**Assumptions**  Union is on edges and interfaces are forgotten before set subtraction.

**Prerequisites**  [assembled-edges](#assembled-edges)

**Passage**  [228–233](../paper/tensor-cascade-obstructions.tex#L228-L233) · bytes `[11458,11724)`

```tex
For a proposed list let \(D\) be the closure of the sum of its edge
terms, and \(D^{\rm rev}\) its edge reversal. The two graph tests in
Lemma~\ref{lem:cancel} are exactly
\begin{equation}\label{eq:ce}
                 D-K=0,\qquad D^{\rm rev}-K\ne 0.
\end{equation}
```

```lean
Obstructions.Equations.closed_certificate :
∀ {R C : Type} (t : R × C → ℕ) (l : List (Obstructions.Tensor.Arrow R C)),
  Obstructions.Tensor.Obstruction t l ↔
    Obstructions.Tensor.Balanced l ∧
      Obstructions.Equations.discard (Obstructions.Equations.Term.assemble l).edges
            (Obstructions.Equations.order t) =
          Obstructions.Equations.empty ∧
        Obstructions.Equations.discard (Obstructions.Equations.rev (Obstructions.Equations.Term.assemble l).edges)
            (Obstructions.Equations.order t) ≠
          Obstructions.Equations.empty
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### edge-differences

An obstruction is equivalent to list balance, an empty forward difference and a nonempty reverse difference on the requested edge set.

**Assumptions**  The reference relation is the weak order induced by the ranks, and subtraction is set difference.

**Prerequisites**  [assembled-edges](#assembled-edges)

**Passage**  [228–235](../paper/tensor-cascade-obstructions.tex#L228-L235) · bytes `[11458,11887)`

```tex
For a proposed list let \(D\) be the closure of the sum of its edge
terms, and \(D^{\rm rev}\) its edge reversal. The two graph tests in
Lemma~\ref{lem:cancel} are exactly
\begin{equation}\label{eq:ce}
                 D-K=0,\qquad D^{\rm rev}-K\ne 0.
\end{equation}
The first checks that every requested comparison belongs to the order. The second detects a
missing reverse comparison. We check balance on the list before taking
```

```lean
Obstructions.Equations.certificate_iff :
∀ {R C : Type} (t : R × C → ℕ) (l : List (Obstructions.Tensor.Arrow R C)),
  Obstructions.Tensor.Obstruction t l ↔
    Obstructions.Tensor.Balanced l ∧
      Obstructions.Equations.discard (Obstructions.Equations.requests l) (Obstructions.Equations.order t) =
          Obstructions.Equations.empty ∧
        Obstructions.Equations.discard (Obstructions.Equations.rev (Obstructions.Equations.requests l))
            (Obstructions.Equations.order t) ≠
          Obstructions.Equations.empty
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### repeat-arrow

Repeating the first request of the four-arrow list breaks balance while preserving its edge relation.

**Assumptions**  Use the displayed cycle and add one copy of its first arrow.

**Prerequisites**  [category-equations](#category-equations)

**Passage**  [235–237](../paper/tensor-cascade-obstructions.tex#L235-L237) · bytes `[11845,11988)`

```tex
We check balance on the list before taking
unions. In particular, duplicating one request can destroy balance
without changing either equation.
```

```lean
Obstructions.Patterns.repeated_request :
Obstructions.Tensor.Balanced Obstructions.Tensor.cycle ∧
  ¬Obstructions.Tensor.Balanced (((0, 1), 1, 0) :: Obstructions.Tensor.cycle) ∧
    Obstructions.Equations.requests (((0, 1), 1, 0) :: Obstructions.Tensor.cycle) =
      Obstructions.Equations.requests Obstructions.Tensor.cycle
```

**Axiom dependencies**  propext, Quot.sound

### tensor-products

Positive product feasibility for this table on any rectangle equals feasibility with strictly increasing nonnegative additive witnesses.

**Assumptions**  Any two subsets of the four levels on each side.

**Prerequisites**  [real-scores](#real-scores) · [tensor-deletion](#tensor-deletion)

**Passage**  [246–258](../paper/tensor-cascade-obstructions.tex#L246-L258) · bytes `[12379,12752)`

```tex
\begin{theorem}[Deletion obstruction]\label{thm:tensor}
The following strict rank table is realizable on a selected rectangle
if and only if a row or a column is missing.
\[
 T=\begin{pmatrix}
 1&2&5&7\\
 3&4&6&8\\
 9&11&13&14\\
 10&12&15&16
 \end{pmatrix}.
\]
On every proper rectangle the surviving scores can be chosen strictly
increasing and nonnegative on each factor.
```

```lean
Obstructions.Lengths.deletion :
∀ (rows cols : Set Obstructions.Tensor.I),
  (∃ u v, Obstructions.Lengths.ProductOrder (fun x => Obstructions.Tensor.table (↑x.1, ↑x.2)) u v) ↔
    ∃ r c, Obstructions.Tensor.Witness rows cols r c
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### table-strict

The displayed sixteen ranks are distinct and strictly increasing along rows and columns.

**Assumptions**  Indices run over the four rows and four columns.

**Prerequisites**  None

**Passage**  [247–256](../paper/tensor-cascade-obstructions.tex#L247-L256) · bytes `[12435,12639)`

```tex
The following strict rank table is realizable on a selected rectangle
if and only if a row or a column is missing.
\[
 T=\begin{pmatrix}
 1&2&5&7\\
 3&4&6&8\\
 9&11&13&14\\
 10&12&15&16
 \end{pmatrix}.
\]
```

```lean
Obstructions.Tensor.table_strict :
(∀ (i j k l : Obstructions.Tensor.I),
    Obstructions.Tensor.table (i, j) = Obstructions.Tensor.table (k, l) → i = k ∧ j = l) ∧
  (∀ (i j k : Obstructions.Tensor.I),
      i < k → Obstructions.Tensor.table (i, j) < Obstructions.Tensor.table (k, j)) ∧
    ∀ (i j l : Obstructions.Tensor.I), j < l → Obstructions.Tensor.table (i, j) < Obstructions.Tensor.table (i, l)
```

**Axiom dependencies**  propext

### tensor-deletion

Exactly the proper rectangles admit integer witnesses that are nonnegative and strictly increasing on each surviving axis.

**Assumptions**  Any two retained level predicates on this table, including an empty axis.

**Prerequisites**  [cycle](#cycle) · [proper-witness](#proper-witness) · [cancellation](#cancellation)

**Passage**  [247–258](../paper/tensor-cascade-obstructions.tex#L247-L258) · bytes `[12435,12752)`

```tex
The following strict rank table is realizable on a selected rectangle
if and only if a row or a column is missing.
\[
 T=\begin{pmatrix}
 1&2&5&7\\
 3&4&6&8\\
 9&11&13&14\\
 10&12&15&16
 \end{pmatrix}.
\]
On every proper rectangle the surviving scores can be chosen strictly
increasing and nonnegative on each factor.
```

```lean
Obstructions.Tensor.witness_iff :
∀ (rows cols : Obstructions.Tensor.I → Prop),
  (∃ r c, Obstructions.Tensor.Witness rows cols r c) ↔ (∃ i, ¬rows i) ∨ ∃ j, ¬cols j
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### cycle

The four displayed arrows form a balanced obstruction.

**Assumptions**  Use the displayed ranks and one copy of each arrow.

**Prerequisites**  [table-strict](#table-strict)

**Passage**  [261–267](../paper/tensor-cascade-obstructions.tex#L261-L267) · bytes `[12781,13041)`

```tex
Denote the cell in row \(i\), column \(j\) by \(ij\). The four arrows
\[
 12\longrightarrow21,\qquad 23\longrightarrow14,\qquad
 34\longrightarrow43,\qquad 41\longrightarrow32
\]
compare ranks \(2<3,\ 6<7,\ 14<15,\ 10<11\). Each level occurs once on
each side.
```

```lean
Obstructions.Tensor.cycle_obstructs :
Obstructions.Tensor.Obstruction Obstructions.Tensor.table Obstructions.Tensor.cycle
```

**Axiom dependencies**  propext

### full-grid-failure

No integer scores realize the full displayed table, even without monotonicity or sign restrictions on the scores.

**Assumptions**  All four rows and columns are retained.

**Prerequisites**  [cycle](#cycle) · [integer-cancellation](#integer-cancellation)

**Passage**  [261–272](../paper/tensor-cascade-obstructions.tex#L261-L272) · bytes `[12781,13259)`

```tex
Denote the cell in row \(i\), column \(j\) by \(ij\). The four arrows
\[
 12\longrightarrow21,\qquad 23\longrightarrow14,\qquad
 34\longrightarrow43,\qquad 41\longrightarrow32
\]
compare ranks \(2<3,\ 6<7,\ 14<15,\ 10<11\). Each level occurs once on
each side. In the notation of~\eqref{eq:ce}, close the term
\[
 D=\mathrm{cl}\bigl(C(12)*C(21)+C(23)*C(14)+C(34)*C(43)+C(41)*C(32)\bigr).
\]
Here \(D-K=0\) while \(D^{\rm rev}-K=D^{\rm rev}\ne0\).
Lemma~\ref{lem:cancel} applies.
```

```lean
Obstructions.Tensor.not_realizable :
¬∃ r c, Obstructions.Tensor.Fits Obstructions.Tensor.table r c
```

**Axiom dependencies**  propext

### row-deletions

For each omitted row, the displayed row-deletion scores fit the remaining ranks and are nonnegative and strictly increasing on the surviving axes.

**Assumptions**  All columns and exactly three of the four rows are retained in their original order.

**Prerequisites**  None

**Passage**  [274–282](../paper/tensor-cascade-obstructions.tex#L274-L282) · bytes `[13261,13586)`

```tex
For a single deletion take the following scores, listed in the original
order of surviving levels. Each line covers either of two deletions.
\begin{center}
\begin{tabular}{@{}lll@{}}
\toprule
Omitted level & Row scores & Column scores\\
\midrule
Row 1 or 2 & \(0,8,10\) & \(0,3,6,7\)\\
Row 3 or 4 & \(0,2,10\) & \(0,1,4,7\)\\
```

```lean
Obstructions.Tensor.row_deletions :
∀ (d : Obstructions.Tensor.I),
  Obstructions.Tensor.Witness (fun x => x ≠ d) (fun x => True) (Obstructions.Tensor.dropRow d).1
    (Obstructions.Tensor.dropRow d).2
```

**Axiom dependencies**  propext

### column-deletions

For each omitted column, the displayed column-deletion scores fit the remaining ranks and are nonnegative and strictly increasing on the surviving axes.

**Assumptions**  All rows and exactly three of the four columns are retained in their original order.

**Prerequisites**  None

**Passage**  [283–284](../paper/tensor-cascade-obstructions.tex#L283-L284) · bytes `[13587,13673)`

```tex
Column 1 or 2 & \(0,1,8,11\) & \(0,4,6\)\\
Column 3 or 4 & \(0,3,10,11\) & \(0,2,6\)\\
```

```lean
Obstructions.Tensor.col_deletions :
∀ (d : Obstructions.Tensor.I),
  Obstructions.Tensor.Witness (fun x => True) (fun x => x ≠ d) (Obstructions.Tensor.dropCol d).1
    (Obstructions.Tensor.dropCol d).2
```

**Axiom dependencies**  propext

### restrict-witness

A fitting nonnegative strictly increasing witness remains one after further deletion of any rows and columns.

**Assumptions**  A witness on one rectangle of the displayed table and a subrectangle of it.

**Prerequisites**  None

**Passage**  [298–299](../paper/tensor-cascade-obstructions.tex#L298-L299) · bytes `[13981,14119)`

```tex
These increasing lists verify~\eqref{eq:fits} on all eight deletions.
Every proper rectangle inherits one of the witnesses by restriction.
```

```lean
Obstructions.Tensor.Witness.restrict :
∀ {rows cols rows' cols' : Obstructions.Tensor.I → Prop} {r c : Obstructions.Tensor.I → ℤ},
  Obstructions.Tensor.Witness rows cols r c →
    (∀ (i : Obstructions.Tensor.I), rows' i → rows i) →
      (∀ (j : Obstructions.Tensor.I), cols' j → cols j) → Obstructions.Tensor.Witness rows' cols' r c
```

**Axiom dependencies**  propext

### proper-witness

Every rectangle missing at least one row or column inherits a nonnegative strictly increasing witness.

**Assumptions**  Any retained subsets of the four rows and four columns other than the full pair.

**Prerequisites**  [row-deletions](#row-deletions) · [column-deletions](#column-deletions) · [restrict-witness](#restrict-witness)

**Passage**  [298–299](../paper/tensor-cascade-obstructions.tex#L298-L299) · bytes `[13981,14119)`

```tex
These increasing lists verify~\eqref{eq:fits} on all eight deletions.
Every proper rectangle inherits one of the witnesses by restriction.
```

```lean
Obstructions.Tensor.proper_realizable :
∀ (rows cols : Obstructions.Tensor.I → Prop),
  ((∃ i, ¬rows i) ∨ ∃ j, ¬cols j) → ∃ r c, Obstructions.Tensor.Witness rows cols r c
```

**Axiom dependencies**  propext

### levels

Every balanced obstruction of the table uses all four rows and all four columns among its tails.

**Assumptions**  Forward comparisons with at least one strict one, with multiplicities allowed.

**Prerequisites**  [tensor-deletion](#tensor-deletion)

**Passage**  [303–305](../paper/tensor-cascade-obstructions.tex#L303-L305) · bytes `[14169,14385)`

```tex
The certificate has four distinct comparisons. Every obstructing list
must use all four rows and all four columns. Otherwise restrict to the
levels that occur and apply Lemma~\ref{lem:cancel} to the inherited scores.
```

```lean
Obstructions.Patterns.all_levels :
∀ {l : List (Obstructions.Tensor.Arrow Obstructions.Tensor.I Obstructions.Tensor.I)},
  Obstructions.Tensor.Obstruction Obstructions.Tensor.table l →
    (∀ (i : Obstructions.Tensor.I), i ∈ List.map (fun x => x.1.1) l) ∧
      ∀ (j : Obstructions.Tensor.I), j ∈ List.map (fun x => x.1.2) l
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### comparison-length

The exhibited obstruction has length four and every obstruction of the same table has length at least four, counting repetitions.

**Assumptions**  The given ranks and any balanced list of forward arrows that includes a strict arrow.

**Prerequisites**  [cycle](#cycle) · [levels](#levels)

**Passage**  [303–308](../paper/tensor-cascade-obstructions.tex#L303-L308) · bytes `[14169,14592)`

```tex
The certificate has four distinct comparisons. Every obstructing list
must use all four rows and all four columns. Otherwise restrict to the
levels that occur and apply Lemma~\ref{lem:cancel} to the inherited scores.
By balance every participating row must occur among the tails, so at
least four distinct comparisons are necessary, even with repetitions.
Thus four is the exact comparison minimum for this table. The eight
```

```lean
Obstructions.Patterns.comparison_minimum :
Obstructions.Tensor.Obstruction Obstructions.Tensor.table Obstructions.Tensor.cycle ∧
  Obstructions.Tensor.cycle.length = 4 ∧
    ∀ (l : List (Obstructions.Tensor.Arrow Obstructions.Tensor.I Obstructions.Tensor.I)),
      Obstructions.Tensor.Obstruction Obstructions.Tensor.table l → 4 ≤ l.length
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### comparison-count

The minimum number of distinct ordered cell comparisons in an obstructing list is four.

**Assumptions**  The fixed table, allowing repetitions.

**Prerequisites**  [levels](#levels) · [cycle](#cycle)

**Passage**  [306–308](../paper/tensor-cascade-obstructions.tex#L306-L308) · bytes `[14386,14582)`

```tex
By balance every participating row must occur among the tails, so at
least four distinct comparisons are necessary, even with repetitions.
Thus four is the exact comparison minimum for this table.
```

```lean
Obstructions.Lengths.distinct_comparisons :
Obstructions.Tensor.Obstruction Obstructions.Tensor.table Obstructions.Tensor.cycle ∧
  Obstructions.Tensor.cycle.toFinset.card = 4 ∧
    ∀ (l : List (Obstructions.Tensor.Arrow Obstructions.Tensor.I Obstructions.Tensor.I)),
      Obstructions.Tensor.Obstruction Obstructions.Tensor.table l → 4 ≤ l.toFinset.card
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### taboo-tests

The table is nonadditive and avoids all printed T3, T41 and T42 tests, including reversals and transposes.

**Assumptions**  Patterns are read on submatrices selected by row and column deletion, as in Remark 6.

**Prerequisites**  [tensor-deletion](#tensor-deletion)

**Passage**  [319–323](../paper/tensor-cascade-obstructions.tex#L319-L323) · bytes `[15210,15569)`

```tex
Every occurrence would give a balanced strict certificate inside a proper
rectangle. The witnesses above exclude all such occurrences. We also
checked the printed inequalities directly on every selection, in both
orientations and with each direction of comparison. The table therefore
disproves sufficiency of this list under the paper's submatrix convention.
```

```lean
Obstructions.Patterns.printed_tests :
(¬∃ r c, Obstructions.Tensor.Fits Obstructions.Tensor.table r c) ∧
  ∀ (d : Obstructions.Tensor.I) (tr s : Bool),
    ¬Obstructions.Patterns.T41 (Obstructions.Patterns.selected d tr) s ∧
      ¬Obstructions.Patterns.T42 (Obstructions.Patterns.selected d tr) s ∧
        ∀ (e : Obstructions.Tensor.I),
          ¬Obstructions.Patterns.T3
              (fun i j => Obstructions.Patterns.selected d tr i (Obstructions.Patterns.skipIndex e j)) s
```

**Axiom dependencies**  propext, Quot.sound

### transversals

All four inequalities are strict and the two lists of cells are disjoint without repetitions.

**Assumptions**  The four designated comparisons in the displayed order.

**Prerequisites**  [cycle](#cycle)

**Passage**  [327–328](../paper/tensor-cascade-obstructions.tex#L327-L328) · bytes `[15659,15799)`

```tex
Our two four-cell sets are disjoint transversals. They instantiate the
obstruction of Araujo et al.\ \cite[Prop.~2.1, p.~4]{AraujoEtAl2023}.
```

```lean
Obstructions.Lengths.disjoint_arrows :
(List.map Prod.fst Obstructions.Tensor.cycle).Nodup ∧
  (List.map Prod.snd Obstructions.Tensor.cycle).Nodup ∧
    (∀ x ∈ List.map Prod.fst Obstructions.Tensor.cycle, x ∉ List.map Prod.snd Obstructions.Tensor.cycle) ∧
      ∀ x ∈ Obstructions.Tensor.cycle, Obstructions.Tensor.table x.1 < Obstructions.Tensor.table x.2
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### scalar-division

The one-dimensional matrix chart for a positive weight reads each rational coordinate as that coordinate divided by the weight.

**Assumptions**  Any positive natural weight and rational one-dimensional input.

**Prerequisites**  None

**Passage**  [337–339](../paper/tensor-cascade-obstructions.tex#L337-L339) · bytes `[16155,16355)`

```tex
\(p\)-integral. A scalar chart with weight \(d\in\Z_{>0}\) records a
common state \(x\) as \(x/d\). A change of charts preserves \(x\).
Starting and ending with the identity chart, a path through this
```

```lean
Obstructions.ScalarSupport.divide_read :
∀ {d : ℕ} (hd : 0 < d) (w : Obstructions.ScalarChart.Col 1) (i : Fin 1),
  Obstructions.ScalarChart.act (Obstructions.ScalarSupport.divide d hd).read w i = w i / ↑d
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### scalar-identity

The endpoint identity chart returns the original one-dimensional common state.

**Assumptions**  Any rational state of dimension one.

**Prerequisites**  None

**Passage**  [339–341](../paper/tensor-cascade-obstructions.tex#L339-L341) · bytes `[16291,16501)`

```tex
Starting and ending with the identity chart, a path through this
intermediate chart carries the unit state \(1\) at \(p\) precisely when
\(p\nmid d\). The same test works for carrying \emph{every} integer state
```

```lean
Obstructions.ScalarSupport.identity_read :
∀ (w : Obstructions.ScalarChart.Col 1), Obstructions.ScalarChart.act Obstructions.ScalarSupport.idChart.read w = w
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### unit-test

A prime test on the unit state is equivalent to testing all integer states on the same one-dimensional route.

**Assumptions**  Invertible rational scalar charts and a prime.

**Prerequisites**  None

**Passage**  [339–342](../paper/tensor-cascade-obstructions.tex#L339-L342) · bytes `[16291,16525)`

```tex
Starting and ending with the identity chart, a path through this
intermediate chart carries the unit state \(1\) at \(p\) precisely when
\(p\nmid d\). The same test works for carrying \emph{every} integer state
at \(p\), by linearity.
```

```lean
Obstructions.ScalarSupport.unit_iff :
∀ {V : Type} (P : V → Obstructions.ScalarChart.Iso 1) (q : List V) {r : ℕ},
  Obstructions.Scalar.Prime r →
    (Obstructions.ScalarChart.AtPrime P (fun x => x = fun x => 1) q r ↔
      Obstructions.ScalarChart.AtPrime P Obstructions.ScalarSupport.integers q r)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### branch-prime

A two-edge branch passes a prime on all integer inputs precisely when the prime does not divide the intermediate chart weight.

**Assumptions**  Positive natural branch weights, one branch and one prime.

**Prerequisites**  [scalar-division](#scalar-division) · [scalar-identity](#scalar-identity)

**Passage**  [339–342](../paper/tensor-cascade-obstructions.tex#L339-L342) · bytes `[16291,16525)`

```tex
Starting and ending with the identity chart, a path through this
intermediate chart carries the unit state \(1\) at \(p\) precisely when
\(p\nmid d\). The same test works for carrying \emph{every} integer state
at \(p\), by linearity.
```

```lean
Obstructions.ScalarSupport.branch_support :
∀ {β : Type} (d : β → ℕ) (hd : ∀ (b : β), 0 < d b) (b : β) {p : ℕ},
  Obstructions.Scalar.Prime p →
    (Obstructions.ScalarChart.AtPrime (Obstructions.ScalarSupport.charts d hd) Obstructions.ScalarSupport.integers
        (Obstructions.ScalarSupport.branch b) p ↔
      ¬p ∣ d b)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### prime-labels

Every finitely enumerated set of labels admits an injective prime assignment.

**Assumptions**  An exhaustive finite label list.

**Prerequisites**  None

**Passage**  [344–346](../paper/tensor-cascade-obstructions.tex#L344-L346) · bytes `[16527,16676)`

```tex
Choose distinct primes \(p_i\) for \(i\in U\). Such a choice always
exists by taking a prime divisor of one plus the product of those
already chosen.
```

```lean
Obstructions.ScalarSupport.prime_assignment :
∀ {α : Type} (labels : List α),
  (∀ (i : α), i ∈ labels) → ∃ r, (∀ (i : α), Obstructions.Scalar.Prime (r i)) ∧ ∀ (i j : α), r i = r j → i = j
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### branch-joint

One walk serves all requested prime labels on all integer states exactly when one branch weight avoids divisibility by each requested prime.

**Assumptions**  A positive weight for each branch, prime labels and any requested subset.

**Prerequisites**  [branch-walks](#branch-walks) · [branch-prime](#branch-prime)

**Passage**  [346–349](../paper/tensor-cascade-obstructions.tex#L346-L349) · bytes `[16661,16913)`

```tex
already chosen. The support of a route is
the set of labels \(i\) at which every chart along it accepts the unit
state at \(p_i\). A route works on \(S\) if its support contains \(S\).
No agreement of the denominators at different vertices is required.
```

```lean
Obstructions.ScalarSupport.works_iff :
∀ {α β : Type} (d : β → ℕ) (hd : ∀ (b : β), 0 < d b) (p : α → ℕ),
  (∀ (i : α), Obstructions.Scalar.Prime (p i)) →
    ∀ (A : α → Prop), Obstructions.ScalarSupport.Works d hd p A ↔ ∃ b, ∀ (i : α), A i → ¬p i ∣ d b
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### restriction-supports

Every finite nonempty downward-closed family has a two-edge scalar realization with one intermediate chart per facet and exactly its prescribed support.

**Assumptions**  An exhaustive label list and an injective prime assignment. One walk serves every requested label and every integer.

**Prerequisites**  [unit-test](#unit-test) · [prime-labels](#prime-labels)

**Passage**  [352–359](../paper/tensor-cascade-obstructions.tex#L352-L359) · bytes `[16983,17282)`

```tex
Every finite restriction family \(\F\) is realized by a directed graph
of scalar charts with two identity endpoints. More precisely, for every
\(S\subseteq U\),
\[
 S\in\F\quad\Longleftrightarrow\quad
 \text{one route works at all \(p_i\) with \(i\in S\)} .
\]
One two-edge route per facet suffices.
```

```lean
Obstructions.ScalarSupport.realize :
∀ {α : Type} (labels : List α) (p : α → ℕ),
  (∀ (i : α), i ∈ labels) →
    ∀ (pr : ∀ (i : α), Obstructions.Scalar.Prime (p i)),
      (∀ (i j : α), p i = p j → i = j) →
        ∀ (F : (α → Prop) → Prop),
          (∃ A, F A) →
            (∀ (A B : α → Prop), Obstructions.Link.Sub A B → F B → F A) →
              (∃ bs, bs ≠ [] ∧ ∀ (b : Obstructions.ScalarSupport.Faces F), b ∈ bs) ∧
                (∀ (A : α → Prop),
                    F A ↔ Obstructions.ScalarSupport.Works (Obstructions.ScalarSupport.faceDen labels p F) ⋯ p A) ∧
                  ∀ (b : Obstructions.ScalarSupport.Faces F) (i : α),
                    Obstructions.ScalarChart.AtPrime
                        (Obstructions.ScalarSupport.charts (Obstructions.ScalarSupport.faceDen labels p F) ⋯)
                        Obstructions.ScalarSupport.integers (Obstructions.ScalarSupport.branch b) (p i) ↔
                      ↑b i
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### family-realization

Every finite nonempty downward-closed family admits a choice of distinct primes and a finite nonempty catalogue of facets whose branch graph realizes the family.

**Assumptions**  An exhaustive list of labels and the family, with no prime assignment supplied.

**Prerequisites**  [prime-labels](#prime-labels) · [restriction-supports](#restriction-supports)

**Passage**  [352–359](../paper/tensor-cascade-obstructions.tex#L352-L359) · bytes `[16983,17312)`

```tex
Every finite restriction family \(\F\) is realized by a directed graph
of scalar charts with two identity endpoints. More precisely, for every
\(S\subseteq U\),
\[
 S\in\F\quad\Longleftrightarrow\quad
 \text{one route works at all \(p_i\) with \(i\in S\)} .
\]
One two-edge route per facet suffices. In every realization by route
```

```lean
Obstructions.ScalarSupport.unlabeled_realization :
∀ {α : Type} (labels : List α),
  (∀ (i : α), i ∈ labels) →
    ∀ (F : (α → Prop) → Prop),
      (∃ A, F A) →
        (∀ (A B : α → Prop), Obstructions.Link.Sub A B → F B → F A) →
          ∃ r,
            ∃ (hr : ∀ (i : α), Obstructions.Scalar.Prime (r i)),
              (∀ (i j : α), r i = r j → i = j) ∧
                (∃ bs, bs ≠ [] ∧ ∀ (b : Obstructions.ScalarSupport.Faces F), b ∈ bs) ∧
                  ∀ (A : α → Prop),
                    F A ↔ Obstructions.ScalarSupport.Works (Obstructions.ScalarSupport.faceDen labels r F) ⋯ r A
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### facet-necessity

Each maximal feasible set equals the support of a complete walk in every directed realization by route supports.

**Assumptions**  Feasibility is inclusion in the test set of some source-to-target walk.

**Prerequisites**  None

**Passage**  [359–360](../paper/tensor-cascade-obstructions.tex#L359-L360) · bytes `[17283,17366)`

```tex
In every realization by route
supports, each facet must occur as an actual support.
```

```lean
Obstructions.ScalarSupport.facet_necessary :
∀ {α V : Type} (edge : V → V → Prop) (s t : V) (F : (α → Prop) → Prop) (test : List V → α → Prop),
  (∀ (A : α → Prop), F A ↔ ∃ q, Obstructions.ScalarWalk.Walk edge s t q ∧ Obstructions.Link.Sub A (test q)) →
    ∀ {B : α → Prop}, Obstructions.Link.Facet F B → ∃ q, Obstructions.ScalarWalk.Walk edge s t q ∧ test q = B
```

**Axiom dependencies**  propext, Quot.sound

### branch-walks

Every complete directed walk in the constructed graph goes through exactly one intermediate branch, and each such itinerary is a walk.

**Assumptions**  The edge relation contains only source-to-branch and branch-to-sink edges.

**Prerequisites**  None

**Passage**  [363–369](../paper/tensor-cascade-obstructions.tex#L363-L369) · bytes `[17395,17737)`

```tex
For each facet \(B\) put a separate vertex between the source and the
target, with weight
\begin{equation}\label{eq:face}
                       d_B=\prod_{i\in U\setminus B}p_i .
\end{equation}
Use only the two edges through each such vertex. Unique prime divisibility
gives \(p_i\nmid d_B\) exactly for \(i\in B\). The empty product is one.
```

```lean
Obstructions.ScalarSupport.complete_walk :
∀ {β : Type} {q : List (Obstructions.ScalarSupport.Vertex β)},
  Obstructions.ScalarWalk.Walk Obstructions.ScalarSupport.Edge Obstructions.ScalarSupport.Vertex.source
      Obstructions.ScalarSupport.Vertex.sink q ↔
    ∃ b, q = Obstructions.ScalarSupport.branch b
```

**Axiom dependencies**  None

### facet-divisors

A prime divides the product for a face exactly when it labels an omitted member of the enumerated list.

**Assumptions**  A finite list of labels, a prime assigned to each and any test prime.

**Prerequisites**  None

**Passage**  [363–369](../paper/tensor-cascade-obstructions.tex#L363-L369) · bytes `[17395,17737)`

```tex
For each facet \(B\) put a separate vertex between the source and the
target, with weight
\begin{equation}\label{eq:face}
                       d_B=\prod_{i\in U\setminus B}p_i .
\end{equation}
Use only the two edges through each such vertex. Unique prime divisibility
gives \(p_i\nmid d_B\) exactly for \(i\in B\). The empty product is one.
```

```lean
Obstructions.Transfer.divisor_iff :
∀ {α : Type} (labels : List α) (prime : α → ℕ) {p : ℕ},
  Obstructions.Scalar.Prime p →
    (∀ (i : α), Obstructions.Scalar.Prime (prime i)) →
      ∀ (B : α → Prop), p ∣ Obstructions.Transfer.weight labels prime B ↔ ∃ i ∈ labels, p = prime i ∧ ¬B i
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### facet-support

A designated prime fails to divide a face weight precisely when its own label belongs to the face.

**Assumptions**  An exhaustive list and an injective prime assignment.

**Prerequisites**  [facet-divisors](#facet-divisors)

**Passage**  [365–369](../paper/tensor-cascade-obstructions.tex#L365-L369) · bytes `[17485,17737)`

```tex
\begin{equation}\label{eq:face}
                       d_B=\prod_{i\in U\setminus B}p_i .
\end{equation}
Use only the two edges through each such vertex. Unique prime divisibility
gives \(p_i\nmid d_B\) exactly for \(i\in B\). The empty product is one.
```

```lean
Obstructions.Transfer.supported :
∀ {α : Type} (labels : List α) (prime : α → ℕ),
  (∀ (i : α), i ∈ labels) →
    (∀ (i : α), Obstructions.Scalar.Prime (prime i)) →
      (∀ (i j : α), prime i = prime j → i = j) →
        ∀ (B : α → Prop) (i : α), ¬prime i ∣ Obstructions.Transfer.weight labels prime B ↔ B i
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### tensor-transfer

The additive-score restrictions of any finite rank table have a scalar support representation by their facets.

**Assumptions**  Enumerate the disjoint union of row and column labels and assign distinct primes.

**Prerequisites**  [restriction-supports](#restriction-supports)

**Passage**  [382–384](../paper/tensor-cascade-obstructions.tex#L382-L384) · bytes `[18299,18462)`

```tex
For any table in Section~\ref{sec:tensor} take \(U\) to be the disjoint
union of row and column labels. Feasibility in~\eqref{eq:fits} is closed
under restriction.
```

```lean
Obstructions.Link.tensor_transfer :
∀ {R C : Type} (t : R × C → ℕ) (levels : List (R ⊕ C)) (q : R ⊕ C → ℕ),
  (∀ (i : R ⊕ C), i ∈ levels) →
    (∀ (i : R ⊕ C), Obstructions.Scalar.Prime (q i)) →
      (∀ (i j : R ⊕ C), q i = q j → i = j) →
        ∃ faces,
          (∀ (B : R ⊕ C → Prop), B ∈ faces ↔ Obstructions.Link.Facet (Obstructions.Link.FitsOn t) B) ∧
            ∀ (S : R ⊕ C → Prop), Obstructions.Link.FitsOn t S ↔ Obstructions.Transfer.Joint levels q faces S
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### fit-restrictions

The fitting restrictions of the displayed table are exactly the proper subsets of the disjoint union of row and column labels.

**Assumptions**  Arbitrary row and column predicates, with unrestricted integer scores.

**Prerequisites**  [proper-witness](#proper-witness) · [full-grid-failure](#full-grid-failure)

**Passage**  [382–388](../paper/tensor-cascade-obstructions.tex#L382-L388) · bytes `[18299,18567)`

```tex
For any table in Section~\ref{sec:tensor} take \(U\) to be the disjoint
union of row and column labels. Feasibility in~\eqref{eq:fits} is closed
under restriction. Theorem~\ref{thm:tensor} gives the particularly simple
case
\[
  \F=2^U\setminus\{U\}, \qquad |U|=8 .
\]
```

```lean
Obstructions.Tensor.realizable_iff :
∀ (rows cols : Obstructions.Tensor.I → Prop),
  (∃ r c, Obstructions.Tensor.Fits Obstructions.Tensor.table r c rows cols) ↔ (∃ i, ¬rows i) ∨ ∃ j, ¬cols j
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### eight-routes

The eight charts dividing by the assigned label primes realize exactly the fitting restrictions of the table.

**Assumptions**  One distinct prime per level and identity endpoints.

**Prerequisites**  [tensor-deletion](#tensor-deletion) · [restriction-supports](#restriction-supports)

**Passage**  [389–392](../paper/tensor-cascade-obstructions.tex#L389-L392) · bytes `[18568,18846)`

```tex
Thus eight supports are necessary and sufficient. Assign primes
\(2,3,5,7\) to the rows and \(11,13,17,19\) to the columns. Route \(i\)
has chart \(x\mapsto x/p_i\). It passes precisely the tests other than
\(i\). Any seven designated primes can share a route. All eight cannot.
```

```lean
Obstructions.ScalarSupport.eight_upper :
∀ (r : Obstructions.Link.Level → ℕ) (prime : ∀ (i : Obstructions.Link.Level), Obstructions.Scalar.Prime (r i)),
  (∀ (i j : Obstructions.Link.Level), r i = r j → i = j) →
    ∀ (A : Obstructions.Link.Level → Prop),
      Obstructions.Link.FitsOn Obstructions.Tensor.table A ↔ Obstructions.ScalarSupport.Works r ⋯ r A
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### vertex-bound

Every directed realization with accepting endpoints needs at least eight different intermediate vertices, even with shared routes.

**Assumptions**  The visited-vertex tests realize the displayed table on all subsets and both endpoints pass all labels.

**Prerequisites**  [tensor-deletion](#tensor-deletion) · [unit-test](#unit-test)

**Passage**  [395–397](../paper/tensor-cascade-obstructions.tex#L395-L397) · bytes `[18903,19120)`

```tex
Every chart graph with identity endpoints realizing this table's restriction family by testing
the unit state at the eight designated primes needs at least eight
intermediate vertices, even when routes share vertices.
```

```lean
Obstructions.ScalarSupport.eight_lower :
∀ {V : Type} (edge : V → V → Prop) (s t : V) (ok : V → Obstructions.Link.Level → Prop),
  (∀ (i : Obstructions.Link.Level), ok s i) →
    (∀ (i : Obstructions.Link.Level), ok t i) →
      (∀ (A : Obstructions.Tensor.I ⊕ Obstructions.Tensor.I → Prop),
          Obstructions.Link.FitsOn Obstructions.Tensor.table A ↔
            ∃ q,
              Obstructions.ScalarWalk.Walk edge s t q ∧
                ∀ v ∈ q, ∀ (i : Obstructions.Tensor.I ⊕ Obstructions.Tensor.I), A i → ok v i) →
        ∃ f,
          (∀ (i j : Obstructions.Link.Level), f i = f j → i = j) ∧
            (∀ (i : Obstructions.Link.Level), f i ≠ s ∧ f i ≠ t) ∧
              ∀ (i j : Obstructions.Link.Level), ok (f i) j ↔ i ≠ j
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### proper-construction

With one branch per label and the corresponding prime as its weight, exactly the proper test sets are feasible.

**Assumptions**  Distinct prime labels, and the same assignment used for branch weights and tests.

**Prerequisites**  [branch-joint](#branch-joint)

**Passage**  [400–407](../paper/tensor-cascade-obstructions.tex#L400-L407) · bytes `[19151,19690)`

```tex
For each label \(i\), choose a path passing every test except \(i\).
Some visited vertex must reject \(i\), since a path passing every test
is impossible. That vertex accepts all other labels. The identity
endpoints cannot be that vertex, and different \(i\)'s require different
vertices. The eight charts above attain the bound.
\end{proof}
The same vertex bound holds with eight replaced by the size of any
nonempty label set whose feasible subsets are precisely the proper ones. The construction preserves joint feasibility. It does not
```

```lean
Obstructions.ScalarSupport.proper_upper :
∀ {α : Type} (p : α → ℕ) (pr : ∀ (i : α), Obstructions.Scalar.Prime (p i)),
  (∀ (i j : α), p i = p j → i = j) → ∀ (A : α → Prop), (∃ i, ¬A i) ↔ Obstructions.ScalarSupport.Works p ⋯ p A
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### general-vertices

A distinct intermediate vertex is necessary for each label when exactly the proper test sets are feasible.

**Assumptions**  The two endpoints accept every test and visits are along directed walks.

**Prerequisites**  None

**Passage**  [406–408](../paper/tensor-cascade-obstructions.tex#L406-L408) · bytes `[19493,19745)`

```tex
The same vertex bound holds with eight replaced by the size of any
nonempty label set whose feasible subsets are precisely the proper ones. The construction preserves joint feasibility. It does not
identify a numerical tensor score with a filter state.
```

```lean
Obstructions.ScalarSupport.proper_lower :
∀ {α V : Type} (edge : V → V → Prop) (s t : V) (ok : V → α → Prop),
  (∀ (i : α), ok s i) →
    (∀ (i : α), ok t i) →
      (∀ (A : α → Prop),
          (∃ i, ¬A i) ↔ ∃ q, Obstructions.ScalarWalk.Walk edge s t q ∧ ∀ v ∈ q, ∀ (i : α), A i → ok v i) →
        ∃ f, (∀ (i j : α), f i = f j → i = j) ∧ (∀ (i : α), f i ≠ s ∧ f i ≠ t) ∧ ∀ (i j : α), ok (f i) j ↔ i ≠ j
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### matrix-product

The action of the product of two rational matrices equals the successive actions in the indicated order.

**Assumptions**  Two square matrices of the same finite dimension and any rational column.

**Prerequisites**  None

**Passage**  [412–415](../paper/tensor-cascade-obstructions.tex#L412-L415) · bytes `[19822,20105)`

```tex
We now fix a finite directed graph and a rational invertible \(n\times n\)
matrix \(P_v\) at each vertex \(v\). In common coordinates \(w\in\Q^n\)
the physical state is \(P_vw\), and traversing \(u\to v\) acts by
\(P_vP_u^{-1}\). Products telescope. For source \(s\) and target \(t\)
```

```lean
Obstructions.ScalarChart.product_act :
∀ {n : ℕ} (A B : Obstructions.ScalarChart.Matrix n) (w : Obstructions.ScalarChart.Col n),
  Obstructions.ScalarChart.act (Obstructions.ScalarChart.product A B) w =
    Obstructions.ScalarChart.act A (Obstructions.ScalarChart.act B w)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### chart-transfer

A chart transfer sends the source reading of a common column to the destination reading of that same column.

**Assumptions**  Rational charts with two-sided inverses, two vertices and an arbitrary common column.

**Prerequisites**  [matrix-product](#matrix-product)

**Passage**  [412–415](../paper/tensor-cascade-obstructions.tex#L412-L415) · bytes `[19822,20105)`

```tex
We now fix a finite directed graph and a rational invertible \(n\times n\)
matrix \(P_v\) at each vertex \(v\). In common coordinates \(w\in\Q^n\)
the physical state is \(P_vw\), and traversing \(u\to v\) acts by
\(P_vP_u^{-1}\). Products telescope. For source \(s\) and target \(t\)
```

```lean
Obstructions.ScalarChart.telescope :
∀ {n : ℕ} {V : Type} (P : V → Obstructions.ScalarChart.Iso n) (u v : V) (w : Obstructions.ScalarChart.Col n),
  Obstructions.ScalarChart.transfer P u v (Obstructions.ScalarChart.act (P u).read w) =
    Obstructions.ScalarChart.act (P v).read w
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### chart-execution

A walk starting at a chart reading can execute exactly when every visit passes the guard and the output is the target reading of the same column.

**Assumptions**  Mutually inverse rational matrices, a specified directed walk, and a coordinate guard.

**Prerequisites**  None

**Passage**  [412–422](../paper/tensor-cascade-obstructions.tex#L412-L422) · bytes `[19822,20347)`

```tex
We now fix a finite directed graph and a rational invertible \(n\times n\)
matrix \(P_v\) at each vertex \(v\). In common coordinates \(w\in\Q^n\)
the physical state is \(P_vw\), and traversing \(u\to v\) acts by
\(P_vP_u^{-1}\). Products telescope. For source \(s\) and target \(t\)
define the additive groups
\[
  G_v=\{w:P_vw\in\Z^n\},\qquad E=G_s\cap G_t,\qquad
  L_q=\bigcap_{v\in q}G_v .
\]
Here \(q\) is a path from \(s\) to \(t\), endpoints included. A state
is routable on \(q\) precisely when it belongs to \(L_q\).
```

```lean
Obstructions.ScalarChart.execution_iff :
∀ {n : ℕ} {V : Type} {P : V → Obstructions.ScalarChart.Iso n} {edge : V → V → Prop} {s t : V} {q : List V},
  Obstructions.ScalarWalk.Walk edge s t q →
    ∀ (ok : ℚ → Prop) (w y : Obstructions.ScalarChart.Col n),
      Obstructions.ScalarChart.Execution P edge ok s t q (Obstructions.ScalarChart.act (P s).read w) y ↔
        y = Obstructions.ScalarChart.act (P t).read w ∧
          ∀ v ∈ q, ∀ (i : Fin n), ok (Obstructions.ScalarChart.act (P v).read w i)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### walk-endpoints

The list of visited vertices contains both the source and the target.

**Assumptions**  Any finite directed walk, including a zero-edge walk.

**Prerequisites**  None

**Passage**  [418–422](../paper/tensor-cascade-obstructions.tex#L418-L422) · bytes `[20138,20357)`

```tex
G_v=\{w:P_vw\in\Z^n\},\qquad E=G_s\cap G_t,\qquad
  L_q=\bigcap_{v\in q}G_v .
\]
Here \(q\) is a path from \(s\) to \(t\), endpoints included. A state
is routable on \(q\) precisely when it belongs to \(L_q\). Erasing a
```

```lean
Obstructions.ScalarWalk.endpoints :
∀ {V : Type} {edge : V → V → Prop} {s t : V} {q : List V}, Obstructions.ScalarWalk.Walk edge s t q → s ∈ q ∧ t ∈ q
```

**Axiom dependencies**  propext

### cycle-sublist

Every directed walk contains a repetition-free sublist which is itself a walk with the same endpoints.

**Assumptions**  Arbitrary directed edges and a finite walk, including loops or coincident endpoints.

**Prerequisites**  [walk-endpoints](#walk-endpoints)

**Passage**  [421–426](../paper/tensor-cascade-obstructions.tex#L421-L426) · bytes `[20219,20639)`

```tex
Here \(q\) is a path from \(s\) to \(t\), endpoints included. A state
is routable on \(q\) precisely when it belongs to \(L_q\). Erasing a
cycle only removes tests because the common state is fixed. Between
two occurrences of the same vertex discard the intervening edges and
one copy of the vertex. The next edge, if present, still starts at that
vertex. Iteration terminates and preserves both endpoints. A simple path
```

```lean
Obstructions.ScalarWalk.erase_cycles :
∀ {V : Type} {edge : V → V → Prop} {s t : V} {q : List V},
  Obstructions.ScalarWalk.Walk edge s t q → ∃ r, Obstructions.ScalarWalk.Walk edge s t r ∧ r.Nodup ∧ r.Sublist q
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### cycle-erasure

Existence of a walk passing every visited-vertex test equals existence in the finite simple-path catalogue.

**Assumptions**  An exhaustive finite vertex list, any directed edge relation and a vertex predicate.

**Prerequisites**  [cycle-sublist](#cycle-sublist) · [simple-catalogue](#simple-catalogue)

**Passage**  [422–428](../paper/tensor-cascade-obstructions.tex#L422-L428) · bytes `[20348,20777)`

```tex
Erasing a
cycle only removes tests because the common state is fixed. Between
two occurrences of the same vertex discard the intervening edges and
one copy of the vertex. The next edge, if present, still starts at that
vertex. Iteration terminates and preserves both endpoints. A simple path
has at most as many vertices as the graph, so a finite list suffices for
existence and for sums of domains. Each summand keeps its value.
```

```lean
Obstructions.ScalarWalk.finite_reduction :
∀ {V : Type} (vs : List V),
  (∀ (v : V), v ∈ vs) →
    ∀ (edge : V → V → Prop) (s t : V) (ok : V → Prop),
      (∃ q, Obstructions.ScalarWalk.Walk edge s t q ∧ ∀ v ∈ q, ok v) ↔
        ∃ q ∈ Obstructions.ScalarWalk.simple vs edge s t, ∀ v ∈ q, ok v
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### simple-catalogue

Membership in the finite simple-path catalogue is equivalent to being a directed walk between the specified endpoints with no repeated vertex.

**Assumptions**  An exhaustive finite vertex list, directed edge relation and endpoints.

**Prerequisites**  None

**Passage**  [426–428](../paper/tensor-cascade-obstructions.tex#L426-L428) · bytes `[20567,20777)`

```tex
vertex. Iteration terminates and preserves both endpoints. A simple path
has at most as many vertices as the graph, so a finite list suffices for
existence and for sums of domains. Each summand keeps its value.
```

```lean
Obstructions.ScalarWalk.mem_simple :
∀ {V : Type} {edge : V → V → Prop} {s t : V} {q : List V} (vs : List V),
  (∀ (v : V), v ∈ vs) →
    (q ∈ Obstructions.ScalarWalk.simple vs edge s t ↔ Obstructions.ScalarWalk.Walk edge s t q ∧ q.Nodup)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### domain-sums

The attainable sums of lists of separately routable states are unchanged when every summand is restricted to simple paths.

**Assumptions**  An exhaustive finite vertex list, a test at each vertex and a fixed recombination function on lists.

**Prerequisites**  [cycle-erasure](#cycle-erasure)

**Passage**  [426–428](../paper/tensor-cascade-obstructions.tex#L426-L428) · bytes `[20567,20777)`

```tex
vertex. Iteration terminates and preserves both endpoints. A simple path
has at most as many vertices as the graph, so a finite list suffices for
existence and for sums of domains. Each summand keeps its value.
```

```lean
Obstructions.ScalarWalk.sums_reduction :
∀ {V : Type} (vs : List V),
  (∀ (v : V), v ∈ vs) →
    ∀ {X : Type} (edge : V → V → Prop) (s t : V) (D : V → X → Prop) (sum : List X → X) (x : X),
      (∃ xs, Obstructions.ScalarWalk.Summands D (Obstructions.ScalarWalk.Walk edge s t) xs ∧ sum xs = x) ↔
        ∃ xs,
          Obstructions.ScalarWalk.Summands D (fun x => x ∈ Obstructions.ScalarWalk.simple vs edge s t) xs ∧
            sum xs = x
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### finite-family

Any finite test list generates its own membership predicate for purposes of testing closed conditions.

**Assumptions**  Any finite list of rational common states, including the empty list.

**Prerequisites**  None

**Passage**  [430–432](../paper/tensor-cascade-obstructions.tex#L430-L432) · bytes `[20779,20974)`

```tex
Fix a finite list \(H=(h_1,\ldots,h_m)\) of common states in \(E\).
It can consist of one initial state or generate the entire endpoint
group. To construct such a list, work in source coordinates
```

```lean
Obstructions.ScalarChart.finite_test :
∀ {n : ℕ} (H : List (Obstructions.ScalarChart.Col n)), Obstructions.ScalarChart.Generates (fun x => x ∈ H) H
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### common-denominator

A single positive integer clears all matrix entries and all coordinate readings on integral columns, using the same integer rows.

**Assumptions**  Any finite square rational matrix, including dimension zero.

**Prerequisites**  [matrix-product](#matrix-product)

**Passage**  [432–435](../paper/tensor-cascade-obstructions.tex#L432-L435) · bytes `[20915,21168)`

```tex
group. To construct such a list, work in source coordinates
\(x=P_sw\). Write \(P_tP_s^{-1}=M/D\) with \(M\) integral and \(D>0\)
an integer obtained by clearing all entries with one common denominator.
Compatibility means \(D\mid (Mx)_i\) for each row.
```

```lean
Obstructions.ScalarChart.clear_matrix :
∀ {n : ℕ} (A : Obstructions.ScalarChart.Matrix n),
  ∃ d M,
    0 < d ∧
      (∀ (i j : Fin n), A i j * ↑d = ↑(M i j)) ∧
        ∀ (x : Obstructions.Endpoint.Vec n) (i : Fin n),
          Obstructions.ScalarChart.act A (Obstructions.ScalarChart.cast x) i * ↑d =
            ↑(Obstructions.Endpoint.dot (M i) x)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### matrix-rows

For any two invertible rational charts there is a positive common-denominator integer-row test for every scaled integral source.

**Assumptions**  The source and target matrices come with two-sided inverses. The scalar is any integer.

**Prerequisites**  [common-denominator](#common-denominator)

**Passage**  [432–435](../paper/tensor-cascade-obstructions.tex#L432-L435) · bytes `[20922,21168)`

```tex
To construct such a list, work in source coordinates
\(x=P_sw\). Write \(P_tP_s^{-1}=M/D\) with \(M\) integral and \(D>0\)
an integer obtained by clearing all entries with one common denominator.
Compatibility means \(D\mid (Mx)_i\) for each row.
```

```lean
Obstructions.ScalarChart.normalize :
∀ {n : ℕ} (S T : Obstructions.ScalarChart.Iso n),
  ∃ C,
    ∀ (k : ℤ) (x : Obstructions.Endpoint.Vec n),
      C.passes k x ↔
        ∀ (i : Fin n),
          Obstructions.ScalarChart.Integral
            (Obstructions.ScalarChart.act T.read
              (Obstructions.ScalarChart.scale k
                (Obstructions.ScalarChart.act S.back (Obstructions.ScalarChart.cast x)))
              i)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### scaled-coordinate

When a rational coordinate times a positive denominator equals an integer numerator, a signed multiple is integral exactly when the denominator divides that multiple of the numerator.

**Assumptions**  Any such coordinate, numerator and positive denominator, with arbitrary integer multiplier.

**Prerequisites**  None

**Passage**  [433–435](../paper/tensor-cascade-obstructions.tex#L433-L435) · bytes `[20975,21168)`

```tex
\(x=P_sw\). Write \(P_tP_s^{-1}=M/D\) with \(M\) integral and \(D>0\)
an integer obtained by clearing all entries with one common denominator.
Compatibility means \(D\mid (Mx)_i\) for each row.
```

```lean
Obstructions.ScalarChart.integral_mul_iff :
∀ {x : ℚ} {d : ℕ} {a : ℤ}, 0 < d → x * ↑d = ↑a → ∀ (k : ℤ), Obstructions.ScalarChart.Integral (↑k * x) ↔ ↑d ∣ k * a
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### closed-row-test

The simultaneous row divisibility test at a fixed multiplier is closed under integer linear combinations and contains zero.

**Assumptions**  Any finite integer row system with one positive denominator and a fixed signed multiplier.

**Prerequisites**  None

**Passage**  [435–439](../paper/tensor-cascade-obstructions.tex#L435-L439) · bytes `[21118,21429)`

```tex
Compatibility means \(D\mid (Mx)_i\) for each row.
Take \(D e_i\) for every coordinate and every compatible vector in
\(\{0,\ldots,D-1\}^n\). Indeed, writing \(x=Dz+r\) componentwise
shows that \(x\) is compatible exactly when \(r\) is. Thus these
vectors generate the entire source subgroup. Apply \(P_s^{-1}\)
```

```lean
Obstructions.Endpoint.Chart.closed :
∀ {n : ℕ} (M : Obstructions.Endpoint.Chart n) (k : ℤ), Obstructions.Endpoint.Closed (M.passes k)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### generators

Every pair of invertible rational charts has a finite list of compatible generators for all compatible common states.

**Assumptions**  Integer linear combinations in a finite rational dimension, including dimension zero.

**Prerequisites**  [matrix-rows](#matrix-rows) · [residue-generators](#residue-generators)

**Passage**  [436–440](../paper/tensor-cascade-obstructions.tex#L436-L440) · bytes `[21169,21462)`

```tex
Take \(D e_i\) for every coordinate and every compatible vector in
\(\{0,\ldots,D-1\}^n\). Indeed, writing \(x=Dz+r\) componentwise
shows that \(x\) is compatible exactly when \(r\) is. Thus these
vectors generate the entire source subgroup. Apply \(P_s^{-1}\)
to return to common coordinates.
```

```lean
Obstructions.ScalarChart.finite_generators :
∀ {n : ℕ} (S T : Obstructions.ScalarChart.Iso n),
  ∃ G, Obstructions.ScalarChart.Generates (Obstructions.ScalarChart.Compatible S T) G
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### residue-generators

A test closed under integer linear combinations holds on all compatible integral sources exactly when it holds on the scaled axes and compatible residue representatives.

**Assumptions**  An integer-row target chart with positive denominator and a test containing zero and closed under adding integral multiples.

**Prerequisites**  [closed-row-test](#closed-row-test)

**Passage**  [436–440](../paper/tensor-cascade-obstructions.tex#L436-L440) · bytes `[21169,21462)`

```tex
Take \(D e_i\) for every coordinate and every compatible vector in
\(\{0,\ldots,D-1\}^n\). Indeed, writing \(x=Dz+r\) componentwise
shows that \(x\) is compatible exactly when \(r\) is. Thus these
vectors generate the entire source subgroup. Apply \(P_s^{-1}\)
to return to common coordinates.
```

```lean
Obstructions.Endpoint.finite_test :
∀ {n : ℕ} (T : Obstructions.Endpoint.Chart n) (P : Obstructions.Endpoint.Vec n → Prop),
  Obstructions.Endpoint.Closed P →
    ((∀ x ∈ Obstructions.Endpoint.generators T, P x) ↔ ∀ (x : Obstructions.Endpoint.Vec n), T.passes 1 x → P x)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### reduced-coordinate

Converting a rational coordinate to a fraction entry and reducing its denominator returns the canonical positive denominator.

**Assumptions**  An arbitrary rational coordinate.

**Prerequisites**  None

**Passage**  [442–444](../paper/tensor-cascade-obstructions.tex#L442-L444) · bytes `[21464,21683)`

```tex
For every route \(q\), let \(d_q\) be the least common multiple of the
reduced positive denominators of every coordinate of \(P_vh_j\), for all
\(v\in q\) and all \(j\). Set the empty lcm to one. For each integer \(a\),
```

```lean
Obstructions.ScalarChart.reduced :
∀ (x : ℚ), (Obstructions.ScalarChart.entry x).reducedDen = x.den
```

**Axiom dependencies**  propext, Quot.sound

### route-weight

A coefficient works on every tested state along a route exactly when it is divisible by the lcm of reduced coordinate denominators on the generators.

**Assumptions**  The list generates the tested family in the sense of integer closure. A finite test list generates itself.

**Prerequisites**  [generators](#generators)

**Passage**  [442–448](../paper/tensor-cascade-obstructions.tex#L442-L448) · bytes `[21464,21808)`

```tex
For every route \(q\), let \(d_q\) be the least common multiple of the
reduced positive denominators of every coordinate of \(P_vh_j\), for all
\(v\in q\) and all \(j\). Set the empty lcm to one. For each integer \(a\),
\begin{equation}\label{eq:weight}
 a h_j\in L_q\text{ for every }j
 \quad\Longleftrightarrow\quad d_q\mid a .
\end{equation}
```

```lean
Obstructions.ScalarChart.uniform_weight :
∀ {V : Type} {n : ℕ} {S : Obstructions.ScalarChart.Col n → Prop} {H : List (Obstructions.ScalarChart.Col n)}
  (P : V → Obstructions.ScalarChart.Iso n),
  Obstructions.ScalarChart.Generates S H →
    ∀ (q : List V) (k : ℤ), Obstructions.ScalarChart.Accepts P S q k ↔ ↑(Obstructions.ScalarChart.weight P H q) ∣ k
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### finite-route-weight

For every integer multiplier all coordinates on the listed route and finite test list are integral after scaling exactly when the route weight divides the multiplier.

**Assumptions**  Rational matrix charts and any finite list of common states and vertex visits.

**Prerequisites**  [raw-coordinate](#raw-coordinate) · [reduced-coordinate](#reduced-coordinate)

**Passage**  [442–448](../paper/tensor-cascade-obstructions.tex#L442-L448) · bytes `[21464,21808)`

```tex
For every route \(q\), let \(d_q\) be the least common multiple of the
reduced positive denominators of every coordinate of \(P_vh_j\), for all
\(v\in q\) and all \(j\). Set the empty lcm to one. For each integer \(a\),
\begin{equation}\label{eq:weight}
 a h_j\in L_q\text{ for every }j
 \quad\Longleftrightarrow\quad d_q\mid a .
\end{equation}
```

```lean
Obstructions.ScalarChart.route_weight :
∀ {n : ℕ} {V : Type} (P : V → Obstructions.ScalarChart.Iso n) (H : List (Obstructions.ScalarChart.Col n))
  (q : List V) (k : ℤ),
  Obstructions.ScalarChart.Accepts P (fun x => x ∈ H) q k ↔ ↑(Obstructions.ScalarChart.weight P H q) ∣ k
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### raw-coordinate

A signed multiplier clears an integer fraction exactly when it is divisible by the denominator divided by its gcd with the absolute numerator.

**Assumptions**  An integer numerator and positive natural denominator, with no reduction assumed.

**Prerequisites**  [scaled-coordinate](#scaled-coordinate)

**Passage**  [449–450](../paper/tensor-cascade-obstructions.tex#L449-L450) · bytes `[21809,21925)`

```tex
Indeed a coordinate \(u/v\), with \(v>0\), imposes
\(v/\gcd(v,|u|)\mid a\). If \(H\) generates \(E\), \(d_q\) is the
```

```lean
Obstructions.Weights.Entry.cleared_iff :
∀ (e : Obstructions.Weights.Entry) (t : ℤ), e.Cleared t ↔ ↑e.reducedDen ∣ t
```

**Axiom dependencies**  propext, Quot.sound

### least-weight

The route weight is the least positive integer taking every tested state into the route domain.

**Assumptions**  A finite generating list and a fixed route.

**Prerequisites**  [route-weight](#route-weight)

**Passage**  [449–452](../paper/tensor-cascade-obstructions.tex#L449-L452) · bytes `[21809,22054)`

```tex
Indeed a coordinate \(u/v\), with \(v>0\), imposes
\(v/\gcd(v,|u|)\mid a\). If \(H\) generates \(E\), \(d_q\) is the
least positive integer annihilating the quotient \(E/L_q\). This
description also shows independence from the chosen generators.
```

```lean
Obstructions.ScalarChart.least_annihilator :
∀ {V : Type} {n : ℕ} {S : Obstructions.ScalarChart.Col n → Prop} {H : List (Obstructions.ScalarChart.Col n)}
  (P : V → Obstructions.ScalarChart.Iso n),
  Obstructions.ScalarChart.Generates S H →
    ∀ (q : List V),
      0 < Obstructions.ScalarChart.weight P H q ∧
        Obstructions.ScalarChart.Accepts P S q ↑(Obstructions.ScalarChart.weight P H q) ∧
          ∀ (k : ℕ), 0 < k → Obstructions.ScalarChart.Accepts P S q ↑k → Obstructions.ScalarChart.weight P H q ≤ k
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### generator-choice

Two generating lists for the same family give the same route weight.

**Assumptions**  Both lists meet the generation condition for that family.

**Prerequisites**  [least-weight](#least-weight)

**Passage**  [450–455](../paper/tensor-cascade-obstructions.tex#L450-L455) · bytes `[21885,22226)`

```tex
If \(H\) generates \(E\), \(d_q\) is the
least positive integer annihilating the quotient \(E/L_q\). This
description also shows independence from the chosen generators.
Indeed the test that \(a w\) belongs to \(L_q\) is closed under addition
and integer multiples, so checking the generators is equivalent to
checking every member of \(E\).
```

```lean
Obstructions.ScalarChart.generator_independent :
∀ {V : Type} {n : ℕ} {S : Obstructions.ScalarChart.Col n → Prop} {H : List (Obstructions.ScalarChart.Col n)}
  (P : V → Obstructions.ScalarChart.Iso n),
  Obstructions.ScalarChart.Generates S H →
    ∀ {G : List (Obstructions.ScalarChart.Col n)},
      Obstructions.ScalarChart.Generates S G →
        ∀ (q : List V), Obstructions.ScalarChart.weight P H q = Obstructions.ScalarChart.weight P G q
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### physical-plan

An attainable total is equivalent to one list of signed coefficients summing to that total with integral executions on every tested input.

**Assumptions**  All listed routes are walks between the same endpoints. Zero and negative coefficients are allowed.

**Prerequisites**  [chart-execution](#chart-execution)

**Passage**  [457–462](../paper/tensor-cascade-obstructions.tex#L457-L462) · bytes `[22228,22618)`

```tex
A \emph{scalar split} on a nonempty finite list of routes \(Q\) chooses
one integer \(a_q\) per route. On input \(w\) the branch on \(q\) carries
\(a_qw\). At the target we add the branches, obtaining
\((\sum_q a_q)P_tw\). We require each coefficient to work on all of \(H\).
Negative coefficients and zero coefficients are allowed. No clock ticks
occur between splitting and recombination.
```

```lean
Obstructions.ScalarChart.physical_plan :
∀ {V : Type} {n : ℕ} {S : Obstructions.ScalarChart.Col n → Prop} (P : V → Obstructions.ScalarChart.Iso n)
  {qs : List (List V)} {edge : V → V → Prop} {s t : V} {b : ℤ},
  (∀ q ∈ qs, Obstructions.ScalarWalk.Walk edge s t q) →
    (Obstructions.ScalarChart.Attainable P S qs b ↔
      ∃ ks,
        ks.sum = b ∧
          Obstructions.ScalarChart.Paired
            (fun q k =>
              ∀ (w : Obstructions.ScalarChart.Col n),
                S w →
                  Obstructions.ScalarChart.Execution P edge Obstructions.ScalarChart.Integral s t q
                    (Obstructions.ScalarChart.act (P s).read (Obstructions.ScalarChart.scale k w))
                    (Obstructions.ScalarChart.act (P t).read (Obstructions.ScalarChart.scale k w)))
            qs ks)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### target-sum

For every coordinate, the sum of the target readings of signed multiples equals the target reading scaled by the sum of the multipliers.

**Assumptions**  Any rational column, target chart and finite list of signed integer coefficients.

**Prerequisites**  None

**Passage**  [457–462](../paper/tensor-cascade-obstructions.tex#L457-L462) · bytes `[22228,22618)`

```tex
A \emph{scalar split} on a nonempty finite list of routes \(Q\) chooses
one integer \(a_q\) per route. On input \(w\) the branch on \(q\) carries
\(a_qw\). At the target we add the branches, obtaining
\((\sum_q a_q)P_tw\). We require each coefficient to work on all of \(H\).
Negative coefficients and zero coefficients are allowed. No clock ticks
occur between splitting and recombination.
```

```lean
Obstructions.ScalarChart.recombine :
∀ {V : Type} {n : ℕ} (P : V → Obstructions.ScalarChart.Iso n) (t : V) (ks : List ℤ)
  (w : Obstructions.ScalarChart.Col n) (i : Fin n),
  (List.map (fun k => Obstructions.ScalarChart.act (P t).read (Obstructions.ScalarChart.scale k w) i) ks).sum =
    Obstructions.ScalarChart.act (P t).read (Obstructions.ScalarChart.scale ks.sum w) i
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### scalar-totals

For every integer b the attainable totals are exactly the multiples of the gcd of the listed weights.

**Assumptions**  Fixed finite route catalogue and a generating list for the tested family.

**Prerequisites**  [physical-plan](#physical-plan) · [route-weight](#route-weight) · [weight-plan](#weight-plan) · [bezout](#bezout)

**Passage**  [465–466](../paper/tensor-cascade-obstructions.tex#L465-L466) · bytes `[22678,22761)`

```tex
The attainable total multipliers are exactly \(g\Z\), where
\(g=\gcd_{q\in Q}d_q\).
```

```lean
Obstructions.ScalarChart.totals :
∀ {V : Type} {n : ℕ} {S : Obstructions.ScalarChart.Col n → Prop} {H : List (Obstructions.ScalarChart.Col n)}
  (P : V → Obstructions.ScalarChart.Iso n),
  Obstructions.ScalarChart.Generates S H →
    ∀ (qs : List (List V)) (b : ℤ),
      Obstructions.ScalarChart.Attainable P S qs b ↔
        ↑(Obstructions.Scalar.obstruction (List.map (Obstructions.ScalarChart.weight P H) qs)) ∣ b
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### scalar-local

Total one is attainable exactly when the weights have gcd one, equivalently when each prime has one route serving all tested states.

**Assumptions**  A fixed finite catalogue and a finite generating list. The chosen route may depend on the prime.

**Prerequisites**  [scalar-totals](#scalar-totals) · [common-primes](#common-primes) · [route-prime](#route-prime)

**Passage**  [465–472](../paper/tensor-cascade-obstructions.tex#L465-L472) · bytes `[22678,23086)`

```tex
The attainable total multipliers are exactly \(g\Z\), where
\(g=\gcd_{q\in Q}d_q\). In particular the following are equivalent.
\begin{enumerate}
\item A scalar split of total one works uniformly on \(H\).
\item For every prime \(p\), one route in \(Q\) is \(p\)-integral on every
      member of \(H\). The route may depend on \(p\).
\item The route weights have greatest common divisor one.
\end{enumerate}
```

```lean
Obstructions.ScalarChart.scalar_criterion :
∀ {V : Type} {n : ℕ} {S : Obstructions.ScalarChart.Col n → Prop} {H : List (Obstructions.ScalarChart.Col n)}
  (P : V → Obstructions.ScalarChart.Iso n),
  Obstructions.ScalarChart.Generates S H →
    ∀ (qs : List (List V)),
      (Obstructions.ScalarChart.Attainable P S qs 1 ↔
          Obstructions.Scalar.obstruction (List.map (Obstructions.ScalarChart.weight P H) qs) = 1) ∧
        (Obstructions.ScalarChart.Attainable P S qs 1 ↔
          ∀ (p : ℕ), Obstructions.Scalar.Prime p → ∃ q ∈ qs, Obstructions.ScalarChart.AtPrime P S q p)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### weight-plan

A total is attainable on the given route catalogue exactly when it has a decomposition into multiples of the corresponding route weights.

**Assumptions**  Any integer total, finite catalogue and generating list for the tested family.

**Prerequisites**  [route-weight](#route-weight)

**Passage**  [475–479](../paper/tensor-cascade-obstructions.tex#L475-L479) · bytes `[23115,23437)`

```tex
By~\eqref{eq:weight} the attainable totals form
\(\sum_q d_q\Z\). Each is divisible by \(g\). Euclidean division,
followed by back substitution, expresses the gcd of two numbers as
their integer linear combination. Iterating gives \(g\) itself and hence
every multiple. A prime fails the second condition precisely when it
```

```lean
Obstructions.ScalarChart.plan_iff :
∀ {V : Type} {n : ℕ} {S : Obstructions.ScalarChart.Col n → Prop} {H : List (Obstructions.ScalarChart.Col n)}
  (P : V → Obstructions.ScalarChart.Iso n),
  Obstructions.ScalarChart.Generates S H →
    ∀ (qs : List (List V)) (b : ℤ),
      Obstructions.ScalarChart.Attainable P S qs b ↔
        Obstructions.Scalar.Plan (List.map (Obstructions.ScalarChart.weight P H) qs) b
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### bezout

The gcd of two natural numbers is an integer linear combination of them.

**Assumptions**  Any two natural numbers, including zero.

**Prerequisites**  None

**Passage**  [476–479](../paper/tensor-cascade-obstructions.tex#L476-L479) · bytes `[23163,23437)`

```tex
\(\sum_q d_q\Z\). Each is divisible by \(g\). Euclidean division,
followed by back substitution, expresses the gcd of two numbers as
their integer linear combination. Iterating gives \(g\) itself and hence
every multiple. A prime fails the second condition precisely when it
```

```lean
Obstructions.Scalar.bezout :
∀ (m n : ℕ), ∃ a b, ↑(m.gcd n) = ↑m * a + ↑n * b
```

**Axiom dependencies**  propext, Quot.sound

### common-primes

A natural number divides the gcd of the listed weights exactly when it divides every listed weight.

**Assumptions**  Any finite list of natural weights, using zero as the empty gcd.

**Prerequisites**  None

**Passage**  [479–481](../paper/tensor-cascade-obstructions.tex#L479-L481) · bytes `[23369,23581)`

```tex
every multiple. A prime fails the second condition precisely when it
divides every \(d_q\), equivalently when it divides \(g\). Every integer
greater than one has a prime divisor. The local test also extends from
```

```lean
Obstructions.Scalar.common_divisor :
∀ (ds : List ℕ) (p : ℕ), p ∣ Obstructions.Scalar.obstruction ds ↔ ∀ d ∈ ds, p ∣ d
```

**Axiom dependencies**  propext, Quot.sound

### route-prime

A route passes a prime on an entire tested family exactly when the prime does not divide its weight on a generating list.

**Assumptions**  A prime, rational matrix charts, one route and a finite generating list for the tested family.

**Prerequisites**  [route-weight](#route-weight)

**Passage**  [479–483](../paper/tensor-cascade-obstructions.tex#L479-L483) · bytes `[23369,23673)`

```tex
every multiple. A prime fails the second condition precisely when it
divides every \(d_q\), equivalently when it divides \(g\). Every integer
greater than one has a prime divisor. The local test also extends from
generators to all of \(E\), since \(\Z_{(p)}\) is closed under integer
linear combinations.
```

```lean
Obstructions.ScalarChart.uniform_prime :
∀ {V : Type} {n : ℕ} {S : Obstructions.ScalarChart.Col n → Prop} {H : List (Obstructions.ScalarChart.Col n)}
  (P : V → Obstructions.ScalarChart.Iso n),
  Obstructions.ScalarChart.Generates S H →
    ∀ (q : List V) {p : ℕ},
      Obstructions.Scalar.Prime p →
        (Obstructions.ScalarChart.AtPrime P S q p ↔ ¬p ∣ Obstructions.ScalarChart.weight P H q)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### active-budget

At every budget m a unit plan with at most m active terms exists exactly when a nonempty sublist of size at most m has gcd one.

**Assumptions**  Fixed finite catalogue, finite generators, and nonzero coefficients counted by position.

**Prerequisites**  [route-weight](#route-weight) · [scalar-totals](#scalar-totals)

**Passage**  [493–496](../paper/tensor-cascade-obstructions.tex#L493-L496) · bytes `[24025,24308)`

```tex
For each budget \(m\), total one is possible with at most \(m\) nonzero
coefficients exactly when some nonempty sublist of at most \(m\) route
weights has gcd one. Delete zero terms in one direction. In the other,
apply the theorem to the sublist and put zero on every omitted route.
```

```lean
Obstructions.ScalarSupport.matrix_budget :
∀ {V : Type} {n : ℕ} {S : Obstructions.ScalarChart.Col n → Prop} {H : List (Obstructions.ScalarChart.Col n)}
  (P : V → Obstructions.ScalarChart.Iso n),
  Obstructions.ScalarChart.Generates S H →
    ∀ (qs : List (List V)) (m : ℕ),
      Obstructions.ScalarSupport.Within (Obstructions.ScalarChart.Accepts P S) qs m ↔
        Obstructions.ScalarSupport.GcdBudget P H qs m
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### active-minimum

If a unit plan exists, the minimum active count and minimum gcd-one sublist length agree and both have optimizers.

**Assumptions**  A finite route catalogue with an attainable unit total.

**Prerequisites**  [active-budget](#active-budget)

**Passage**  [497–498](../paper/tensor-cascade-obstructions.tex#L497-L498) · bytes `[24309,24439)`

```tex
Whenever a plan exists, the least feasible budget is attained on both
sides. This works even for a catalogue with repeated routes.
```

```lean
Obstructions.ScalarSupport.matrix_minimum :
∀ {V : Type} {n : ℕ} {S : Obstructions.ScalarChart.Col n → Prop} {H : List (Obstructions.ScalarChart.Col n)}
  (P : V → Obstructions.ScalarChart.Iso n),
  Obstructions.ScalarChart.Generates S H →
    ∀ (qs : List (List V)),
      Obstructions.ScalarChart.Attainable P S qs 1 →
        ∃ m,
          Obstructions.ScalarSupport.Minimum
              (Obstructions.ScalarSupport.Within (Obstructions.ScalarChart.Accepts P S) qs) m ∧
            Obstructions.ScalarSupport.Minimum (Obstructions.ScalarSupport.GcdBudget P H qs) m ∧
              (∃ ks,
                  Obstructions.ScalarChart.Paired (Obstructions.ScalarChart.Accepts P S) qs ks ∧
                    ks.sum = 1 ∧ Obstructions.ScalarSupport.active ks = m) ∧
                ∃ rs,
                  rs.Sublist qs ∧
                    rs ≠ [] ∧
                      rs.length = m ∧
                        Obstructions.Scalar.obstruction (List.map (Obstructions.ScalarChart.weight P H) rs) = 1
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### walk-totals

A signed total over any finite choice of walks is attainable exactly when it is divisible by the gcd over the catalogue of simple paths.

**Assumptions**  A finite directed graph, invertible rational charts, specified endpoints and a generating list for the tested states.

**Prerequisites**  [cycle-sublist](#cycle-sublist) · [simple-catalogue](#simple-catalogue) · [scalar-totals](#scalar-totals)

**Passage**  [498–501](../paper/tensor-cascade-obstructions.tex#L498-L501) · bytes `[24379,24634)`

```tex
sides. This works even for a catalogue with repeated routes. Taking the
catalogue of simple paths gives the all-walk test by cycle erasure.
For a disconnected graph the empty plan attains just zero, agreeing
with the convention that the empty gcd is zero.
```

```lean
Obstructions.ScalarChart.walk_totals :
∀ {V : Type} {n : ℕ} {S : Obstructions.ScalarChart.Col n → Prop} {H : List (Obstructions.ScalarChart.Col n)}
  (P : V → Obstructions.ScalarChart.Iso n),
  Obstructions.ScalarChart.Generates S H →
    ∀ (vs : List V),
      (∀ (v : V), v ∈ vs) →
        ∀ (edge : V → V → Prop) (s t : V) (b : ℤ),
          Obstructions.ScalarChart.AnyTotal P S edge s t b ↔
            ↑(Obstructions.Scalar.obstruction
                  (List.map (Obstructions.ScalarChart.weight P H) (Obstructions.ScalarWalk.simple vs edge s t))) ∣
              b
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### walk-local

A unit total using a finite list of walks is attainable exactly when each prime admits a walk working simultaneously on the tested family.

**Assumptions**  Finite directed graph, rational matrix charts and a generating list for the family. Each prime may use a different walk.

**Prerequisites**  [walk-totals](#walk-totals) · [route-prime](#route-prime)

**Passage**  [498–501](../paper/tensor-cascade-obstructions.tex#L498-L501) · bytes `[24379,24634)`

```tex
sides. This works even for a catalogue with repeated routes. Taking the
catalogue of simple paths gives the all-walk test by cycle erasure.
For a disconnected graph the empty plan attains just zero, agreeing
with the convention that the empty gcd is zero.
```

```lean
Obstructions.ScalarChart.walk_local :
∀ {V : Type} {n : ℕ} {S : Obstructions.ScalarChart.Col n → Prop} {H : List (Obstructions.ScalarChart.Col n)}
  (P : V → Obstructions.ScalarChart.Iso n),
  Obstructions.ScalarChart.Generates S H →
    ∀ (vs : List V),
      (∀ (v : V), v ∈ vs) →
        ∀ (edge : V → V → Prop) (s t : V),
          Obstructions.ScalarChart.AnyTotal P S edge s t 1 ↔
            ∀ (p : ℕ),
              Obstructions.Scalar.Prime p →
                ∃ q, Obstructions.ScalarWalk.Walk edge s t q ∧ Obstructions.ScalarChart.AtPrime P S q p
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### endpoint-local

For the entire compatible endpoint group a finite signed plan of total one exists exactly when every prime has a walk working on the whole group.

**Assumptions**  Finite directed graph and mutually inverse rational chart matrices.

**Prerequisites**  [generators](#generators) · [scalar-local](#scalar-local) · [cycle-erasure](#cycle-erasure) · [walk-local](#walk-local)

**Passage**  [498–501](../paper/tensor-cascade-obstructions.tex#L498-L501) · bytes `[24440,24634)`

```tex
Taking the
catalogue of simple paths gives the all-walk test by cycle erasure.
For a disconnected graph the empty plan attains just zero, agreeing
with the convention that the empty gcd is zero.
```

```lean
Obstructions.ScalarChart.endpoint_split :
∀ {V : Type} {n : ℕ} (P : V → Obstructions.ScalarChart.Iso n) (vs : List V),
  (∀ (v : V), v ∈ vs) →
    ∀ (edge : V → V → Prop) (s t : V),
      Obstructions.ScalarChart.AnyTotal P (Obstructions.ScalarChart.Compatible (P s) (P t)) edge s t 1 ↔
        ∀ (p : ℕ),
          Obstructions.Scalar.Prime p →
            ∃ q,
              Obstructions.ScalarWalk.Walk edge s t q ∧
                Obstructions.ScalarChart.AtPrime P (Obstructions.ScalarChart.Compatible (P s) (P t)) q p
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### facet-cover

A nonempty selection of facet routes admits total one precisely when it covers all labels.

**Assumptions**  Injective prime assignment on a finite label set. Selected facets may repeat.

**Prerequisites**  [restriction-supports](#restriction-supports) · [scalar-local](#scalar-local)

**Passage**  [504–506](../paper/tensor-cascade-obstructions.tex#L504-L506) · bytes `[24699,24872)`

```tex
For the graph of Theorem~\ref{thm:transfer}, a nonempty selection of
routes admits a scalar split of total one on \(\Z\) if and only if the
corresponding facets cover \(U\).
```

```lean
Obstructions.ScalarSupport.selection :
∀ {α : Type} (labels : List α) (p : α → ℕ),
  (∀ (i : α), i ∈ labels) →
    (∀ (i : α), Obstructions.Scalar.Prime (p i)) →
      (∀ (i j : α), p i = p j → i = j) →
        ∀ {F : (α → Prop) → Prop} (bs : List (Obstructions.ScalarSupport.Faces F)),
          bs ≠ [] →
            (Obstructions.Scalar.Plan (List.map (Obstructions.ScalarSupport.faceDen labels p F) bs) 1 ↔
              Obstructions.ScalarSupport.Covers bs)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### facet-minimum

Whenever a nonempty cover exists its minimum size equals the minimum active count for actual scalar branch plans.

**Assumptions**  The fixed catalogue of facet branches admits a nonempty cover, including when there are no labels.

**Prerequisites**  [facet-cover](#facet-cover) · [facet-budget](#facet-budget)

**Passage**  [504–508](../paper/tensor-cascade-obstructions.tex#L504-L508) · bytes `[24699,24991)`

```tex
For the graph of Theorem~\ref{thm:transfer}, a nonempty selection of
routes admits a scalar split of total one on \(\Z\) if and only if the
corresponding facets cover \(U\). Thus the minimum number of active
branches equals the minimum size of a nonempty facet cover, whenever a
cover exists.
```

```lean
Obstructions.ScalarSupport.minimum_active :
∀ {α : Type} (labels : List α) (p : α → ℕ),
  (∀ (i : α), i ∈ labels) →
    ∀ (pr : ∀ (i : α), Obstructions.Scalar.Prime (p i)),
      (∀ (i j : α), p i = p j → i = j) →
        ∀ {F : (α → Prop) → Prop} (bs : List (Obstructions.ScalarSupport.Faces F)),
          (∃ m, Obstructions.ScalarSupport.CoverBudget bs m) →
            ∃ m,
              Obstructions.ScalarSupport.Minimum
                  (Obstructions.ScalarSupport.Budget (Obstructions.ScalarSupport.faceDen labels p F) ⋯ bs) m ∧
                Obstructions.ScalarSupport.Minimum (Obstructions.ScalarSupport.CoverBudget bs) m
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### facet-budget

For every budget, a unit plan within the active branch limit exists exactly when a nonempty sublist of facets within that limit covers the labels.

**Assumptions**  A finite list of selected facets and an exhaustive label list with distinct assigned primes.

**Prerequisites**  [branch-multiple](#branch-multiple) · [facet-cover](#facet-cover)

**Passage**  [504–508](../paper/tensor-cascade-obstructions.tex#L504-L508) · bytes `[24699,24991)`

```tex
For the graph of Theorem~\ref{thm:transfer}, a nonempty selection of
routes admits a scalar split of total one on \(\Z\) if and only if the
corresponding facets cover \(U\). Thus the minimum number of active
branches equals the minimum size of a nonempty facet cover, whenever a
cover exists.
```

```lean
Obstructions.ScalarSupport.active_iff_cover :
∀ {α : Type} (labels : List α) (p : α → ℕ),
  (∀ (i : α), i ∈ labels) →
    ∀ (pr : ∀ (i : α), Obstructions.Scalar.Prime (p i)),
      (∀ (i j : α), p i = p j → i = j) →
        ∀ {F : (α → Prop) → Prop} (bs : List (Obstructions.ScalarSupport.Faces F)) (m : ℕ),
          Obstructions.ScalarSupport.Budget (Obstructions.ScalarSupport.faceDen labels p F) ⋯ bs m ↔
            Obstructions.ScalarSupport.CoverBudget bs m
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### branch-multiple

A scalar branch carries a signed coefficient on all integral inputs precisely when its positive chart weight divides that coefficient.

**Assumptions**  One branch of the two-edge construction and any integer coefficient.

**Prerequisites**  [scalar-division](#scalar-division) · [scalar-identity](#scalar-identity)

**Passage**  [511–513](../paper/tensor-cascade-obstructions.tex#L511-L513) · bytes `[25022,25225)`

```tex
Use \(H=(1)\). A designated prime divides all selected weights exactly
when its label is omitted from the union. Other primes divide none.
Apply Theorem~\ref{thm:scalar} and remove any zero coefficients.
```

```lean
Obstructions.ScalarSupport.branch_coefficient :
∀ {β : Type} (d : β → ℕ) (hd : ∀ (b : β), 0 < d b) (b : β) (k : ℤ),
  Obstructions.ScalarChart.Accepts (Obstructions.ScalarSupport.charts d hd) Obstructions.ScalarSupport.integers
      (Obstructions.ScalarSupport.branch b) k ↔
    ↑(d b) ∣ k
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### two-distinct

For two distinct prime-weight branches the exact minimum active count for total one is two.

**Assumptions**  Two different labels with distinct assigned prime weights and the two corresponding routes.

**Prerequisites**  [branch-multiple](#branch-multiple)

**Passage**  [516–517](../paper/tensor-cascade-obstructions.tex#L516-L517) · bytes `[25239,25377)`

```tex
For the eight routes above, every pair of distinct facets covers \(U\).
A single route never does. The routes with weights \(3\) and \(2\)
```

```lean
Obstructions.ScalarSupport.distinct_pair :
∀ {α : Type} (p : α → ℕ) (pr : ∀ (i : α), Obstructions.Scalar.Prime (p i)),
  (∀ (i j : α), p i = p j → i = j) →
    ∀ (i j : α), i ≠ j → Obstructions.ScalarSupport.Minimum (Obstructions.ScalarSupport.Budget p ⋯ [i, j]) 2
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### three-minus-two

The respective coefficients three and minus two work on the two indicated branches and sum to one.

**Assumptions**  The chosen scalar branches have weights three and two in that order.

**Prerequisites**  [branch-multiple](#branch-multiple)

**Passage**  [517–519](../paper/tensor-cascade-obstructions.tex#L517-L519) · bytes `[25311,25511)`

```tex
A single route never does. The routes with weights \(3\) and \(2\)
already give the split \(3-2=1\). This recovers the unit state in the
chart graph. It gives no factor lengths for the original table.
```

```lean
Obstructions.ScalarSupport.three_minus_two :
∀ {β : Type} (d : β → ℕ) (hd : ∀ (b : β), 0 < d b) (i j : β),
  d i = 3 →
    d j = 2 →
      Obstructions.ScalarChart.Paired
          (Obstructions.ScalarChart.Accepts (Obstructions.ScalarSupport.charts d hd)
            Obstructions.ScalarSupport.integers)
          [Obstructions.ScalarSupport.branch i, Obstructions.ScalarSupport.branch j] [3, -2] ∧
        [3, -2].sum = 1
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### unbounded-branches

Each positive m occurs as the exact minimum active count on a scalar graph with all m singleton facets.

**Assumptions**  A positive number of labels and the family generated by its singletons.

**Prerequisites**  [facet-minimum](#facet-minimum) · [prime-labels](#prime-labels)

**Passage**  [520–522](../paper/tensor-cascade-obstructions.tex#L520-L522) · bytes `[25512,25679)`

```tex
The gap can be arbitrarily large in general chart graphs. If \(U\) has
\(m\ge2\) elements and the facets are its \(m\) singletons, every route
is required for a split.
```

```lean
Obstructions.ScalarSupport.arbitrary_minimum :
∀ (m : ℕ),
  0 < m →
    ∃ r,
      ∃ (hr : ∀ (i : Fin m), Obstructions.Scalar.Prime (r i)),
        ∃ bs,
          (∀ (i j : Fin m), r i = r j → i = j) ∧
            bs.Nodup ∧
              (∀ (b : Obstructions.ScalarSupport.Faces (Obstructions.ScalarSupport.singles m)), b ∈ bs) ∧
                bs.length = m ∧
                  Obstructions.ScalarSupport.Minimum
                    (Obstructions.ScalarSupport.Budget
                      (Obstructions.ScalarSupport.faceDen (List.finRange m) r
                        (Obstructions.ScalarSupport.singles m))
                      ⋯ bs)
                    m
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### singleton-facets

A nonempty catalogue of distinct singleton facets covering the labels requires every listed branch to be active in a unit plan, and such a plan exists.

**Assumptions**  An exhaustive finite label list with an injective prime assignment and a repetition-free covering list of singleton facets.

**Prerequisites**  [facet-budget](#facet-budget)

**Passage**  [520–522](../paper/tensor-cascade-obstructions.tex#L520-L522) · bytes `[25512,25679)`

```tex
The gap can be arbitrarily large in general chart graphs. If \(U\) has
\(m\ge2\) elements and the facets are its \(m\) singletons, every route
is required for a split.
```

```lean
Obstructions.ScalarSupport.singleton_minimum :
∀ {α : Type} (labels : List α) (p : α → ℕ),
  (∀ (i : α), i ∈ labels) →
    ∀ (pr : ∀ (i : α), Obstructions.Scalar.Prime (p i)),
      (∀ (i j : α), p i = p j → i = j) →
        ∀ {F : (α → Prop) → Prop} (bs : List (Obstructions.ScalarSupport.Faces F)),
          bs ≠ [] →
            bs.Nodup →
              Obstructions.ScalarSupport.Covers bs →
                (∀ b ∈ bs, ∃ i, ∀ (j : α), ↑b j ↔ i = j) →
                  Obstructions.ScalarSupport.Minimum
                    (Obstructions.ScalarSupport.Budget (Obstructions.ScalarSupport.faceDen labels p F) ⋯ bs)
                    bs.length
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### pole-odds

The odds are positive and dividing them by one plus the odds recovers the pole.

**Assumptions**  A rational pole strictly between zero and one.

**Prerequisites**  None

**Passage**  [528–529](../paper/tensor-cascade-obstructions.tex#L528-L529) · bytes `[25812,25958)`

```tex
A first-order section with rational pole \(\alpha\in(0,1)\) has positive
odds \(a=\alpha/(1-\alpha)\). Its register stores its most recent output.
```

```lean
Obstructions.Filter.pole_odds :
∀ (α : ℚ),
  0 < α →
    α < 1 →
      have a := α / (1 - α);
      0 < a ∧ a / (1 + a) = α
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### forced-exchange

The only rational state map intertwining both ticks and preserving the pair output for all inputs is the stated exchange.

**Assumptions**  The two odds are positive. No linearity assumption on the map.

**Prerequisites**  None

**Passage**  [540–547](../paper/tensor-cascade-obstructions.tex#L540-L547) · bytes `[26322,26662)`

```tex
A proposed state change \(f\) must intertwine \(F_{ab}\) and \(F_{ba}\)
for all initial states and all inputs and preserve the reported output.

\begin{lemma}[Forced exchange]\label{lem:swap}
The unique such function on rational states is
\begin{equation}\label{eq:swap}
             M_{ab}(u,v)=\bigl(v+(a/b)(u-v),\,v\bigr).
\end{equation}
```

```lean
Obstructions.Cascade.commutes_iff :
∀ {a b : ℚ},
  1 + a ≠ 0 →
    1 + b ≠ 0 →
      b ≠ 0 → ∀ (f : ℚ × ℚ → ℚ × ℚ), Obstructions.Cascade.Commutes a b f ↔ f = Obstructions.Cascade.swap a b
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### swap-inverse

Exchanging the same two sections in reverse order inverts the first exchange.

**Assumptions**  Both odds are nonzero and the state is rational.

**Prerequisites**  [forced-exchange](#forced-exchange)

**Passage**  [544–548](../paper/tensor-cascade-obstructions.tex#L544-L548) · bytes `[26514,26689)`

```tex
The unique such function on rational states is
\begin{equation}\label{eq:swap}
             M_{ab}(u,v)=\bigl(v+(a/b)(u-v),\,v\bigr).
\end{equation}
Its inverse is \(M_{ba}\).
```

```lean
Obstructions.Filter.swap_inverse :
∀ {b c : ℚ}, b ≠ 0 → c ≠ 0 → ∀ (s : ℚ × ℚ), Obstructions.Cascade.swap c b (Obstructions.Cascade.swap b c s) = s
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### tick-preimage

For every prescribed output pair U,V the displayed initial pair and input produce exactly U,V after one tick.

**Assumptions**  The second odds and one plus each odds are nonzero.

**Prerequisites**  None

**Passage**  [551–552](../paper/tensor-cascade-obstructions.tex#L551-L552) · bytes `[26716,26860)`

```tex
Every rational pair \((U,V)\) occurs as the result of a tick. For instance
choose \(u=0\), \(x=(1+a)U\) and \(v=((1+b)V-U)/b\). Intertwining and
```

```lean
Obstructions.Filter.clock_preimage :
∀ {a b : ℚ},
  1 + a ≠ 0 →
    1 + b ≠ 0 →
      b ≠ 0 → ∀ (u v : ℚ), Obstructions.Cascade.clock a b (0, ((1 + b) * v - u) / b) ((1 + a) * u) = (u, v)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### swap-test

Two orders starting at (u,v) and (r,v) have equal last outputs if and only if b times r−v equals a times u−v.

**Assumptions**  Any rational registers and input, with both tick denominators nonzero.

**Prerequisites**  None

**Passage**  [554–559](../paper/tensor-cascade-obstructions.tex#L554-L559) · bytes `[26924,27124)`

```tex
Write \(f(u,v)=(r,v)\). Equality of the two new last outputs, after
multiplication by \((1+a)(1+b)\), gives
\[
 x+a u+b(1+a)v=x+b r+a(1+b)v .
\]
Equivalently \(b(r-v)=a(u-v)\), which determines \(r\).
```

```lean
Obstructions.Cascade.swap_tick :
∀ {a b : ℚ},
  1 + a ≠ 0 →
    1 + b ≠ 0 →
      ∀ (u v r x : ℚ),
        have i := Obstructions.Cascade.tick a u x;
        have j := Obstructions.Cascade.tick b r x;
        have y := Obstructions.Cascade.tick b v i;
        have z := Obstructions.Cascade.tick a v j;
        y = z ↔ b * (r - v) = a * (u - v)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### next-swap

The exchange equation implies identical last outputs and the same exchange equation for the newly written registers.

**Assumptions**  Both tick denominators are nonzero and the initial exchange equation holds.

**Prerequisites**  [swap-test](#swap-test)

**Passage**  [560–563](../paper/tensor-cascade-obstructions.tex#L560-L563) · bytes `[27125,27364)`

```tex
Conversely let \(r\) be this value and \(R=T_b(r,x)\). The same equality
gives a common new last output \(V\). Then
\(b(R-V)=a(U-V)\), by substitution of \(U,R,V\).
This gives the required intertwining and proves sufficiency. Interchanging
```

```lean
Obstructions.Cascade.swap_next :
∀ {a b : ℚ},
  1 + a ≠ 0 →
    1 + b ≠ 0 →
      ∀ (u v r x : ℚ),
        b * (r - v) = a * (u - v) →
          have i := Obstructions.Cascade.tick a u x;
          have j := Obstructions.Cascade.tick b r x;
          have y := Obstructions.Cascade.tick b v i;
          have z := Obstructions.Cascade.tick a v j;
          y = z ∧ b * (j - z) = a * (i - y)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### embedded-tick

One physical adjacent exchange in any cascade context preserves the next output and relates the updated registers by a physical exchange.

**Assumptions**  Every odds and tick denominator is nonzero. The same rational input is applied to both orders.

**Prerequisites**  [forced-exchange](#forced-exchange)

**Passage**  [567–569](../paper/tensor-cascade-obstructions.tex#L567-L569) · bytes `[27424,27710)`

```tex
At each tick the new pair is again related by the same map. Induction
on the sample index gives equal outputs for every rational future input stream. In a larger cascade the pair receives the same upstream signal and
passes the same downstream signal. During a rewrite the clock remains
```

```lean
Obstructions.Filter.Exchange.advance_eq :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order} {us vs : List ℚ},
  Obstructions.Filter.Exchange a xs us ys vs →
    (∀ (i : ℕ), a i ≠ 0) →
      (∀ (i : ℕ), 1 + a i ≠ 0) →
        ∀ (x : ℚ),
          (Obstructions.Filter.advance a xs us x).2 = (Obstructions.Filter.advance a ys vs x).2 ∧
            Obstructions.Filter.Exchange a xs (Obstructions.Filter.advance a xs us x).1 ys
              (Obstructions.Filter.advance a ys vs x).1
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### future-output

Any finite stopped-clock execution preserves the output sequence for every future rational input stream.

**Assumptions**  Positive odds. Each step uses the physical adjacent exchange.

**Prerequisites**  [forced-exchange](#forced-exchange)

**Passage**  [567–570](../paper/tensor-cascade-obstructions.tex#L567-L570) · bytes `[27424,27719)`

```tex
At each tick the new pair is again related by the same map. Induction
on the sample index gives equal outputs for every rational future input stream. In a larger cascade the pair receives the same upstream signal and
passes the same downstream signal. During a rewrite the clock remains
stopped.
```

```lean
Obstructions.Filter.Execution.future :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order} {us vs : List ℚ},
  Obstructions.Filter.Execution a xs us ys vs →
    (∀ (i : ℕ), a i ≠ 0) →
      (∀ (i : ℕ), 1 + a i ≠ 0) →
        ∀ (signal : ℕ → ℚ), Obstructions.Filter.output a xs us signal = Obstructions.Filter.output a ys vs signal
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### integral-exchange

With integral data the physical exchange sends (u,v) to (r,v) exactly when the cleared integer equality holds.

**Assumptions**  Integral odds a,b with b nonzero and integral u,v,r.

**Prerequisites**  [swap-test](#swap-test)

**Passage**  [570–571](../paper/tensor-cascade-obstructions.tex#L570-L571) · bytes `[27720,27837)`

```tex
An integral move requires \(u,v,r\in\Z\) in the displayed
relation. It need not preserve integrality on future ticks.
```

```lean
Obstructions.Cascade.integral_swap_iff :
∀ {a b : ℤ}, b ≠ 0 → ∀ (u v r : ℤ), (↑r, ↑v) = Obstructions.Cascade.swap ↑a ↑b (↑u, ↑v) ↔ b * (r - v) = a * (u - v)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### clock-limit

An integral exchange can lose register integrality at the next tick, and a locally admissible forward exchange can have a nonlocal inverse.

**Assumptions**  Odds 2 and 1, input one after swapping zero registers, and prime 2 for the inverse test.

**Prerequisites**  [forced-exchange](#forced-exchange)

**Passage**  [570–573](../paper/tensor-cascade-obstructions.tex#L570-L573) · bytes `[27720,27955)`

```tex
An integral move requires \(u,v,r\in\Z\) in the displayed
relation. It need not preserve integrality on future ticks.
For instance \(M_{2,1}\) fixes \((0,0)\), but input one then writes \(1/2\)
in the first register of order \((1,2)\).
```

```lean
Obstructions.Filter.clock_limits :
Obstructions.Descent.Local 2 (2 / 1) ∧
  ¬Obstructions.Descent.Local 2 (Obstructions.Cascade.swap 1 2 (1, 0)).1 ∧
    Obstructions.Cascade.swap 2 1 (0, 0) = (0, 0) ∧
      ¬Obstructions.Filter.Whole (Obstructions.Cascade.clock 1 2 (0, 0) 1).1
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### suffix-product

Evaluating the computed coefficient list at any rational z gives the product of the suffix factors.

**Assumptions**  A finite suffix of section labels and rational odds.

**Prerequisites**  None

**Passage**  [577–582](../paper/tensor-cascade-obstructions.tex#L577-L582) · bytes `[28007,28310)`

```tex
Label sections by natural numbers and extend the odds by one off the finite label set. For an order \(\sigma\) of \(n\) labelled sections, let row \(i\) of
\(P_\sigma\) consist of the coefficients, in ascending degree and padded
to length \(n\), of
\[
           R_i(z)=\prod_{j>i}(1+a_{\sigma(j)}z),
\]
```

```lean
Obstructions.Filter.suffix_product :
∀ (a : ℕ → ℚ) (xs : Obstructions.Sorting.Order) (z : ℚ),
  (Obstructions.Filter.pair (Obstructions.Filter.suffix a xs) fun k => z ^ k) =
    (List.map (fun i => 1 + a i * z) xs).prod
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### padded-row

Padding the suffix coefficients to n entries preserves the recursive register reading.

**Assumptions**  Any rational column and a suffix of length strictly less than n.

**Prerequisites**  [recursive-row](#recursive-row)

**Passage**  [577–582](../paper/tensor-cascade-obstructions.tex#L577-L582) · bytes `[28007,28310)`

```tex
Label sections by natural numbers and extend the odds by one off the finite label set. For an order \(\sigma\) of \(n\) labelled sections, let row \(i\) of
\(P_\sigma\) consist of the coefficients, in ascending degree and padded
to length \(n\), of
\[
           R_i(z)=\prod_{j>i}(1+a_{\sigma(j)}z),
\]
```

```lean
Obstructions.Filter.padded_reading :
∀ (a : ℕ → ℚ) (xs : Obstructions.Sorting.Order) (w : Obstructions.Descent.Column) (n : ℕ),
  List.length xs < n →
    have cs := Obstructions.Filter.suffix a xs ++ List.replicate (n - (List.length xs + 1)) 0;
    cs.length = n ∧ Obstructions.Filter.pair cs w = Obstructions.Descent.row a xs w
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### suffix-degree

A suffix of length m gives m+1 coefficients with final coefficient the nonzero product of its odds.

**Assumptions**  A finite suffix and nonzero odds.

**Prerequisites**  [suffix-product](#suffix-product)

**Passage**  [581–585](../paper/tensor-cascade-obstructions.tex#L581-L585) · bytes `[28270,28520)`

```tex
R_i(z)=\prod_{j>i}(1+a_{\sigma(j)}z),
\]
where \(a_k\) is the odds of label \(k\). The degrees \(n-i\) are
distinct and all leading coefficients are nonzero. Thus these rows are
a basis. For a common coordinate column \(w\) the physical registers are
```

```lean
Obstructions.Filter.suffix_degree :
∀ {a : ℕ → ℚ},
  (∀ (i : ℕ), a i ≠ 0) →
    ∀ (xs : Obstructions.Sorting.Order),
      (Obstructions.Filter.suffix a xs).length = List.length xs + 1 ∧
        (Obstructions.Filter.suffix a xs).getLastD 0 = Obstructions.Basis.lead a xs ∧
          Obstructions.Basis.lead a xs ≠ 0
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### suffix-chart

Suffix pairing equals the recursive row, register decoding inverts readings, and any adjacent change of chart is the physical exchange.

**Assumptions**  Nonzero odds, a finite order and a rational register list of matching length.

**Prerequisites**  [suffix-product](#suffix-product) · [recursive-row](#recursive-row) · [adjacent-rows](#adjacent-rows) · [register-inverse](#register-inverse) · [reading-uniqueness](#reading-uniqueness)

**Passage**  [585–602](../paper/tensor-cascade-obstructions.tex#L585-L602) · bytes `[28457,29378)`

```tex
For a common coordinate column \(w\) the physical registers are
\(P_\sigma w\). Exchanging adjacent odds \(a,b\) replaces the pair of
rows \(((1+bz)R,R)\) by \(((1+az)R,R)\), with \(R\) the common suffix.
The first new row is the second old row plus \(a/b\) times the difference.
All other rows are unchanged. This is exactly~\eqref{eq:swap}. It proves
path independence for every finite word of swaps.

One can also compute the rows directly on a column. Write \(R(S,w)\)
for the pairing of the suffix polynomial of a list \(S\) with \(w\),
indexed from degree zero. If \((\tau w)_j=w_{j+1}\), then
\[
 R([],w)=w_0,\qquad
 R(i::S,w)=R(S,w)+a_i R(S,\tau w).
\]
Only the first \(n\) coordinates enter the \(n\) register readings.
Starting with the last register, each successive equation determines
one more coordinate by division by the product of the suffix odds.
This is the triangular decoder used in the formal proof.
```

```lean
Obstructions.Filter.suffix_chart :
∀ {a : ℕ → ℚ},
  (∀ (i : ℕ), a i ≠ 0) →
    ∀ (xs : Obstructions.Sorting.Order) (w : Obstructions.Descent.Column) (rs : List ℚ),
      rs.length = List.length xs →
        Obstructions.Filter.pair (Obstructions.Filter.suffix a xs) w = Obstructions.Descent.row a xs w ∧
          Obstructions.Basis.readings a xs (Obstructions.Basis.decode a xs rs) = rs ∧
            (∀ (v : Obstructions.Descent.Column),
                Obstructions.Basis.readings a xs w = Obstructions.Basis.readings a xs v ↔
                  ∀ k < List.length xs, w k = v k) ∧
              ∀ (ys : Obstructions.Sorting.Order),
                Obstructions.Filter.Adj xs ys →
                  Obstructions.Filter.Exchange a xs rs ys (Obstructions.Basis.transport a xs ys rs)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### adjacent-rows

For every common rational column, the readings in two orders differing by one adjacent interchange are related by the concrete exchange.

**Assumptions**  Nonzero odds and an adjacent change of order.

**Prerequisites**  [forced-exchange](#forced-exchange) · [recursive-row](#recursive-row)

**Passage**  [586–589](../paper/tensor-cascade-obstructions.tex#L586-L589) · bytes `[28521,28809)`

```tex
\(P_\sigma w\). Exchanging adjacent odds \(a,b\) replaces the pair of
rows \(((1+bz)R,R)\) by \(((1+az)R,R)\), with \(R\) the common suffix.
The first new row is the second old row plus \(a/b\) times the difference.
All other rows are unchanged. This is exactly~\eqref{eq:swap}. It proves
```

```lean
Obstructions.Filter.Adj.exchange :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order},
  Obstructions.Filter.Adj xs ys →
    (∀ (i : ℕ), a i ≠ 0) →
      ∀ (w : Obstructions.Descent.Column),
        Obstructions.Filter.Exchange a xs (Obstructions.Basis.readings a xs w) ys
          (Obstructions.Basis.readings a ys w)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### word-independence

The final registers of every finite execution equal the target readings of the column decoded at the source.

**Assumptions**  Nonzero odds, a finite execution of adjacent exchanges and a register list matching the initial order length.

**Prerequisites**  [adjacent-rows](#adjacent-rows) · [register-inverse](#register-inverse)

**Passage**  [586–590](../paper/tensor-cascade-obstructions.tex#L586-L590) · bytes `[28521,28859)`

```tex
\(P_\sigma w\). Exchanging adjacent odds \(a,b\) replaces the pair of
rows \(((1+bz)R,R)\) by \(((1+az)R,R)\), with \(R\) the common suffix.
The first new row is the second old row plus \(a/b\) times the difference.
All other rows are unchanged. This is exactly~\eqref{eq:swap}. It proves
path independence for every finite word of swaps.
```

```lean
Obstructions.Filter.Execution.transport :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order} {us vs : List ℚ},
  Obstructions.Filter.Execution a xs us ys vs →
    (∀ (i : ℕ), a i ≠ 0) → us.length = List.length xs → vs = Obstructions.Basis.transport a xs ys us
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### recursive-row

Pairing the finite suffix coefficient list with any column gives the stated recursive row.

**Assumptions**  An arbitrary list of labels and rational odds and coordinates.

**Prerequisites**  [suffix-product](#suffix-product)

**Passage**  [592–598](../paper/tensor-cascade-obstructions.tex#L592-L598) · bytes `[28861,29117)`

```tex
One can also compute the rows directly on a column. Write \(R(S,w)\)
for the pairing of the suffix polynomial of a list \(S\) with \(w\),
indexed from degree zero. If \((\tau w)_j=w_{j+1}\), then
\[
 R([],w)=w_0,\qquad
 R(i::S,w)=R(S,w)+a_i R(S,\tau w).
\]
```

```lean
Obstructions.Filter.pair_suffix :
∀ (a : ℕ → ℚ) (xs : Obstructions.Sorting.Order) (w : Obstructions.Descent.Column),
  Obstructions.Filter.pair (Obstructions.Filter.suffix a xs) w = Obstructions.Descent.row a xs w
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### triangular-step

When lower coordinates agree, the row difference equals the product of the suffix odds times the difference in the remaining coordinate.

**Assumptions**  The two columns agree in every degree below the suffix length.

**Prerequisites**  [recursive-row](#recursive-row)

**Passage**  [599–602](../paper/tensor-cascade-obstructions.tex#L599-L602) · bytes `[29118,29378)`

```tex
Only the first \(n\) coordinates enter the \(n\) register readings.
Starting with the last register, each successive equation determines
one more coordinate by division by the product of the suffix odds.
This is the triangular decoder used in the formal proof.
```

```lean
Obstructions.Basis.row_difference :
∀ {xs : Obstructions.Sorting.Order} {w v : Obstructions.Descent.Column} (a : ℕ → ℚ),
  (∀ k < List.length xs, w k = v k) →
    Obstructions.Descent.row a xs w - Obstructions.Descent.row a xs v =
      Obstructions.Basis.lead a xs * (w (List.length xs) - v (List.length xs))
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### reading-uniqueness

Two columns have identical register readings precisely when they agree in their first n coordinates.

**Assumptions**  An order of length n and nonzero odds.

**Prerequisites**  [triangular-step](#triangular-step)

**Passage**  [599–602](../paper/tensor-cascade-obstructions.tex#L599-L602) · bytes `[29118,29378)`

```tex
Only the first \(n\) coordinates enter the \(n\) register readings.
Starting with the last register, each successive equation determines
one more coordinate by division by the product of the suffix odds.
This is the triangular decoder used in the formal proof.
```

```lean
Obstructions.Basis.readings_eq_iff :
∀ {a : ℕ → ℚ} {xs : Obstructions.Sorting.Order} {w v : Obstructions.Descent.Column},
  (∀ (i : ℕ), a i ≠ 0) →
    (Obstructions.Basis.readings a xs w = Obstructions.Basis.readings a xs v ↔ ∀ k < List.length xs, w k = v k)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### register-inverse

Decoding a register list by back substitution and reading it again returns the original list.

**Assumptions**  Nonzero odds and a register list of the same length as the order.

**Prerequisites**  [triangular-step](#triangular-step)

**Passage**  [599–602](../paper/tensor-cascade-obstructions.tex#L599-L602) · bytes `[29118,29378)`

```tex
Only the first \(n\) coordinates enter the \(n\) register readings.
Starting with the last register, each successive equation determines
one more coordinate by division by the product of the suffix odds.
This is the triangular decoder used in the formal proof.
```

```lean
Obstructions.Basis.readings_decode :
∀ {a : ℕ → ℚ} {xs : Obstructions.Sorting.Order},
  (∀ (i : ℕ), a i ≠ 0) →
    ∀ {rs : List ℚ},
      rs.length = List.length xs → Obstructions.Basis.readings a xs (Obstructions.Basis.decode a xs rs) = rs
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### valuation-factor

Every nonzero rational equals the prime raised to its valuation times a quotient of two integers indivisible by that prime.

**Assumptions**  A prime and a nonzero rational.

**Prerequisites**  None

**Passage**  [604–605](../paper/tensor-cascade-obstructions.tex#L604-L605) · bytes `[29380,29519)`

```tex
Fix a prime \(p\). For a nonzero rational \(a\), write \(v_p(a)\) for
the exponent of \(p\) in its numerator minus that in its denominator.
```

```lean
Obstructions.Descent.factor_rat :
∀ {p : ℕ} {x : ℚ},
  Obstructions.Scalar.Prime p →
    x ≠ 0 → ∃ n d, ¬↑p ∣ n ∧ ¬↑p ∣ d ∧ x * ↑d = ↑p ^ Obstructions.Descent.valuation p x * ↑n
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### valuation-order

Every finite order sorts by increasing valuation and then label, using at most n(n−1)/2 descents.

**Assumptions**  The prime and rational odds fix the comparison on the original labels.

**Prerequisites**  None

**Passage**  [606–608](../paper/tensor-cascade-obstructions.tex#L606-L608) · bytes `[29520,29691)`

```tex
Rank labels by increasing \(v_p(a)\), breaking ties by a fixed label
order. Call an order accepted if all states under consideration have
\(p\)-integral coordinates there.
```

```lean
Obstructions.Filter.valuation_sort :
∀ (p : ℕ) (a : ℕ → ℚ) (xs : Obstructions.Sorting.Order),
  ∃ ys k,
    Obstructions.Filter.Falls p a xs ys k ∧
      List.Pairwise (Obstructions.Filter.Before p a) ys ∧ 2 * k + List.length xs ≤ List.length xs * List.length xs
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### descent-paths

Two accepted permutations are connected inside the accepted set by at most n(n−1) adjacent exchanges.

**Assumptions**  The acceptance predicate is closed under adjacent rank descents.

**Prerequisites**  None

**Passage**  [611–613](../paper/tensor-cascade-obstructions.tex#L611-L613) · bytes `[29738,29946)`

```tex
Let \(A\) be a collection of orders of the same \(n\) labels, closed
under exchanging adjacent inverted ranks. Any two elements of \(A\)
can be connected within \(A\) by at most \(n(n-1)\) adjacent exchanges.
```

```lean
Obstructions.Sorting.connected :
∀ {ok : Obstructions.Sorting.Order → Prop},
  Obstructions.Sorting.Closed ok →
    ∀ {xs ys : Obstructions.Sorting.Order},
      List.Perm xs ys →
        ok xs →
          ok ys → ∃ k, Obstructions.Sorting.Route ok xs ys k ∧ k + List.length xs ≤ List.length xs * List.length xs
```

**Axiom dependencies**  propext, Quot.sound

### inversion-step

Every swap of adjacent inverted labels reduces the inversion count by exactly one.

**Assumptions**  The comparison is by valuation, then by the original label.

**Prerequisites**  [valuation-order](#valuation-order)

**Passage**  [616–618](../paper/tensor-cascade-obstructions.tex#L616-L618) · bytes `[29973,30184)`

```tex
Sort the tail recursively and insert the first rank into the sorted
tail by adjacent exchanges. Each step removes an inversion. The cost is
at most \(0+1+\cdots+(n-1)\). Both orders reach the unique sorted list.
```

```lean
Obstructions.Filter.Down.one_inversion :
∀ {a : ℕ → ℚ} {p : ℕ} {xs ys : Obstructions.Sorting.Order},
  Obstructions.Filter.Down p a xs ys →
    Obstructions.Filter.inversions p a xs = Obstructions.Filter.inversions p a ys + 1
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### valuation-ratio

The ratio a/b is locally integral at p whenever the valuation of a is at least that of b.

**Assumptions**  A prime p and nonzero rational a,b.

**Prerequisites**  [valuation-factor](#valuation-factor)

**Passage**  [622–623](../paper/tensor-cascade-obstructions.tex#L622-L623) · bytes `[30256,30359)`

```tex
For the chosen ranking an inverted adjacent pair satisfies
\(v_p(a)\ge v_p(b)\), so \(a/b\in\Z_{(p)}\).
```

```lean
Obstructions.Descent.ratio_local :
∀ {p : ℕ} {x y : ℚ},
  Obstructions.Scalar.Prime p →
    x ≠ 0 →
      y ≠ 0 →
        Obstructions.Descent.valuation p y ≤ Obstructions.Descent.valuation p x →
          Obstructions.Descent.Local p (x / y)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### descent-closure

Every adjacent descent preserves local integrality of all register readings for the same common column.

**Assumptions**  A prime, nonzero odds, the valuation and label ranking, and locally integral initial readings.

**Prerequisites**  [valuation-order](#valuation-order) · [valuation-ratio](#valuation-ratio) · [adjacent-rows](#adjacent-rows)

**Passage**  [622–626](../paper/tensor-cascade-obstructions.tex#L622-L626) · bytes `[30256,30516)`

```tex
For the chosen ranking an inverted adjacent pair satisfies
\(v_p(a)\ge v_p(b)\), so \(a/b\in\Z_{(p)}\).
Formula~\eqref{eq:swap} preserves \(p\)-integrality at that step,
simultaneously for all the states. Hence the accepted orders satisfy
Lemma~\ref{lem:sort}.
```

```lean
Obstructions.Filter.Down.good :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order} {w : Obstructions.Descent.Column} {p : ℕ},
  Obstructions.Scalar.Prime p →
    (∀ (i : ℕ), a i ≠ 0) →
      Obstructions.Filter.Down p a xs ys → Obstructions.Descent.Good p a w xs → Obstructions.Descent.Good p a w ys
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### prime-word

For each prime one word of at most n(n−1) physical swaps works locally on every compatible endpoint pair.

**Assumptions**  Positive odds and permuted finite orders. The word is chosen before the states.

**Prerequisites**  [word-clearing](#word-clearing) · [physical-run](#physical-run) · [compatible](#compatible)

**Passage**  [633–635](../paper/tensor-cascade-obstructions.tex#L633-L635) · bytes `[30863,31011)`

```tex
For every prime there is a word of at most \(n(n-1)\) exchanges
that is locally integral on all compatible pairs, chosen before the
register values.
```

```lean
Obstructions.Filter.prime_transport :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order} {p : ℕ},
  Obstructions.Scalar.Prime p →
    (∀ (i : ℕ), a i ≠ 0) →
      List.Perm xs ys →
        ∃ q,
          Obstructions.Filter.Bounded q ∧
            ∀ (us vs : List ℚ),
              Obstructions.Filter.Compatible a xs ys us vs →
                Obstructions.Filter.Run a (fun rs => ∀ r ∈ rs, Obstructions.Descent.Local p r) q us vs
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### physical-run

If all readings along a specified word pass a guard, there is a concrete execution of that word passing the guard between its two endpoint readings.

**Assumptions**  Nonzero odds, a common column, and one guard on register vectors.

**Prerequisites**  [adjacent-rows](#adjacent-rows)

**Passage**  [633–635](../paper/tensor-cascade-obstructions.tex#L633-L635) · bytes `[30863,31064)`

```tex
For every prime there is a word of at most \(n(n-1)\) exchanges
that is locally integral on all compatible pairs, chosen before the
register values. We now construct a finite signed plan whose branches
```

```lean
Obstructions.Filter.Word.run :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order} {w : Obstructions.Descent.Column} {test : List ℚ → Prop}
  (q : Obstructions.Filter.Word xs ys),
  (∀ (i : ℕ), a i ≠ 0) →
    (∀ z ∈ q.vertices, test (Obstructions.Basis.readings a z w)) →
      Obstructions.Filter.Run a test q (Obstructions.Basis.readings a xs w) (Obstructions.Basis.readings a ys w)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### word-clearing

One word of at most n(n−1) exchanges is locally valid on all columns locally integral at both ends. One prime-free factor clears every visit on every integral endpoint pair.

**Assumptions**  A prime, nonzero odds and permuted orders of the same finite list.

**Prerequisites**  [sort-clearing](#sort-clearing) · [valuation-order](#valuation-order) · [descent-closure](#descent-closure)

**Passage**  [633–642](../paper/tensor-cascade-obstructions.tex#L633-L642) · bytes `[30863,31553)`

```tex
For every prime there is a word of at most \(n(n-1)\) exchanges
that is locally integral on all compatible pairs, chosen before the
register values. We now construct a finite signed plan whose branches
obey the same bound. On a descending swap the denominator of \(a/b\)
clears the image of the whole integer grid and is prime to \(p\).
Multiply these denominators along each of the two forward sorting paths.
By induction the product clears all readings on its path, since further
integer scaling preserves integrality. The product \(d_p\) of the two
path factors works on the joined word for every compatible pair.
The second half retraces exactly the readings calculated from the target.
```

```lean
Obstructions.Filter.uniform_prime :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order} {p : ℕ},
  Obstructions.Scalar.Prime p →
    (∀ (i : ℕ), a i ≠ 0) →
      List.Perm xs ys →
        ∃ q d,
          Obstructions.Filter.Bounded q ∧
            ¬p ∣ d ∧
              Obstructions.Filter.Clears a q ↑d ∧
                ∀ (w : Obstructions.Descent.Column),
                  Obstructions.Descent.Good p a w xs →
                    Obstructions.Descent.Good p a w ys → ∀ t ∈ q.vertices, Obstructions.Descent.Good p a w t
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### descent-clearing

Each descent admits one integer clearing factor prime to p that works for every column with integral initial readings.

**Assumptions**  A prime p, nonzero odds and an adjacent descent in the chosen ranking.

**Prerequisites**  [valuation-ratio](#valuation-ratio) · [adjacent-rows](#adjacent-rows)

**Passage**  [636–637](../paper/tensor-cascade-obstructions.tex#L636-L637) · bytes `[31065,31199)`

```tex
obey the same bound. On a descending swap the denominator of \(a/b\)
clears the image of the whole integer grid and is prime to \(p\).
```

```lean
Obstructions.Filter.Down.clears :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order} {p : ℕ},
  Obstructions.Scalar.Prime p →
    (∀ (i : ℕ), a i ≠ 0) →
      Obstructions.Filter.Down p a xs ys →
        ∃ d,
          ¬p ∣ d ∧
            ∀ (w : Obstructions.Descent.Column),
              Obstructions.Filter.Integral (Obstructions.Basis.readings a xs w) →
                Obstructions.Filter.Integral (Obstructions.Basis.readings a ys (Obstructions.Filter.scale (↑d) w))
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### sort-clearing

A sequence of k descents has a k-exchange realization preserving local readings and admitting one prime-free multiplier clearing every visit on all integral inputs.

**Assumptions**  Nonzero odds and a descending path for the chosen prime.

**Prerequisites**  [descent-clearing](#descent-clearing) · [descent-closure](#descent-closure)

**Passage**  [638–640](../paper/tensor-cascade-obstructions.tex#L638-L640) · bytes `[31200,31414)`

```tex
Multiply these denominators along each of the two forward sorting paths.
By induction the product clears all readings on its path, since further
integer scaling preserves integrality. The product \(d_p\) of the two
```

```lean
Obstructions.Filter.Falls.route :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order} {p k : ℕ},
  Obstructions.Scalar.Prime p →
    (∀ (i : ℕ), a i ≠ 0) →
      Obstructions.Filter.Falls p a xs ys k →
        ∃ q d,
          q.cost = k ∧
            ¬p ∣ d ∧
              ∀ t ∈ q.vertices,
                (∀ (w : Obstructions.Descent.Column),
                    Obstructions.Descent.Good p a w xs → Obstructions.Descent.Good p a w t) ∧
                  ∀ (w : Obstructions.Descent.Column),
                    Obstructions.Filter.Integral (Obstructions.Basis.readings a xs w) →
                      Obstructions.Filter.Integral
                        (Obstructions.Basis.readings a t (Obstructions.Filter.scale (↑d) w))
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### finite-factors

A family providing a prime-free factor at every prime contains a finite list supporting an integer combination of total one.

**Assumptions**  For each prime at least one available natural factor is not divisible by it.

**Prerequisites**  None

**Passage**  [644–647](../paper/tensor-cascade-obstructions.tex#L644-L647) · bytes `[31555,31832)`

```tex
Take \(d=d_2\), then keep one more word and factor for every prime at
most \(d\). The factors have gcd one. Each small prime misses its own
factor, and each larger prime misses \(d\). A B\'ezout combination
therefore gives signed multiples of the selected factors with sum one.
```

```lean
Obstructions.Filter.finite_plan :
∀ {P : ℕ → Prop},
  (∀ (p : ℕ), Obstructions.Scalar.Prime p → ∃ d, P d ∧ ¬p ∣ d) →
    ∃ ds, (∀ d ∈ ds, P d) ∧ Obstructions.Scalar.Plan ds 1
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### signed-words

One finite list of signed multipliers summing to one and bounded words clears all corresponding scaled readings for every compatible column.

**Assumptions**  Nonzero odds and two finite permuted orders.

**Prerequisites**  [word-clearing](#word-clearing) · [finite-factors](#finite-factors)

**Passage**  [644–649](../paper/tensor-cascade-obstructions.tex#L644-L649) · bytes `[31555,31965)`

```tex
Take \(d=d_2\), then keep one more word and factor for every prime at
most \(d\). The factors have gcd one. Each small prime misses its own
factor, and each larger prime misses \(d\). A B\'ezout combination
therefore gives signed multiples of the selected factors with sum one.
The fixed finite list of words and coefficients transports every
compatible pair integrally, recovers both endpoints by addition and
```

```lean
Obstructions.Filter.signed_words :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order},
  (∀ (i : ℕ), a i ≠ 0) →
    List.Perm xs ys →
      ∃ bs,
        Obstructions.Filter.total bs = 1 ∧
          ∀ b ∈ bs, Obstructions.Filter.Bounded b.2 ∧ Obstructions.Filter.Clears a b.2 b.1
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### register-sum

The registerwise sum of the scaled copies of any rational vector recovers it when the multipliers sum to one.

**Assumptions**  A finite branch list of total one.

**Prerequisites**  None

**Passage**  [648–650](../paper/tensor-cascade-obstructions.tex#L648-L650) · bytes `[31833,32044)`

```tex
The fixed finite list of words and coefficients transports every
compatible pair integrally, recovers both endpoints by addition and
preserves the output for every subsequent rational input. The factors need not
```

```lean
Obstructions.Filter.recombine_one :
∀ {xs ys : Obstructions.Sorting.Order} {bs : List (Obstructions.Filter.Branch xs ys)},
  Obstructions.Filter.total bs = 1 → ∀ (rs : List ℚ), Obstructions.Filter.recombine bs rs = rs
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### signed-transport

A single finite list of signed coefficients of sum one and bounded words transports all compatible pairs, recombines at both endpoints and preserves every future output.

**Assumptions**  Positive rational odds, two permutations of one list, and a stopped clock until recombination.

**Prerequisites**  [signed-words](#signed-words) · [prime-word](#prime-word) · [register-sum](#register-sum) · [future-output](#future-output)

**Passage**  [648–651](../paper/tensor-cascade-obstructions.tex#L648-L651) · bytes `[31833,32117)`

```tex
The fixed finite list of words and coefficients transports every
compatible pair integrally, recovers both endpoints by addition and
preserves the output for every subsequent rational input. The factors need not
be least weights. This direct proof avoids enumerating all permutations.
```

```lean
Obstructions.Filter.signed_transport :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order},
  (∀ (i : ℕ), 0 < a i) →
    List.Perm xs ys →
      ∃ bs,
        Obstructions.Filter.total bs = 1 ∧
          (∀ b ∈ bs, Obstructions.Filter.Bounded b.2) ∧
            ∀ (us vs : List ℚ),
              Obstructions.Filter.Compatible a xs ys us vs →
                (∀ b ∈ bs,
                    Obstructions.Filter.Run a Obstructions.Filter.Integral b.2 (Obstructions.Filter.times b.1 us)
                      (Obstructions.Filter.times b.1 vs)) ∧
                  Obstructions.Filter.recombine bs us = us ∧
                    Obstructions.Filter.recombine bs vs = vs ∧
                      ∀ (signal : ℕ → ℚ),
                        Obstructions.Filter.output a xs us signal = Obstructions.Filter.output a ys vs signal
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### reduced-odds

The first two odds determine a ratio A/B with A and B positive coprime integers satisfying aB=bA.

**Assumptions**  Two positive rational odds.

**Prerequisites**  None

**Passage**  [660–662](../paper/tensor-cascade-obstructions.tex#L660-L662) · bytes `[32423,32636)`

```tex
Let the three positive rational odds in order \(012\) be \(a,b,c\).
Write \(a/b=A/B\) with \(A,B\) positive coprime integers.
There are integers \(r_+,r_-\) with \(r_{+}+r_{-}=1\), \(B\mid r_+\) and \(A\mid r_-\).
```

```lean
Obstructions.Physical.reduced_ratio :
∀ {a b : ℚ}, 0 < a → 0 < b → ∃ A B, 0 < A ∧ 0 < B ∧ A.Coprime B ∧ a * ↑B = b * ↑A
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### uniform-reversal

Coprime A,B determine multipliers summing to one before any endpoint choice. The two physical words carry B and A and the signed multiples and recover both register lists.

**Assumptions**  Three positive rational odds with first-to-second ratio A/B and compatible integral endpoints.

**Prerequisites**  [suffix-chart](#suffix-chart) · [compatible](#compatible) · [triple-compatible](#triple-compatible) · [odds-uniformity](#odds-uniformity) · [upper-reading](#upper-reading) · [lower-reading](#lower-reading)

**Passage**  [660–668](../paper/tensor-cascade-obstructions.tex#L660-L668) · bytes `[32423,33005)`

```tex
Let the three positive rational odds in order \(012\) be \(a,b,c\).
Write \(a/b=A/B\) with \(A,B\) positive coprime integers.
There are integers \(r_+,r_-\) with \(r_{+}+r_{-}=1\), \(B\mid r_+\) and \(A\mid r_-\).
For every compatible integral endpoint pair at \(012\) and \(210\),
the word through \(102,120\) carries the pair multiplied by \(B\).
The word through \(021,201\) carries it multiplied by \(A\).
The same words carry the multiples \(r_+\) and \(r_-\), respectively, and their
endpoint sums recover the original pair. One choice works for all positive
third odds \(c\).
```

```lean
Obstructions.Physical.uniform_pairs :
∀ {A B : ℕ},
  A.Coprime B →
    ∃ r s,
      r + s = 1 ∧
        ↑B ∣ r ∧
          ↑A ∣ s ∧
            ∀ (d : Obstructions.Reversal.Chart),
              Obstructions.Physical.Positive d →
                d.a * ↑B = d.b * ↑A →
                  ∀ (x y : List ℚ),
                    Obstructions.Filter.Compatible (Obstructions.Physical.odds d) [0, 1, 2] [2, 1, 0] x y →
                      Obstructions.Physical.Transfers (Obstructions.Physical.odds d) x y Obstructions.Physical.up
                          ↑B ∧
                        Obstructions.Physical.Transfers (Obstructions.Physical.odds d) x y
                            Obstructions.Physical.down ↑A ∧
                          Obstructions.Physical.Transfers (Obstructions.Physical.odds d) x y
                              Obstructions.Physical.up r ∧
                            Obstructions.Physical.Transfers (Obstructions.Physical.odds d) x y
                                Obstructions.Physical.down s ∧
                              List.zipWith (fun x1 x2 => x1 + x2) (Obstructions.Physical.mult r x)
                                    (Obstructions.Physical.mult s x) =
                                  x ∧
                                List.zipWith (fun x1 x2 => x1 + x2) (Obstructions.Physical.mult r y)
                                    (Obstructions.Physical.mult s y) =
                                  y
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### odds-uniformity

The first two positive odds admit a reduced ratio and signed multipliers summing to one that work for every positive third odds and every compatible chart.

**Assumptions**  Positive rational first and second odds. The endpoints must be integral readings of a common column.

**Prerequisites**  [reduced-odds](#reduced-odds) · [cross-identities](#cross-identities)

**Passage**  [660–668](../paper/tensor-cascade-obstructions.tex#L660-L668) · bytes `[32423,33005)`

```tex
Let the three positive rational odds in order \(012\) be \(a,b,c\).
Write \(a/b=A/B\) with \(A,B\) positive coprime integers.
There are integers \(r_+,r_-\) with \(r_{+}+r_{-}=1\), \(B\mid r_+\) and \(A\mid r_-\).
For every compatible integral endpoint pair at \(012\) and \(210\),
the word through \(102,120\) carries the pair multiplied by \(B\).
The word through \(021,201\) carries it multiplied by \(A\).
The same words carry the multiples \(r_+\) and \(r_-\), respectively, and their
endpoint sums recover the original pair. One choice works for all positive
third odds \(c\).
```

```lean
Obstructions.Physical.for_positive_odds :
∀ {a b : ℚ},
  0 < a →
    0 < b →
      ∃ A B,
        0 < A ∧
          0 < B ∧
            A.Coprime B ∧
              a * ↑B = b * ↑A ∧
                ∃ r s,
                  r + s = 1 ∧
                    ↑B ∣ r ∧
                      ↑A ∣ s ∧
                        ∀ (c : ℚ),
                          0 < c →
                            ∀ (X Y Z : ℚ),
                              have d := { a := a, b := b, c := c, X := X, Y := Y, Z := Z };
                              d.Endpoints →
                                Obstructions.Physical.Carries d Obstructions.Physical.up ↑B ∧
                                  Obstructions.Physical.Carries d Obstructions.Physical.down ↑A ∧
                                    Obstructions.Physical.Carries d Obstructions.Physical.up r ∧
                                      Obstructions.Physical.Carries d Obstructions.Physical.down s ∧
                                        d.Recombines (d.scale r) (d.scale s)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### triple-compatible

Two register lists are compatible for reversal exactly when they are the source and target of a common three-coordinate chart with the prescribed odds and integral endpoints.

**Assumptions**  Orders 012 and 210 with the same labelled odds.

**Prerequisites**  [six-orders](#six-orders)

**Passage**  [671–678](../paper/tensor-cascade-obstructions.tex#L671-L678) · bytes `[33034,33240)`

```tex
Use common coordinates \((X,Y,Z)\). The endpoints have the forms
\(s=(s_1,s_2,X)\), \(t=(t_1,t_2,X)\), where
\[
\begin{array}{ll}
s_1=X+(b+c)Y+bcZ, & s_2=X+cY,\\
t_1=X+(a+b)Y+abZ, & t_2=X+aY.
\end{array}
\]
```

```lean
Obstructions.Physical.compatible_iff :
∀ (d : Obstructions.Reversal.Chart) (x y : List ℚ),
  Obstructions.Filter.Compatible (Obstructions.Physical.odds d) [0, 1, 2] [2, 1, 0] x y ↔
    ∃ e,
      e.a = d.a ∧
        e.b = d.b ∧ e.c = d.c ∧ e.Endpoints ∧ x = Obstructions.Physical.src e ∧ y = Obstructions.Physical.dst e
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### six-orders

The suffix readings in all six orders equal the two endpoint lists and the four intermediate lists in the table.

**Assumptions**  Any rational chart with three labelled sections.

**Prerequisites**  [recursive-row](#recursive-row)

**Passage**  [679–690](../paper/tensor-cascade-obstructions.tex#L679-L690) · bytes `[33241,33639)`

```tex
Only two additional register values occur on the two words. Write
\[
       U=X+(a+c)Y+acZ,\qquad V=X+bY .
\]
The suffix formula gives all intermediate states directly.
\begin{center}
\begin{tabular}{@{}lll@{}}
\toprule
Word & First intermediate state & Second intermediate state\\
\midrule
\(012,102,120,210\) & \((U,s_2,X)\) & \((U,t_2,X)\)\\
\(012,021,201,210\) & \((s_1,V,X)\) & \((t_1,V,X)\)\\
```

```lean
Obstructions.Physical.six_orders :
∀ (d : Obstructions.Reversal.Chart),
  have read := fun xs =>
    Obstructions.Basis.readings (Obstructions.Physical.odds d) xs (Obstructions.Physical.column d);
  read [0, 1, 2] = Obstructions.Physical.src d ∧
    read [2, 1, 0] = Obstructions.Physical.dst d ∧
      read [1, 0, 2] = [d.U, d.s₂, d.X] ∧
        read [1, 2, 0] = [d.U, d.t₂, d.X] ∧ read [0, 2, 1] = [d.s₁, d.V, d.X] ∧ read [2, 0, 1] = [d.t₁, d.V, d.X]
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### upper-reading

The upper word passes a register guard precisely when its extra register U passes.

**Assumptions**  Positive odds. The same guard accepts the five specified endpoint readings.

**Prerequisites**  [six-orders](#six-orders) · [adjacent-rows](#adjacent-rows)

**Passage**  [694–695](../paper/tensor-cascade-obstructions.tex#L694-L695) · bytes `[33679,33765)`

```tex
At integral endpoints the upper word therefore tests just \(U\), the
lower just \(V\).
```

```lean
Obstructions.Physical.up_iff :
∀ {d : Obstructions.Reversal.Chart} {ok : ℚ → Prop},
  Obstructions.Physical.Positive d →
    Obstructions.Physical.Ends d ok → (Obstructions.Physical.Runs d ok Obstructions.Physical.up ↔ ok d.U)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### lower-reading

The lower word passes a register guard precisely when its extra register V passes.

**Assumptions**  Positive odds. The same guard accepts the five specified endpoint readings.

**Prerequisites**  [six-orders](#six-orders) · [adjacent-rows](#adjacent-rows)

**Passage**  [694–695](../paper/tensor-cascade-obstructions.tex#L694-L695) · bytes `[33679,33765)`

```tex
At integral endpoints the upper word therefore tests just \(U\), the
lower just \(V\).
```

```lean
Obstructions.Physical.down_iff :
∀ {d : Obstructions.Reversal.Chart} {ok : ℚ → Prop},
  Obstructions.Physical.Positive d →
    Obstructions.Physical.Ends d ok → (Obstructions.Physical.Runs d ok Obstructions.Physical.down ↔ ok d.V)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### cross-identities

The upper first and lower last exchanges give B(U−s₂)=A(s₁−s₂) and A(V−X)=B(t₂−X).

**Assumptions**  A rational chart and natural A,B satisfying aB=bA.

**Prerequisites**  [six-orders](#six-orders)

**Passage**  [695–699](../paper/tensor-cascade-obstructions.tex#L695-L699) · bytes `[33766,33951)`

```tex
The first exchange of the upper word and the
\emph{last} exchange of the lower word give
\begin{equation}\label{eq:cross}
     B(U-s_2)=A(s_1-s_2),\qquad A(V-X)=B(t_2-X).
\end{equation}
```

```lean
Obstructions.Reversal.Chart.ratio_identities :
∀ (d : Obstructions.Reversal.Chart) {A B : ℕ},
  d.a * ↑B = d.b * ↑A → ↑B * (d.U - d.s₂) = ↑A * (d.s₁ - d.s₂) ∧ ↑A * (d.V - d.X) = ↑B * (d.t₂ - d.X)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### shortest-words

Both named words have length three and any successful reversal itinerary has at least three exchanges.

**Assumptions**  A physical walk on three labelled sections from 012 to 210, with any register guard.

**Prerequisites**  None

**Passage**  [706–707](../paper/tensor-cascade-obstructions.tex#L706-L707) · bytes `[34200,34286)`

```tex
Each word has length three, the minimum since all three label pairs
must change order.
```

```lean
Obstructions.Physical.shortest :
∀ {d : Obstructions.Reversal.Chart} {ok : ℚ → Prop} {w : Obstructions.Physical.Word},
  Obstructions.Physical.Runs d ok w →
    List.length Obstructions.Physical.up = 3 ∧ List.length Obstructions.Physical.down = 3 ∧ 3 ≤ List.length w
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### first-orders

Every successful itinerary starts by visiting order 102 or order 021.

**Assumptions**  A finite physical walk reversing the three labelled sections.

**Prerequisites**  None

**Passage**  [707–709](../paper/tensor-cascade-obstructions.tex#L707-L709) · bytes `[34268,34488)`

```tex
must change order. This proof also settles the unsplit problem for a specified pair.
Its two possible first moves already require \(U\) or \(V\) to be
integral, respectively. If either is integral, the corresponding word
```

```lean
Obstructions.Physical.first_order :
∀ {d : Obstructions.Reversal.Chart} {ok : ℚ → Prop} {w : Obstructions.Physical.Word},
  Obstructions.Physical.Runs d ok w → (∃ rest, w = [1, 0, 2] :: rest) ∨ ∃ rest, w = [0, 2, 1] :: rest
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### unsplit-reversal

A finite unscaled integral reversal exists exactly when U or V is integral.

**Assumptions**  Three positive rational odds and a compatible integral pair. Arbitrary detours are allowed.

**Prerequisites**  [first-orders](#first-orders) · [upper-reading](#upper-reading) · [lower-reading](#lower-reading)

**Passage**  [707–710](../paper/tensor-cascade-obstructions.tex#L707-L710) · bytes `[34268,34561)`

```tex
must change order. This proof also settles the unsplit problem for a specified pair.
Its two possible first moves already require \(U\) or \(V\) to be
integral, respectively. If either is integral, the corresponding word
finishes the job. More generally, an integer multiple \(k\) can use some
```

```lean
Obstructions.Physical.integral_iff :
∀ {d : Obstructions.Reversal.Chart},
  Obstructions.Physical.Positive d →
    d.Endpoints →
      ((∃ w, Obstructions.Physical.Runs d Obstructions.Reversal.Integral w) ↔
        Obstructions.Reversal.Integral d.U ∨ Obstructions.Reversal.Integral d.V)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### word-weights

For an integer k the upper and lower words accept respectively multiples of den(U) and den(V), and all walks together accept exactly their union.

**Assumptions**  One positive three-section chart with integral endpoints. Walks may revisit orders.

**Prerequisites**  [unsplit-reversal](#unsplit-reversal) · [cross-identities](#cross-identities) · [uniform-reversal](#uniform-reversal)

**Passage**  [710–713](../paper/tensor-cascade-obstructions.tex#L710-L713) · bytes `[34507,34754)`

```tex
More generally, an integer multiple \(k\) can use some
walk exactly when \(\operatorname{den}(U)\mid k\) or
\(\operatorname{den}(V)\mid k\), with the two tests corresponding to the
upper and lower words. Apply the same argument to the scaled pair.
```

```lean
Obstructions.Physical.word_weights :
∀ (d : Obstructions.Reversal.Chart),
  Obstructions.Physical.Positive d →
    d.Endpoints →
      ∀ (k : ℤ),
        (Obstructions.Physical.Carries d Obstructions.Physical.up k ↔ ↑d.U.den ∣ k) ∧
          (Obstructions.Physical.Carries d Obstructions.Physical.down k ↔ ↑d.V.den ∣ k) ∧
            ((∃ w, Obstructions.Physical.Carries d w k) ↔ ↑d.U.den ∣ k ∨ ↑d.V.den ∣ k)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### integral-reversal

An arbitrary integral pair at odds (2,3,10) is reachable precisely for common integer parameters c,b,w with 3 dividing c+b or 2 dividing b.

**Assumptions**  Reversal of the displayed odds by any finite walk of integral adjacent exchanges.

**Prerequisites**  [numerical-first](#numerical-first) · [numerical-upper](#numerical-upper) · [numerical-lower](#numerical-lower) · [forced-exchange](#forced-exchange)

**Passage**  [728–734](../paper/tensor-cascade-obstructions.tex#L728-L734) · bytes `[35298,35659)`

```tex
An integer state \(s\) at \(012\) can be carried to an integer state
\(t\) at \(210\) by a finite sequence of integral adjacent exchanges
if and only if \(s,t\) have the forms~\eqref{eq:source}--\eqref{eq:target}
with the same integer parameters and
\begin{equation}\label{eq:guards}
                     3\mid(c+b)\qquad\text{or}\qquad 2\mid b .
\end{equation}
```

```lean
Obstructions.Cascade.all_paths_iff :
∀ (x t : Obstructions.Cascade.Triple),
  Obstructions.Cascade.Reach (2, 3, 10) x (10, 3, 2) t ↔
    ∃ c b w, x = Obstructions.Cascade.source c b w ∧ t = Obstructions.Cascade.target c b w ∧ (3 ∣ c + b ∨ 2 ∣ b)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### numerical-both

Reachability between arbitrary integral triples is exactly the common-parameter congruence test, and every compatible pair admits integral transport by 3 and −2 with both endpoint sums restored.

**Assumptions**  Reversal at odds (2,3,10) with finite walks, allowing revisits.

**Prerequisites**  [integral-reversal](#integral-reversal) · [endpoint-split](#endpoint-split)

**Passage**  [728–737](../paper/tensor-cascade-obstructions.tex#L728-L737) · bytes `[35298,35835)`

```tex
An integer state \(s\) at \(012\) can be carried to an integer state
\(t\) at \(210\) by a finite sequence of integral adjacent exchanges
if and only if \(s,t\) have the forms~\eqref{eq:source}--\eqref{eq:target}
with the same integer parameters and
\begin{equation}\label{eq:guards}
                     3\mid(c+b)\qquad\text{or}\qquad 2\mid b .
\end{equation}
For every pair of the displayed forms, regardless of~\eqref{eq:guards},
one can transport \(3s\) and \(-2s\) along fixed three-step routes
to \(3t\) and \(-2t\), respectively.
```

```lean
Obstructions.Physical.numerical_reversal :
∀ (x t : Obstructions.Cascade.Triple),
  (Obstructions.Cascade.Reach (2, 3, 10) x (10, 3, 2) t ↔
      ∃ c b w,
        x = Obstructions.Cascade.source c b w ∧ t = Obstructions.Cascade.target c b w ∧ (3 ∣ c + b ∨ 2 ∣ b)) ∧
    (Obstructions.Cascade.Endpoint x t →
      Obstructions.Cascade.Via102 (Obstructions.Cascade.scale 3 x) (Obstructions.Cascade.scale 3 t) ∧
        Obstructions.Cascade.Via021 (Obstructions.Cascade.scale (-2) x) (Obstructions.Cascade.scale (-2) t) ∧
          Obstructions.Cascade.plus (Obstructions.Cascade.scale 3 x) (Obstructions.Cascade.scale (-2) x) = x ∧
            Obstructions.Cascade.plus (Obstructions.Cascade.scale 3 t) (Obstructions.Cascade.scale (-2) t) = t)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### endpoint-split

For every compatible integral pair at (2,3,10), the fixed words carry 3 and −2 and the two sums recover both endpoints.

**Assumptions**  Compatibility at the displayed numerical odds. No unscaled guard is required.

**Prerequisites**  [integral-reversal](#integral-reversal) · [numerical-pair](#numerical-pair)

**Passage**  [735–737](../paper/tensor-cascade-obstructions.tex#L735-L737) · bytes `[35660,35835)`

```tex
For every pair of the displayed forms, regardless of~\eqref{eq:guards},
one can transport \(3s\) and \(-2s\) along fixed three-step routes
to \(3t\) and \(-2t\), respectively.
```

```lean
Obstructions.Cascade.endpoint_split :
∀ {x t : Obstructions.Cascade.Triple},
  Obstructions.Cascade.Endpoint x t →
    Obstructions.Cascade.Via102 (Obstructions.Cascade.scale 3 x) (Obstructions.Cascade.scale 3 t) ∧
      Obstructions.Cascade.Via021 (Obstructions.Cascade.scale (-2) x) (Obstructions.Cascade.scale (-2) t) ∧
        Obstructions.Cascade.plus (Obstructions.Cascade.scale 3 x) (Obstructions.Cascade.scale (-2) x) = x ∧
          Obstructions.Cascade.plus (Obstructions.Cascade.scale 3 t) (Obstructions.Cascade.scale (-2) t) = t
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### numerical-pair

The compatible integral pairs at odds (2,3,10) are exactly the pairs s(c,b,w),t(c,b,w) with shared integer parameters.

**Assumptions**  Orders (2,3,10) and (10,3,2) and arbitrary integral endpoint triples.

**Prerequisites**  None

**Passage**  [744–749](../paper/tensor-cascade-obstructions.tex#L744-L749) · bytes `[35989,36355)`

```tex
At the two endpoints these are \((X+13Y+30Z,X+10Y,X)\) and
\((X+5Y+6Z,X+2Y,X)\). If the target is \((r,h,w)\), set
\(b=h-w,\ c=r-2h+w\). Then \(X=w,\ Y=b/2,\ Z=(2c-b)/12\),
which gives~\eqref{eq:source} and~\eqref{eq:target}. The same
substitution proves the converse. Thus the parametrization captures
all integral pairs with a common rational state. In particular,
```

```lean
Obstructions.Cascade.endpoint_iff :
∀ (x t : Obstructions.Cascade.Triple),
  Obstructions.Cascade.Endpoint x t ↔
    ∃ c b w, x = Obstructions.Cascade.source c b w ∧ t = Obstructions.Cascade.target c b w
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### inverse-endpoint

For every integral target (r,h,w), compatibility is equivalent to the source being (5r−6h+2w,5h−4w,w).

**Assumptions**  The numerical three-section reversal and integral triples.

**Prerequisites**  [numerical-pair](#numerical-pair)

**Passage**  [745–755](../paper/tensor-cascade-obstructions.tex#L745-L755) · bytes `[36070,36545)`

```tex
If the target is \((r,h,w)\), set
\(b=h-w,\ c=r-2h+w\). Then \(X=w,\ Y=b/2,\ Z=(2c-b)/12\),
which gives~\eqref{eq:source} and~\eqref{eq:target}. The same
substitution proves the converse. Thus the parametrization captures
all integral pairs with a common rational state. In particular,
\[
  P_{012}P_{210}^{-1}
  =\begin{pmatrix}5&-6&2\\0&5&-4\\0&0&1\end{pmatrix}.
\]
Every integral target therefore has an integral source. The obstruction
arises at an intermediate register.
```

```lean
Obstructions.Cascade.target_to_source :
∀ (x : Obstructions.Cascade.Triple) (r h w : ℤ),
  Obstructions.Cascade.Endpoint x (r, h, w) ↔ x = (5 * r - 6 * h + 2 * w, 5 * h - 4 * w, w)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### numerical-first

Some integral first exchange exists exactly when three divides c+b or two divides b.

**Assumptions**  The source is s(c,b,w) for arbitrary integers c,b,w at the specified odds.

**Prerequisites**  [numerical-pair](#numerical-pair)

**Passage**  [757–762](../paper/tensor-cascade-obstructions.tex#L757-L762) · bytes `[36547,36876)`

```tex
There are only two first exchanges. In the first position the new
register is \(w+5b+\frac23(5c-b)\), integral exactly when
\(3\mid(c+b)\). In the second position the new register is
\(w+3b/2\), integral exactly when \(2\mid b\). Every path to the
distinct target must make one of these moves, even if it later revisits
an order.
```

```lean
Obstructions.Cascade.first_iff :
∀ (c b w : ℤ),
  (∃ o x, Obstructions.Cascade.Step (2, 3, 10) (Obstructions.Cascade.source c b w) o x) ↔ 3 ∣ c + b ∨ 2 ∣ b
```

**Axiom dependencies**  propext, Quot.sound

### numerical-upper

The complete upper word connects the parametrized endpoints through integral states exactly when three divides c+b.

**Assumptions**  All integer parameters c,b,w and the stated numerical odds.

**Prerequisites**  [numerical-pair](#numerical-pair)

**Passage**  [764–768](../paper/tensor-cascade-obstructions.tex#L764-L768) · bytes `[36878,37058)`

```tex
For sufficiency, write the physical states with \((w,w,w)\) subtracted.
When \(c+b=3k\) the upper route has intermediate states
\[
  102:\ (b+10k,5b,0),\qquad 120:\ (b+10k,b,0).
\]
```

```lean
Obstructions.Cascade.via102_iff :
∀ (c b w : ℤ),
  Obstructions.Cascade.Via102 (Obstructions.Cascade.source c b w) (Obstructions.Cascade.target c b w) ↔ 3 ∣ c + b
```

**Axiom dependencies**  propext, Quot.sound

### numerical-lower

The complete lower word connects the parametrized endpoints through integral states exactly when two divides b.

**Assumptions**  All integer parameters c,b,w and the stated numerical odds.

**Prerequisites**  [numerical-pair](#numerical-pair)

**Passage**  [769–774](../paper/tensor-cascade-obstructions.tex#L769-L774) · bytes `[37059,37298)`

```tex
When \(b=2k\) the lower route has intermediate states
\[
  021:\ (5c+4b,3k,0),\qquad 201:\ (c+2b,3k,0).
\]
Substitution in~\eqref{eq:swap} verifies the two words, including
their last move to \(210\). Finally multiplication by \(3\) forces
```

```lean
Obstructions.Cascade.via021_iff :
∀ (c b w : ℤ),
  Obstructions.Cascade.Via021 (Obstructions.Cascade.source c b w) (Obstructions.Cascade.target c b w) ↔ 2 ∣ b
```

**Axiom dependencies**  propext, Quot.sound

### obstruction-values

The illustrated chart gives endpoints (9,5,0) and (3,1,0) and extra readings U=23/3 and V=3/2.

**Assumptions**  The specified chart at odds (2,3,10) with c=b=1 and w=0 in the endpoint parametrization.

**Prerequisites**  [six-orders](#six-orders)

**Passage**  [786–791](../paper/tensor-cascade-obstructions.tex#L786-L791) · bytes `[37761,38240)`

```tex
\node[station] (s) at (0,0) {\textbf{012}\\[2pt]\((9,5,0)\)};
\node[station] (u) at (3.4,1.08) {\textbf{102}\\[2pt]\((\textcolor{sea}{23/3},5,0)\)};
\node[station] (v) at (7.55,1.08) {\textbf{120}\\[2pt]\((\textcolor{sea}{23/3},1,0)\)};
\node[station] (l) at (3.4,-1.08) {\textbf{021}\\[2pt]\((9,\textcolor{rust}{3/2},0)\)};
\node[station] (m) at (7.55,-1.08) {\textbf{201}\\[2pt]\((3,\textcolor{rust}{3/2},0)\)};
\node[station] (t) at (10.95,0) {\textbf{210}\\[2pt]\((3,1,0)\)};
```

```lean
Obstructions.Physical.obstruction_values :
Obstructions.Physical.src Obstructions.Physical.obstruction = [9, 5, 0] ∧
  Obstructions.Physical.dst Obstructions.Physical.obstruction = [3, 1, 0] ∧
    Obstructions.Physical.obstruction.U = 23 / 3 ∧ Obstructions.Physical.obstruction.V = 3 / 2
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### numerical-obstruction

The illustrated pair is compatible and obstructed at scale one. The signed words work, and the feasible integer multipliers are exactly multiples of two or three.

**Assumptions**  The displayed integral triples and numerical reversal with arbitrary finite walks.

**Prerequisites**  [numerical-both](#numerical-both) · [sharp-multiples](#sharp-multiples)

**Passage**  [797–800](../paper/tensor-cascade-obstructions.tex#L797-L800) · bytes `[38539,38841)`

```tex
\caption{The two reversal words. The labels show unscaled rational states for \(c=b=1,\ w=0\). The arrows show the two
shortest words. An integer execution fails at its first step in either
direction. Multiplying the upper states by \(3\) and the lower states
by \(-2\) makes both executions integral.}
```

```lean
Obstructions.Physical.sharp_example :
have x := (9, 5, 0);
have t := (3, 1, 0);
Obstructions.Cascade.Endpoint x t ∧
  ¬Obstructions.Cascade.Reach (2, 3, 10) x (10, 3, 2) t ∧
    Obstructions.Cascade.Via102 (Obstructions.Cascade.scale 3 x) (Obstructions.Cascade.scale 3 t) ∧
      Obstructions.Cascade.Via021 (Obstructions.Cascade.scale (-2) x) (Obstructions.Cascade.scale (-2) t) ∧
        Obstructions.Cascade.plus (Obstructions.Cascade.scale 3 x) (Obstructions.Cascade.scale (-2) x) = x ∧
          Obstructions.Cascade.plus (Obstructions.Cascade.scale 3 t) (Obstructions.Cascade.scale (-2) t) = t ∧
            ∀ (k : ℤ),
              Obstructions.Cascade.Reach (2, 3, 10) (Obstructions.Cascade.scale k x) (10, 3, 2)
                  (Obstructions.Cascade.scale k t) ↔
                3 ∣ k ∨ 2 ∣ k
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### obstruction-supports

At the illustrated odds the upper word passes exactly primes other than three and the lower exactly primes other than two, for the fixed witness and for uniform testing.

**Assumptions**  A prime and either the specified pair or the whole compatible endpoint group.

**Prerequisites**  [obstruction-values](#obstruction-values) · [uniform-reversal](#uniform-reversal)

**Passage**  [804–806](../paper/tensor-cascade-obstructions.tex#L804-L806) · bytes `[38872,39013)`

```tex
Figure~\ref{fig:hex} gives a state for which both congruences fail.
At \(p=3\) take the lower route. At every other prime take the upper
one.
```

```lean
Obstructions.Physical.obstruction_supports :
∀ (q : ℕ),
  Obstructions.Scalar.Prime q →
    ∀ (s : Obstructions.Physical.Scope),
      ((∀ (e : Obstructions.Reversal.Chart),
            Obstructions.Physical.pairs Obstructions.Physical.obstruction s e →
              Obstructions.Physical.Runs e (Obstructions.Descent.Local q) Obstructions.Physical.up) ↔
          q ≠ 3) ∧
        ((∀ (e : Obstructions.Reversal.Chart),
            Obstructions.Physical.pairs Obstructions.Physical.obstruction s e →
              Obstructions.Physical.Runs e (Obstructions.Descent.Local q) Obstructions.Physical.down) ↔
          q ≠ 2)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### sharp-multiples

The multiple k of (9,5,0) reaches k times (3,1,0) exactly for multiples of two or three.

**Assumptions**  Any integer k, with arbitrary finite walks at odds (2,3,10).

**Prerequisites**  [integral-reversal](#integral-reversal)

**Passage**  [806–807](../paper/tensor-cascade-obstructions.tex#L806-L807) · bytes `[39014,39123)`

```tex
For any integer \(k\), the state \(k(9,5,0)\) can reach
\(k(3,1,0)\) exactly when \(2\mid k\) or \(3\mid k\).
```

```lean
Obstructions.Cascade.scalar_reach_iff :
∀ (k : ℤ),
  Obstructions.Cascade.Reach (2, 3, 10) (Obstructions.Cascade.scale k (9, 5, 0)) (10, 3, 2)
      (Obstructions.Cascade.scale k (3, 1, 0)) ↔
    3 ∣ k ∨ 2 ∣ k
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### two-active

Exactly two active branches are necessary and sufficient on the displayed pair and uniformly at those odds.

**Assumptions**  Finite plans of total one, including repeated words and zero terms, in either testing scope.

**Prerequisites**  [sharp-multiples](#sharp-multiples) · [endpoint-split](#endpoint-split)

**Passage**  [808–810](../paper/tensor-cascade-obstructions.tex#L808-L810) · bytes `[39124,39336)`

```tex
The endpoint pair in the figure therefore requires two active branches
for a scalar split. The same lower bound applies to any split required
to work on the whole endpoint group. Theorem~\ref{thm:hex} attains it.
```

```lean
Obstructions.Physical.minimum_two :
∀ (s : Obstructions.Physical.Scope),
  Obstructions.Physical.Split Obstructions.Physical.obstruction s
      [(Obstructions.Physical.up, 3), (Obstructions.Physical.down, -2)] ∧
    (Obstructions.Physical.active [(Obstructions.Physical.up, 3), (Obstructions.Physical.down, -2)]).length = 2 ∧
      ∀ (plan : List (Obstructions.Physical.Word × ℤ)),
        Obstructions.Physical.Split Obstructions.Physical.obstruction s plan →
          2 ≤ (Obstructions.Physical.active plan).length
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### nested-endpoints

Every nested derivation in the parity graph satisfies both endpoint guards.

**Assumptions**  A derivation built from stays, admissible edges, serial composition and parallel addition.

**Prerequisites**  None

**Passage**  [819–823](../paper/tensor-cascade-obstructions.tex#L819-L823) · bytes `[39759,40129)`

```tex
by carrying zero along any available path. A \emph{nested split} permits recombination
at intermediate vertices. Formally, a derivation can stay at a vertex on
its grid, traverse an edge on both incident grids, compose serially on
the same common state, or add two derivations with the same endpoints.
These rules preserve membership in both endpoint grids by induction.
```

```lean
Obstructions.Parity.Nested.endpoints :
∀ {u v : Obstructions.Parity.Vertex} {x : Obstructions.Parity.Point},
  Obstructions.Parity.Nested u v x → Obstructions.Parity.Grid u x ∧ Obstructions.Parity.Grid v x
```

**Axiom dependencies**  propext, Quot.sound

### parity-guard

The discrete grid guard at each of the five vertices is equivalent to the rational chart image having an integral physical representative.

**Assumptions**  An arbitrary integral common point and one of the displayed charts.

**Prerequisites**  None

**Passage**  [831–837](../paper/tensor-cascade-obstructions.tex#L831-L837) · bytes `[40357,40604)`

```tex
Vertex & Physical state & Guard on an integral common state\\
\midrule
\(s\) & \((a,b)\) & always\\
\(l\) & \((a/2,b)\) & \(a\) even\\
\(r\) & \((a,b/2)\) & \(b\) even\\
\(m\) & \((b,a)\) & always\\
\(t\) & \((a,(b-a)/2)\) & \(a\equiv b\pmod 2\)\\
```

```lean
Obstructions.Parity.physical_guard :
∀ (v : Obstructions.Parity.Vertex) (x : Obstructions.Parity.Point),
  Obstructions.Parity.Grid v x ↔
    ∃ z, Obstructions.Parity.forward v (Obstructions.Parity.liftPoint x) = Obstructions.Parity.liftPoint z
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### parity-inverse

Each displayed rational coordinate chart and its inverse compose to the identity in both orders.

**Assumptions**  Any rational point and any of the five vertices.

**Prerequisites**  None

**Passage**  [841–845](../paper/tensor-cascade-obstructions.tex#L841-L845) · bytes `[40644,40982)`

```tex
These charts can describe equivalent initialized linear systems. For
example, give the common state the tick \(w^+=Aw+u\) and output
\(y=w+u\), with two-component input \(u\). In chart \(P\) the physical
update is \(z^+=PAP^{-1}z+Pu\) and the output is \(P^{-1}z+u\).
Substitution verifies equivalence, and the output determines the state
```

```lean
Obstructions.Parity.chart_inverse :
∀ (v : Obstructions.Parity.Vertex) (x : Obstructions.Parity.RPoint),
  Obstructions.Parity.back v (Obstructions.Parity.forward v x) = x ∧
    Obstructions.Parity.forward v (Obstructions.Parity.back v x) = x
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### initialized-charts

The displayed physical update conjugates the driven swap, the output equals common state plus input, and that output uniquely determines the physical state at fixed input.

**Assumptions**  Any vertex, rational starting point and two-component rational input.

**Prerequisites**  [parity-inverse](#parity-inverse)

**Passage**  [841–846](../paper/tensor-cascade-obstructions.tex#L841-L846) · bytes `[40644,41046)`

```tex
These charts can describe equivalent initialized linear systems. For
example, give the common state the tick \(w^+=Aw+u\) and output
\(y=w+u\), with two-component input \(u\). In chart \(P\) the physical
update is \(z^+=PAP^{-1}z+Pu\) and the output is \(P^{-1}z+u\).
Substitution verifies equivalence, and the output determines the state
at each fixed input. The graph supplies the available rewrites.
```

```lean
Obstructions.Parity.initialized_charts :
∀ (v : Obstructions.Parity.Vertex) (w u : Obstructions.Parity.RPoint),
  Obstructions.Parity.update v (Obstructions.Parity.forward v w) u =
      Obstructions.Parity.forward v (Obstructions.Parity.radd (w.2, w.1) u) ∧
    Obstructions.Parity.observed v (Obstructions.Parity.forward v w) u = Obstructions.Parity.radd w u ∧
      ∀ (z z' : Obstructions.Parity.RPoint),
        Obstructions.Parity.observed v z u = Obstructions.Parity.observed v z' u → z = z'
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### parity-stream

Any two charts initialized from the same common state give identical output streams for each rational input stream.

**Assumptions**  Any two of the five vertices with the displayed driven updates.

**Prerequisites**  [initialized-charts](#initialized-charts)

**Passage**  [841–846](../paper/tensor-cascade-obstructions.tex#L841-L846) · bytes `[40644,41046)`

```tex
These charts can describe equivalent initialized linear systems. For
example, give the common state the tick \(w^+=Aw+u\) and output
\(y=w+u\), with two-component input \(u\). In chart \(P\) the physical
update is \(z^+=PAP^{-1}z+Pu\) and the output is \(P^{-1}z+u\).
Substitution verifies equivalence, and the output determines the state
at each fixed input. The graph supplies the available rewrites.
```

```lean
Obstructions.Parity.same_stream :
∀ (v v' : Obstructions.Parity.Vertex) (w : Obstructions.Parity.RPoint) (u : ℕ → Obstructions.Parity.RPoint),
  Obstructions.Parity.stream v (Obstructions.Parity.forward v w) u =
    Obstructions.Parity.stream v' (Obstructions.Parity.forward v' w) u
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### parity-scalar

An integral point admits a scalar unit split to the merge exactly when it has a single path.

**Assumptions**  The two parity guards and signed integer multiples of the same point.

**Prerequisites**  None

**Passage**  [849–851](../paper/tensor-cascade-obstructions.tex#L849-L851) · bytes `[41105,41258)`

```tex
From \(s\) to \(m\), a scalar split of total one exists for a given
state exactly when a single path exists, namely when at least one
coordinate is even.
```

```lean
Obstructions.Parity.scalar_split_iff :
∀ (x : Obstructions.Parity.Point),
  Obstructions.Parity.ScalarSplit x ↔
    Obstructions.Parity.Path Obstructions.Parity.Vertex.source Obstructions.Parity.Vertex.merge x
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### parity-single

A single integral route from the source to the merge exists exactly when at least one coordinate is even.

**Assumptions**  Any integral common point in the parity diamond.

**Prerequisites**  [parity-guard](#parity-guard)

**Passage**  [849–851](../paper/tensor-cascade-obstructions.tex#L849-L851) · bytes `[41105,41308)`

```tex
From \(s\) to \(m\), a scalar split of total one exists for a given
state exactly when a single path exists, namely when at least one
coordinate is even. A fixed integer-linear flat split works for every
```

```lean
Obstructions.Parity.single_join_iff :
∀ (x : Obstructions.Parity.Point),
  Obstructions.Parity.Path Obstructions.Parity.Vertex.source Obstructions.Parity.Vertex.merge x ↔
    Obstructions.Parity.Even x.1 ∨ Obstructions.Parity.Even x.2
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### parity-all

Scalar feasibility to the merge is the even-coordinate disjunction, flat feasibility there is universal, and the sink tests are both-even for flat and equal-parity for nested transport. The physical result and swap limitation hold together.

**Assumptions**  Integral common states and the specified parity graph. The advancing-clock condition concerns maps defined on the entire integer lattice.

**Prerequisites**  [parity-scalar](#parity-scalar) · [parity-single](#parity-single) · [parity-flat-merge](#parity-flat-merge) · [flat-domain](#flat-domain) · [nested-domain](#nested-domain) · [parity-execution](#parity-execution) · [swap-clock](#swap-clock)

**Passage**  [849–856](../paper/tensor-cascade-obstructions.tex#L849-L856) · bytes `[41105,41468)`

```tex
From \(s\) to \(m\), a scalar split of total one exists for a given
state exactly when a single path exists, namely when at least one
coordinate is even. A fixed integer-linear flat split works for every
state. From \(s\) to \(t\), the flat and nested domains are respectively
\[
        2\Z^2\qquad\text{and}\qquad
        K=\{(a,b)\in\Z^2:a\equiv b\pmod 2\}.
\]
```

```lean
Obstructions.Parity.separation :
∀ (x : Obstructions.Parity.Point),
  (Obstructions.Parity.ScalarSplit x ↔ Obstructions.Parity.Even x.1 ∨ Obstructions.Parity.Even x.2) ∧
    Obstructions.Parity.Flat Obstructions.Parity.Vertex.source Obstructions.Parity.Vertex.merge x ∧
      (Obstructions.Parity.Flat Obstructions.Parity.Vertex.source Obstructions.Parity.Vertex.sink x ↔
          Obstructions.Parity.BothEven x) ∧
        (Obstructions.Parity.Nested Obstructions.Parity.Vertex.source Obstructions.Parity.Vertex.sink x ↔
            Obstructions.Parity.K x) ∧
          (∀ (w : Obstructions.Parity.Point),
              Obstructions.Parity.Execute x w ↔ Obstructions.Parity.K x ∧ w = (x.1, (x.2 - x.1) / 2)) ∧
            ∀ (f g : Obstructions.Parity.Point → Obstructions.Parity.Point),
              Obstructions.Parity.Split f g →
                ¬∀ (w : Obstructions.Parity.Point), f (Obstructions.Parity.swap w) = Obstructions.Parity.swap (f w)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### flat-domain

The domain of flat transport to the sink is exactly the pairs with both coordinates even.

**Assumptions**  Nonempty finite sums of parts travelling on whole paths in the parity graph.

**Prerequisites**  None

**Passage**  [852–856](../paper/tensor-cascade-obstructions.tex#L852-L856) · bytes `[41316,41468)`

```tex
From \(s\) to \(t\), the flat and nested domains are respectively
\[
        2\Z^2\qquad\text{and}\qquad
        K=\{(a,b)\in\Z^2:a\equiv b\pmod 2\}.
\]
```

```lean
Obstructions.Parity.flat_sink_iff :
∀ (x : Obstructions.Parity.Point),
  Obstructions.Parity.Flat Obstructions.Parity.Vertex.source Obstructions.Parity.Vertex.sink x ↔
    Obstructions.Parity.BothEven x
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### coordinate-split

The coordinate projections onto the two axes give a fixed integer-linear split through the two branches for every integral point.

**Assumptions**  The left guard requires even first coordinate and the right guard even second coordinate.

**Prerequisites**  None

**Passage**  [862–864](../paper/tensor-cascade-obstructions.tex#L862-L864) · bytes `[41709,41885)`

```tex
For a flat split to \(m\) put \((0,b)\) on the left and \((a,0)\)
on the right. Their physical states at \(m\) are \((b,0)\) and \((0,a)\).
Their sum is the required \((b,a)\).
```

```lean
Obstructions.Parity.coordinate_split :
Obstructions.Parity.Linear Obstructions.Parity.leftPart ∧
  Obstructions.Parity.Linear Obstructions.Parity.rightPart ∧
    Obstructions.Parity.Split Obstructions.Parity.leftPart Obstructions.Parity.rightPart
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### parity-flat-merge

Every integral point admits a flat decomposition into parts reaching the merge.

**Assumptions**  The two branch guards and addition at the merge.

**Prerequisites**  [coordinate-split](#coordinate-split)

**Passage**  [862–864](../paper/tensor-cascade-obstructions.tex#L862-L864) · bytes `[41709,41885)`

```tex
For a flat split to \(m\) put \((0,b)\) on the left and \((a,0)\)
on the right. Their physical states at \(m\) are \((b,0)\) and \((0,a)\).
Their sum is the required \((b,a)\).
```

```lean
Obstructions.Parity.flat_join :
∀ (x : Obstructions.Parity.Point),
  Obstructions.Parity.Flat Obstructions.Parity.Vertex.source Obstructions.Parity.Vertex.merge x
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### parity-single-sink

A single complete path to the sink exists exactly when both coordinates are even.

**Assumptions**  The parity diamond with its final edge and an integral common point.

**Prerequisites**  [parity-single](#parity-single)

**Passage**  [866–869](../paper/tensor-cascade-obstructions.tex#L866-L869) · bytes `[41887,42174)`

```tex
If every part must reach \(t\) separately, each part has at least one
even coordinate and equal parities. Both coordinates are therefore even.
This persists under any finite sum. Conversely a pair of even coordinates
passes either complete path. For a nested split recombine at \(m\) and
```

```lean
Obstructions.Parity.single_sink_iff :
∀ (x : Obstructions.Parity.Point),
  Obstructions.Parity.Path Obstructions.Parity.Vertex.source Obstructions.Parity.Vertex.sink x ↔
    Obstructions.Parity.BothEven x
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### parity-execution

The specified two-branch execution with one final edge succeeds with output z exactly when a,b have equal parity and z=(a,(b−a)/2).

**Assumptions**  Any integral input (a,b) and proposed physical output z.

**Prerequisites**  [coordinate-split](#coordinate-split) · [parity-guard](#parity-guard)

**Passage**  [869–871](../paper/tensor-cascade-obstructions.tex#L869-L871) · bytes `[42133,42275)`

```tex
For a nested split recombine at \(m\) and
apply the last edge once. It succeeds on every state in \(K\), with
physical result \((a,(b-a)/2)\).
```

```lean
Obstructions.Parity.execution_iff :
∀ (x w : Obstructions.Parity.Point),
  Obstructions.Parity.Execute x w ↔ Obstructions.Parity.K x ∧ w = (x.1, (x.2 - x.1) / 2)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### nested-execution

An integral input admits a nested derivation to the sink exactly when the explicit two-branch execution can produce an output.

**Assumptions**  The parity graph with recombination at the merge and the final sink guard.

**Prerequisites**  [parity-execution](#parity-execution) · [nested-domain](#nested-domain)

**Passage**  [869–872](../paper/tensor-cascade-obstructions.tex#L869-L872) · bytes `[42104,42322)`

```tex
passes either complete path. For a nested split recombine at \(m\) and
apply the last edge once. It succeeds on every state in \(K\), with
physical result \((a,(b-a)/2)\). The endpoint guard excludes every other
state.
```

```lean
Obstructions.Parity.nested_iff_execute :
∀ (x : Obstructions.Parity.Point),
  Obstructions.Parity.Nested Obstructions.Parity.Vertex.source Obstructions.Parity.Vertex.sink x ↔
    ∃ w, Obstructions.Parity.Execute x w
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### nested-domain

The nested domain at the sink consists exactly of integral points with equal parities.

**Assumptions**  The parity graph allows serial composition and addition at common endpoints.

**Prerequisites**  [coordinate-split](#coordinate-split)

**Passage**  [869–872](../paper/tensor-cascade-obstructions.tex#L869-L872) · bytes `[42133,42322)`

```tex
For a nested split recombine at \(m\) and
apply the last edge once. It succeeds on every state in \(K\), with
physical result \((a,(b-a)/2)\). The endpoint guard excludes every other
state.
```

```lean
Obstructions.Parity.nested_sink_iff :
∀ (x : Obstructions.Parity.Point),
  Obstructions.Parity.Nested Obstructions.Parity.Vertex.source Obstructions.Parity.Vertex.sink x ↔
    Obstructions.Parity.K x
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### parity-separation

The flat sink domain is strictly contained in the nested one, with witness (1,1).

**Assumptions**  Use the specified five-vertex graph and its guards.

**Prerequisites**  [flat-domain](#flat-domain) · [nested-domain](#nested-domain)

**Passage**  [875–880](../paper/tensor-cascade-obstructions.tex#L875-L880) · bytes `[42336,42517)`

```tex
In subgroup notation, set \(L=2\Z\times\Z,\ R=\Z\times2\Z\).
The state \((1,1)\) witnesses the strict inclusion
\[
 (L\cap K)+(R\cap K)=2\Z^2
       \ \subsetneq\ (L+R)\cap K=K .
\]
```

```lean
Obstructions.Parity.strict_separation :
(∀ (x : Obstructions.Parity.Point),
    Obstructions.Parity.Flat Obstructions.Parity.Vertex.source Obstructions.Parity.Vertex.sink x →
      Obstructions.Parity.Nested Obstructions.Parity.Vertex.source Obstructions.Parity.Vertex.sink x) ∧
  Obstructions.Parity.Nested Obstructions.Parity.Vertex.source Obstructions.Parity.Vertex.sink (1, 1) ∧
    ¬Obstructions.Parity.Flat Obstructions.Parity.Vertex.source Obstructions.Parity.Vertex.sink (1, 1)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### parity-identity

The sum of the two intersections equals the even lattice. Intersecting after summation gives the equal-parity lattice, with (1,1) distinguishing them.

**Assumptions**  L and R impose the respective first and second evenness guards, and K requires equal parities.

**Prerequisites**  [coordinate-split](#coordinate-split) · [parity-guard](#parity-guard)

**Passage**  [875–880](../paper/tensor-cascade-obstructions.tex#L875-L880) · bytes `[42336,42517)`

```tex
In subgroup notation, set \(L=2\Z\times\Z,\ R=\Z\times2\Z\).
The state \((1,1)\) witnesses the strict inclusion
\[
 (L\cap K)+(R\cap K)=2\Z^2
       \ \subsetneq\ (L+R)\cap K=K .
\]
```

```lean
Obstructions.Parity.parity_identity :
∀ (x : Obstructions.Parity.Point),
  (Obstructions.Parity.groupSum
        (fun y => Obstructions.Parity.Grid Obstructions.Parity.Vertex.left y ∧ Obstructions.Parity.K y)
        (fun y => Obstructions.Parity.Grid Obstructions.Parity.Vertex.right y ∧ Obstructions.Parity.K y) x ↔
      Obstructions.Parity.BothEven x) ∧
    (Obstructions.Parity.groupSum (Obstructions.Parity.Grid Obstructions.Parity.Vertex.left)
            (Obstructions.Parity.Grid Obstructions.Parity.Vertex.right) x ∧
          Obstructions.Parity.K x ↔
        Obstructions.Parity.K x) ∧
      Obstructions.Parity.K (1, 1) ∧ ¬Obstructions.Parity.BothEven (1, 1)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### swap-clock

Even nonlinear splitting maps obeying both guards and the sum identity cannot make the first branch commute with the swap everywhere.

**Assumptions**  Both component maps are defined on every integral pair.

**Prerequisites**  None

**Passage**  [888–894](../paper/tensor-cascade-obstructions.tex#L888-L894) · bytes `[42914,43353)`

```tex
A split compatible with an advancing clock would require extra
identities. Even with zero input, suppose maps \(f,g\) always satisfy
\(f(w)\in L,\ g(w)\in R,\ f(w)+g(w)=w\) and \(f(Aw)=Af(w)\).
At \(w=(1,1)\) the value \(f(w)\) would be swap-fixed and its first
coordinate even. Its second coordinate would then be even, as would
the second coordinate of \(g(w)\). This contradicts their sum.
The obstruction holds even for nonlinear maps.
```

```lean
Obstructions.Parity.no_swap_split :
∀ {f g : Obstructions.Parity.Point → Obstructions.Parity.Point},
  Obstructions.Parity.Split f g →
    ¬∀ (x : Obstructions.Parity.Point), f (Obstructions.Parity.swap x) = Obstructions.Parity.swap (f x)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### physical-joint

Existence of one guarded physical reversal itinerary for all requested pairs and primes is equivalent to existence of a route through orders satisfying the simultaneous suffix tests.

**Assumptions**  A family of positive three-section charts with integral endpoints and a set of primes. Repeated orders are permitted.

**Prerequisites**  [six-orders](#six-orders) · [adjacent-rows](#adjacent-rows)

**Passage**  [904–910](../paper/tensor-cascade-obstructions.tex#L904-L910) · bytes `[43779,44171)`

```tex
Fix a finite set \(P\) of primes. For three labelled sections with
positive rational odds and reversal \(012\to210\) call
\(S\subseteq P\) feasible if a single walk keeps all registers
\(p\)-integral for every \(p\in S\). Require this either for one
compatible integral endpoint pair or uniformly for every such pair.
In the uniform case the walk is chosen before both the prime and the
pair.
```

```lean
Obstructions.Physical.joint_iff :
∀ {pairs : Obstructions.Reversal.Chart → Prop},
  (∀ (d : Obstructions.Reversal.Chart), pairs d → Obstructions.Physical.Positive d) →
    (∀ (d : Obstructions.Reversal.Chart), pairs d → d.Endpoints) →
      ∀ {ps : ℕ → Prop},
        (∀ (p : ℕ), ps p → Obstructions.Scalar.Prime p) →
          (Obstructions.Physical.Admits pairs ps ↔
            ∃ k, Obstructions.Sorting.Route (Obstructions.TwoFaces.passes pairs ps) [0, 1, 2] [2, 1, 0] k)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### physical-classification

The realizable feasible families are exactly unions of the two power sets of a cover, separately for fixed-pair and all-pairs testing.

**Assumptions**  A finite set of distinct test primes and reversal of three positive rational sections. One itinerary precedes the state and prime tests.

**Prerequisites**  [physical-converse](#physical-converse) · [physical-supports](#physical-supports)

**Passage**  [904–913](../paper/tensor-cascade-obstructions.tex#L904-L913) · bytes `[43779,44303)`

```tex
Fix a finite set \(P\) of primes. For three labelled sections with
positive rational odds and reversal \(012\to210\) call
\(S\subseteq P\) feasible if a single walk keeps all registers
\(p\)-integral for every \(p\in S\). Require this either for one
compatible integral endpoint pair or uniformly for every such pair.
In the uniform case the walk is chosen before both the prime and the
pair. In either interpretation the possible families are precisely
\[
              2^F\cup 2^G,\qquad F,G\subseteq P,\quad F\cup G=P.
\]
```

```lean
Obstructions.Physical.two_faces_iff :
∀ {α : Type} {p : α → ℕ} (labels : List α),
  (∀ (i : α), i ∈ labels) →
    (∀ (i : α), Obstructions.Scalar.Prime (p i)) →
      (∀ (i j : α), p i = p j → i = j) →
        ∀ (s : Obstructions.Physical.Scope) (family : (α → Prop) → Prop),
          (∃ d,
              Obstructions.Physical.Positive d ∧
                d.Endpoints ∧ ∀ (S : α → Prop), family S ↔ Obstructions.Physical.Feasible d p s S) ↔
            ∃ F G,
              (∀ (i : α), F i ∨ G i) ∧
                ∀ (S : α → Prop), family S ↔ Obstructions.Link.Sub S F ∨ Obstructions.Link.Sub S G
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### physical-converse

Each prescribed cover occurs as the two exact word supports for one integral pair and simultaneously for the full endpoint group with the same odds.

**Assumptions**  Finite injectively labelled primes and any two sets covering them, including empty and coincident supports.

**Prerequisites**  [prime-labels](#prime-labels) · [exact-word-supports](#exact-word-supports) · [joint-first](#joint-first) · [sharp-weights](#sharp-weights)

**Passage**  [914–915](../paper/tensor-cascade-obstructions.tex#L914-L915) · bytes `[44304,44433)`

```tex
For every prescribed cover \(F,G\) the same odds and a single pair
attain the specified supports both individually and uniformly.
```

```lean
Obstructions.Physical.realize :
∀ {α : Type} {p : α → ℕ} (labels : List α),
  (∀ (i : α), i ∈ labels) →
    (∀ (i : α), Obstructions.Scalar.Prime (p i)) →
      (∀ (i j : α), p i = p j → i = j) →
        ∀ (F G : α → Prop),
          (∀ (i : α), F i ∨ G i) →
            ∃ d,
              Obstructions.Physical.Positive d ∧
                d.Endpoints ∧
                  ∀ (s : Obstructions.Physical.Scope),
                    Obstructions.Physical.Support d p s Obstructions.Physical.up = F ∧
                      Obstructions.Physical.Support d p s Obstructions.Physical.down = G ∧
                        ∀ (S : α → Prop),
                          Obstructions.Physical.Feasible d p s S ↔
                            Obstructions.Link.Sub S F ∨ Obstructions.Link.Sub S G
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### word-support-test

At each labelled prime the upper and lower supports are exactly the tests on U and V respectively over all pairs in scope.

**Assumptions**  Positive rational odds, compatible integral endpoints and either fixed or uniform testing.

**Prerequisites**  [upper-reading](#upper-reading) · [lower-reading](#lower-reading)

**Passage**  [918–921](../paper/tensor-cascade-obstructions.tex#L918-L921) · bytes `[44466,44786)`

```tex
Let \(F\) be the primes at which the upper word's additional reading \(U\) is integral for the required pairs. Define
\(G\) likewise using \(V\). The first exchange of any walk tests
\(U\) or \(V\). The corresponding shortest word requires only that one
extra reading. Thus the feasible sets are exactly \(2^F\cup 2^G\),
```

```lean
Obstructions.Physical.supports_iff :
∀ {α : Type} {d : Obstructions.Reversal.Chart} {p : α → ℕ},
  Obstructions.Physical.Positive d →
    d.Endpoints →
      (∀ (i : α), Obstructions.Scalar.Prime (p i)) →
        ∀ (s : Obstructions.Physical.Scope) (i : α),
          (Obstructions.Physical.Support d p s Obstructions.Physical.up i ↔
              ∀ (e : Obstructions.Reversal.Chart),
                Obstructions.Physical.pairs d s e → Obstructions.Descent.Local (p i) e.U) ∧
            (Obstructions.Physical.Support d p s Obstructions.Physical.down i ↔
              ∀ (e : Obstructions.Reversal.Chart),
                Obstructions.Physical.pairs d s e → Obstructions.Descent.Local (p i) e.V)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### joint-first

One physical itinerary serves all requested pairs and primes precisely when U passes for all of them or V passes for all of them.

**Assumptions**  Every chart in the family has positive odds and integral endpoints. All requested tests are prime tests.

**Prerequisites**  [upper-reading](#upper-reading) · [lower-reading](#lower-reading) · [first-orders](#first-orders)

**Passage**  [918–922](../paper/tensor-cascade-obstructions.tex#L918-L922) · bytes `[44466,44859)`

```tex
Let \(F\) be the primes at which the upper word's additional reading \(U\) is integral for the required pairs. Define
\(G\) likewise using \(V\). The first exchange of any walk tests
\(U\) or \(V\). The corresponding shortest word requires only that one
extra reading. Thus the feasible sets are exactly \(2^F\cup 2^G\),
including when detours are allowed. By~\eqref{eq:cross}, a prime outside
```

```lean
Obstructions.Physical.admits_iff :
∀ {pairs : Obstructions.Reversal.Chart → Prop},
  (∀ (d : Obstructions.Reversal.Chart), pairs d → Obstructions.Physical.Positive d) →
    (∀ (d : Obstructions.Reversal.Chart), pairs d → d.Endpoints) →
      ∀ {ps : ℕ → Prop},
        (∀ (p : ℕ), ps p → Obstructions.Scalar.Prime p) →
          (Obstructions.Physical.Admits pairs ps ↔
            (∀ (d : Obstructions.Reversal.Chart), pairs d → Obstructions.Physical.Tests ps d.U) ∨
              ∀ (d : Obstructions.Reversal.Chart), pairs d → Obstructions.Physical.Tests ps d.V)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### physical-supports

For any fixed odds and compatible pair the two shortest word supports cover all test labels and their downward closures give all feasible sets in either scope.

**Assumptions**  One common itinerary for all requested prime tests and pairs in scope. Detours allowed.

**Prerequisites**  [word-weights](#word-weights) · [physical-joint](#physical-joint) · [joint-first](#joint-first) · [word-support-test](#word-support-test) · [word-denominators](#word-denominators)

**Passage**  [918–924](../paper/tensor-cascade-obstructions.tex#L918-L924) · bytes `[44466,44950)`

```tex
Let \(F\) be the primes at which the upper word's additional reading \(U\) is integral for the required pairs. Define
\(G\) likewise using \(V\). The first exchange of any walk tests
\(U\) or \(V\). The corresponding shortest word requires only that one
extra reading. Thus the feasible sets are exactly \(2^F\cup 2^G\),
including when detours are allowed. By~\eqref{eq:cross}, a prime outside
\(F\) divides \(B\), and one outside \(G\) divides \(A\). Coprimality
gives \(F\cup G=P\).
```

```lean
Obstructions.Physical.classification :
∀ {α : Type} {d : Obstructions.Reversal.Chart} {p : α → ℕ},
  Obstructions.Physical.Positive d →
    d.Endpoints →
      (∀ (i : α), Obstructions.Scalar.Prime (p i)) →
        ∀ (s : Obstructions.Physical.Scope),
          (∀ (i : α),
              Obstructions.Physical.Support d p s Obstructions.Physical.up i ∨
                Obstructions.Physical.Support d p s Obstructions.Physical.down i) ∧
            ∀ (S : α → Prop),
              Obstructions.Physical.Feasible d p s S ↔
                Obstructions.Link.Sub S (Obstructions.Physical.Support d p s Obstructions.Physical.up) ∨
                  Obstructions.Link.Sub S (Obstructions.Physical.Support d p s Obstructions.Physical.down)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### witness-readings

The displayed witness has integral endpoints and its additional readings have reduced denominators exactly B and A.

**Assumptions**  Positive coprime integers A,B and the stated choice of odds and rational column.

**Prerequisites**  [cross-identities](#cross-identities)

**Passage**  [934–944](../paper/tensor-cascade-obstructions.tex#L934-L944) · bytes `[45172,45453)`

```tex
(a,b,c)=(A,B,kA),\qquad
 (X,Y,Z)=\left(0,\frac1A,\frac{1/B-1/A}{A}\right).
\]
Substitution into the suffix rows gives
\[
 \begin{aligned}
 s&=(2k-B^2,k,0), & t&=(2,1,0),\\
 U&=1+A^2+\frac AB, & V&=\frac BA.
 \end{aligned}
\]
The reduced denominators of \(U,V\) are exactly \(B,A\).
```

```lean
Obstructions.Physical.witness_denominators :
∀ {A B : ℕ},
  0 < A →
    0 < B →
      A.Coprime B →
        have d := Obstructions.TwoFaces.witness A B;
        d.Endpoints ∧ d.U.den = B ∧ d.V.den = A
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### word-denominators

The reduced denominators of U and V divide B and A respectively for every compatible pair.

**Assumptions**  Positive odds, integral endpoints and natural A,B satisfying aB=bA.

**Prerequisites**  [cross-identities](#cross-identities)

**Passage**  [944–947](../paper/tensor-cascade-obstructions.tex#L944-L947) · bytes `[45397,45662)`

```tex
The reduced denominators of \(U,V\) are exactly \(B,A\).
For any other compatible pair, equation~\eqref{eq:cross} shows that
the two denominators divide \(B,A\), respectively. Thus the displayed
pair already imposes every restriction required for uniform transport.
```

```lean
Obstructions.Physical.denominators_dvd :
∀ {A B : ℕ} {d : Obstructions.Reversal.Chart},
  Obstructions.Physical.Positive d → d.a * ↑B = d.b * ↑A → d.Endpoints → d.U.den ∣ B ∧ d.V.den ∣ A
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### exact-word-supports

When the two additional readings have the exact denominators B,A, the upper word passes precisely primes missing B and the lower precisely primes missing A, in both scopes.

**Assumptions**  A positive chart with compatible integral endpoints, aB=bA, and reduced denominators B,A for U,V.

**Prerequisites**  [witness-readings](#witness-readings) · [word-denominators](#word-denominators)

**Passage**  [944–947](../paper/tensor-cascade-obstructions.tex#L944-L947) · bytes `[45397,45662)`

```tex
The reduced denominators of \(U,V\) are exactly \(B,A\).
For any other compatible pair, equation~\eqref{eq:cross} shows that
the two denominators divide \(B,A\), respectively. Thus the displayed
pair already imposes every restriction required for uniform transport.
```

```lean
Obstructions.Physical.exact_local_words :
∀ {d : Obstructions.Reversal.Chart} {A B : ℕ},
  Obstructions.Physical.Positive d →
    d.Endpoints →
      d.a * ↑B = d.b * ↑A →
        d.U.den = B →
          d.V.den = A →
            ∀ {q : ℕ},
              Obstructions.Scalar.Prime q →
                ∀ (s : Obstructions.Physical.Scope),
                  ((∀ (e : Obstructions.Reversal.Chart),
                        Obstructions.Physical.pairs d s e →
                          Obstructions.Physical.Runs e (Obstructions.Descent.Local q) Obstructions.Physical.up) ↔
                      ¬q ∣ B) ∧
                    ((∀ (e : Obstructions.Reversal.Chart),
                        Obstructions.Physical.pairs d s e →
                          Obstructions.Physical.Runs e (Obstructions.Descent.Local q) Obstructions.Physical.down) ↔
                      ¬q ∣ A)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### sharp-weights

For every positive coprime A,B the witness realizes first odds ratio A/B and requires precisely multiples of B above and A below. Even arbitrary detours accept only their union.

**Assumptions**  The constructed odds and endpoint pair, with any signed integer multiplier.

**Prerequisites**  [witness-readings](#witness-readings) · [word-weights](#word-weights)

**Passage**  [944–951](../paper/tensor-cascade-obstructions.tex#L944-L951) · bytes `[45397,45942)`

```tex
The reduced denominators of \(U,V\) are exactly \(B,A\).
For any other compatible pair, equation~\eqref{eq:cross} shows that
the two denominators divide \(B,A\), respectively. Thus the displayed
pair already imposes every restriction required for uniform transport.
In particular, for every positive coprime \(A,B\) the two clearing
factors in Theorem~\ref{thm:three} are simultaneously sharp for suitable
third odds. Empty products equal one, so the construction includes
\(P=\varnothing\), an empty support, equal supports and nested supports.
```

```lean
Obstructions.Physical.sharp_weights :
∀ {A B : ℕ},
  0 < A →
    0 < B →
      A.Coprime B →
        have d := Obstructions.TwoFaces.witness A B;
        Obstructions.Physical.Positive d ∧
          d.Endpoints ∧
            d.a * ↑B = d.b * ↑A ∧
              ∀ (k : ℤ),
                (Obstructions.Physical.Carries d Obstructions.Physical.up k ↔ ↑B ∣ k) ∧
                  (Obstructions.Physical.Carries d Obstructions.Physical.down k ↔ ↑A ∣ k) ∧
                    ((∃ w, Obstructions.Physical.Carries d w k) ↔ ↑B ∣ k ∨ ↑A ∣ k)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### overlapping-cover

At odds (2,3,14) the displayed pair has U=17/3 and V=3/2. Both words pass at five while no itinerary passes jointly at two and three in either scope.

**Assumptions**  The constructed pair (5,7,0) to (2,1,0) and uniform testing at the same odds.

**Prerequisites**  [sharp-weights](#sharp-weights) · [exact-word-supports](#exact-word-supports) · [joint-first](#joint-first)

**Passage**  [954–957](../paper/tensor-cascade-obstructions.tex#L954-L957) · bytes `[45956,46219)`

```tex
For instance, take \(P=\{2,3,5\}\), \(F=\{2,5\}\) and \(G=\{3,5\}\).
Then \(A=2,\ B=3,\ k=7\). The odds \(2,3,14\) give the endpoints
\((5,7,0)\) and \((2,1,0)\), with \(U=17/3\) and \(V=3/2\).
Both words pass at \(5\). No walk passes at \(2\) and \(3\) together.
```

```lean
Obstructions.Physical.overlapping_example :
∀ (s : Obstructions.Physical.Scope),
  have d := Obstructions.TwoFaces.witness 2 3;
  d.a = 2 ∧
    d.b = 3 ∧
      d.c = 14 ∧
        Obstructions.Physical.src d = [5, 7, 0] ∧
          Obstructions.Physical.dst d = [2, 1, 0] ∧
            d.U = 17 / 3 ∧
              d.V = 3 / 2 ∧
                (∀ (e : Obstructions.Reversal.Chart),
                    Obstructions.Physical.pairs d s e →
                      Obstructions.Physical.Runs e (Obstructions.Descent.Local 5) Obstructions.Physical.up ∧
                        Obstructions.Physical.Runs e (Obstructions.Descent.Local 5) Obstructions.Physical.down) ∧
                  ¬Obstructions.Physical.Admits (Obstructions.Physical.pairs d s) fun q => q = 2 ∨ q = 3
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### no-tensor

The specified eight-level tensor restriction family cannot be realized by a three-section reversal in either scope.

**Assumptions**  Any assignment of a prime to each level and positive rational odds.

**Prerequisites**  [physical-facets](#physical-facets) · [tensor-deletion](#tensor-deletion)

**Passage**  [959–961](../paper/tensor-cascade-obstructions.tex#L959-L961) · bytes `[46221,46406)`

```tex
Any family \(2^F\cup 2^G\) has at most two facets. The eight-facet family
of Theorem~\ref{thm:tensor} therefore has a scalar chart realization
but no three-section reversal realization.
```

```lean
Obstructions.Physical.no_tensor :
∀ (p : Obstructions.Link.Level → ℕ),
  (∀ (i : Obstructions.Link.Level), Obstructions.Scalar.Prime (p i)) →
    ∀ (s : Obstructions.Physical.Scope),
      ¬∃ d,
          Obstructions.Physical.Positive d ∧
            d.Endpoints ∧
              ∀ (S : Obstructions.Tensor.I ⊕ Obstructions.Tensor.I → Prop),
                Obstructions.Link.FitsOn Obstructions.Tensor.table S ↔ Obstructions.Physical.Feasible d p s S
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### physical-facets

Every maximal feasible set coincides with the upper or lower word support.

**Assumptions**  Positive rational odds, an integral compatible pair, prime-labelled tests and either testing scope.

**Prerequisites**  [physical-supports](#physical-supports)

**Passage**  [959–961](../paper/tensor-cascade-obstructions.tex#L959-L961) · bytes `[46221,46431)`

```tex
Any family \(2^F\cup 2^G\) has at most two facets. The eight-facet family
of Theorem~\ref{thm:tensor} therefore has a scalar chart realization
but no three-section reversal realization. This comparison concerns
```

```lean
Obstructions.Physical.facet_bound :
∀ {α : Type} {d : Obstructions.Reversal.Chart} {p : α → ℕ},
  Obstructions.Physical.Positive d →
    d.Endpoints →
      (∀ (i : α), Obstructions.Scalar.Prime (p i)) →
        ∀ (s : Obstructions.Physical.Scope) {B : α → Prop},
          Obstructions.Link.Facet (Obstructions.Physical.Feasible d p s) B →
            B = Obstructions.Physical.Support d p s Obstructions.Physical.up ∨
              B = Obstructions.Physical.Support d p s Obstructions.Physical.down
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### word-guards

For every word and column, the actual execution between endpoint readings with a given register test exists precisely when the test holds at each visited order.

**Assumptions**  Nonzero rational odds and an arbitrary predicate on register lists.

**Prerequisites**  [word-independence](#word-independence)

**Passage**  [965–966](../paper/tensor-cascade-obstructions.tex#L965-L966) · bytes `[46538,47004)`

```tex
For a fixed finite catalogue of longer cascade routes, test each word on every compatible pair. A positive multiplier always works by clearing the denominators of the exchanges successively. Every admissible multiplier is divisible by the least positive one, since a nonzero remainder would work as well.
These least multipliers are the word weights. As in Section~\ref{sec:scalar}, the minimum branch count, when finite, is the least number of weights with gcd one.
```

```lean
Obstructions.Filter.run_iff_visits :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order},
  (∀ (i : ℕ), a i ≠ 0) →
    ∀ (q : Obstructions.Filter.Word xs ys) (test : List ℚ → Prop) (w : Obstructions.Descent.Column),
      Obstructions.Filter.Run a test q (Obstructions.Basis.readings a xs w) (Obstructions.Basis.readings a ys w) ↔
        ∀ z ∈ q.vertices, test (Obstructions.Basis.readings a z w)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### uniform-clearance

A word clears an integer multiple on every common column exactly when it runs integrally between the corresponding multiples of every compatible pair.

**Assumptions**  Nonzero rational odds, any finite fixed physical word and any signed multiplier.

**Prerequisites**  [word-guards](#word-guards) · [compatible](#compatible)

**Passage**  [965–966](../paper/tensor-cascade-obstructions.tex#L965-L966) · bytes `[46538,47004)`

```tex
For a fixed finite catalogue of longer cascade routes, test each word on every compatible pair. A positive multiplier always works by clearing the denominators of the exchanges successively. Every admissible multiplier is divisible by the least positive one, since a nonzero remainder would work as well.
These least multipliers are the word weights. As in Section~\ref{sec:scalar}, the minimum branch count, when finite, is the least number of weights with gcd one.
```

```lean
Obstructions.Filter.clears_iff_run :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order},
  (∀ (i : ℕ), a i ≠ 0) →
    ∀ (q : Obstructions.Filter.Word xs ys) (k : ℤ),
      Obstructions.Filter.Clears a q k ↔
        ∀ (us vs : List ℚ),
          Obstructions.Filter.Compatible a xs ys us vs →
            Obstructions.Filter.Run a Obstructions.Filter.Integral q (Obstructions.Filter.times k us)
              (Obstructions.Filter.times k vs)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### least-word

Every physical word has a least strictly positive uniform clearing multiplier.

**Assumptions**  Nonzero rational odds and any finite word, including one without exchanges.

**Prerequisites**  None

**Passage**  [965–966](../paper/tensor-cascade-obstructions.tex#L965-L966) · bytes `[46538,47004)`

```tex
For a fixed finite catalogue of longer cascade routes, test each word on every compatible pair. A positive multiplier always works by clearing the denominators of the exchanges successively. Every admissible multiplier is divisible by the least positive one, since a nonzero remainder would work as well.
These least multipliers are the word weights. As in Section~\ref{sec:scalar}, the minimum branch count, when finite, is the least number of weights with gcd one.
```

```lean
Obstructions.Filter.wordWeight_spec :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order} (nz : ∀ (i : ℕ), a i ≠ 0) (q : Obstructions.Filter.Word xs ys),
  Obstructions.ScalarSupport.Minimum (fun k => 0 < k ∧ Obstructions.Filter.Clears a q ↑k)
    (Obstructions.Filter.wordWeight a nz q)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### word-divisor

A signed multiplier clears exactly when the least positive word weight divides it.

**Assumptions**  Uniform testing on the endpoint group, with nonzero odds.

**Prerequisites**  [least-word](#least-word)

**Passage**  [965–966](../paper/tensor-cascade-obstructions.tex#L965-L966) · bytes `[46538,47004)`

```tex
For a fixed finite catalogue of longer cascade routes, test each word on every compatible pair. A positive multiplier always works by clearing the denominators of the exchanges successively. Every admissible multiplier is divisible by the least positive one, since a nonzero remainder would work as well.
These least multipliers are the word weights. As in Section~\ref{sec:scalar}, the minimum branch count, when finite, is the least number of weights with gcd one.
```

```lean
Obstructions.Filter.clears_iff_weight :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order} (nz : ∀ (i : ℕ), a i ≠ 0) (q : Obstructions.Filter.Word xs ys)
  (k : ℤ), Obstructions.Filter.Clears a q k ↔ ↑(Obstructions.Filter.wordWeight a nz q) ∣ k
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### word-budget

A budget permits a unit split exactly when some nonempty sublist of at most that size has gcd one.

**Assumptions**  Any finite catalogue of words with common endpoints and every natural budget.

**Prerequisites**  [word-divisor](#word-divisor)

**Passage**  [965–966](../paper/tensor-cascade-obstructions.tex#L965-L966) · bytes `[46538,47004)`

```tex
For a fixed finite catalogue of longer cascade routes, test each word on every compatible pair. A positive multiplier always works by clearing the denominators of the exchanges successively. Every admissible multiplier is divisible by the least positive one, since a nonzero remainder would work as well.
These least multipliers are the word weights. As in Section~\ref{sec:scalar}, the minimum branch count, when finite, is the least number of weights with gcd one.
```

```lean
Obstructions.Filter.catalogue_budget :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order} (nz : ∀ (i : ℕ), a i ≠ 0)
  (qs : List (Obstructions.Filter.Word xs ys)) (m : ℕ),
  Obstructions.ScalarSupport.Within (Obstructions.Filter.Clears a) qs m ↔
    Obstructions.Filter.CatalogueCover a nz qs m
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### catalogue-attainment

If some plan has total one the active minimum and the least size of a gcd-one sublist are attained at the same value.

**Assumptions**  Nonzero odds and a finite list of words admitting a uniform unit plan.

**Prerequisites**  [word-budget](#word-budget)

**Passage**  [965–966](../paper/tensor-cascade-obstructions.tex#L965-L966) · bytes `[46538,47004)`

```tex
For a fixed finite catalogue of longer cascade routes, test each word on every compatible pair. A positive multiplier always works by clearing the denominators of the exchanges successively. Every admissible multiplier is divisible by the least positive one, since a nonzero remainder would work as well.
These least multipliers are the word weights. As in Section~\ref{sec:scalar}, the minimum branch count, when finite, is the least number of weights with gcd one.
```

```lean
Obstructions.Filter.catalogue_minimum :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order} (nz : ∀ (i : ℕ), a i ≠ 0)
  (qs : List (Obstructions.Filter.Word xs ys)),
  (∃ ks, Obstructions.ScalarChart.Paired (Obstructions.Filter.Clears a) qs ks ∧ ks.sum = 1) →
    ∃ m,
      Obstructions.ScalarSupport.Minimum (Obstructions.ScalarSupport.Within (Obstructions.Filter.Clears a) qs) m ∧
        Obstructions.ScalarSupport.Minimum (Obstructions.Filter.CatalogueCover a nz qs) m ∧
          (∃ ks,
              Obstructions.ScalarChart.Paired (Obstructions.Filter.Clears a) qs ks ∧
                ks.sum = 1 ∧ Obstructions.ScalarSupport.active ks = m) ∧
            ∃ rs,
              rs.Sublist qs ∧
                rs ≠ [] ∧
                  rs.length = m ∧
                    Obstructions.Scalar.obstruction (List.map (Obstructions.Filter.wordWeight a nz) rs) = 1
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound

### catalogue-minimum

For every budget, a uniform physical unit split with at most that many active terms exists exactly when a nonempty sublist of at most that length has gcd one. Whenever feasible both minima coincide and are attained.

**Assumptions**  Any finite catalogue of physical words between the same two orders, nonzero rational odds and simultaneous testing on all compatible pairs.

**Prerequisites**  [catalogue-attainment](#catalogue-attainment) · [uniform-clearance](#uniform-clearance)

**Passage**  [965–966](../paper/tensor-cascade-obstructions.tex#L965-L966) · bytes `[46538,47004)`

```tex
For a fixed finite catalogue of longer cascade routes, test each word on every compatible pair. A positive multiplier always works by clearing the denominators of the exchanges successively. Every admissible multiplier is divisible by the least positive one, since a nonzero remainder would work as well.
These least multipliers are the word weights. As in Section~\ref{sec:scalar}, the minimum branch count, when finite, is the least number of weights with gcd one.
```

```lean
Obstructions.Filter.physical_minimum :
∀ {a : ℕ → ℚ} {xs ys : Obstructions.Sorting.Order} (nz : ∀ (i : ℕ), a i ≠ 0)
  (qs : List (Obstructions.Filter.Word xs ys)),
  (∀ (m : ℕ),
      Obstructions.ScalarSupport.Within (Obstructions.Filter.Serve a) qs m ↔
        Obstructions.Filter.CatalogueCover a nz qs m) ∧
    ((∃ ks, Obstructions.ScalarChart.Paired (Obstructions.Filter.Serve a) qs ks ∧ ks.sum = 1) →
      ∃ m,
        Obstructions.ScalarSupport.Minimum (Obstructions.ScalarSupport.Within (Obstructions.Filter.Serve a) qs) m ∧
          Obstructions.ScalarSupport.Minimum (Obstructions.Filter.CatalogueCover a nz qs) m ∧
            (∃ ks,
                Obstructions.ScalarChart.Paired (Obstructions.Filter.Serve a) qs ks ∧
                  ks.sum = 1 ∧ Obstructions.ScalarSupport.active ks = m) ∧
              ∃ rs,
                rs.Sublist qs ∧
                  rs ≠ [] ∧
                    rs.length = m ∧
                      Obstructions.Scalar.obstruction (List.map (Obstructions.Filter.wordWeight a nz) rs) = 1)
```

**Axiom dependencies**  propext, Classical.choice, Quot.sound
