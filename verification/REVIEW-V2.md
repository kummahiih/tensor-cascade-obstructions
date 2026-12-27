# Notes on the Version 2 AI review

The [certXiv review](https://certxiv.org/abs/certxiv:2612.00183v2#ai-review)
of 27 December 2026 scored the edition 80/100 and recommended minor
revisions. These notes accompany the [verification record](HOSTED.md).
The published manuscript and replayed proofs are unchanged.

## Scope of the cover theorem

The [abstract](../paper/tensor-cascade-obstructions.tex#L60-L63) omits
a qualification when it says every cover occurs. The converse in
Proposition 12 concerns **a finite set of test primes**. Each of the two
clearing factors has only finitely many prime divisors. Prescribing
arbitrary exceptional sets across all primes would go beyond the result.

## Reproducing the release

The reviewer correctly observed that the [proof commit](https://github.com/kummahiih/tensor-cascade-obstructions/tree/4f97313daf4a30ddcd1b557a48491f3ec37b88ab)
still contains an old README and lacks the final claim file. That commit
pins the Lean library and its Mathlib dependency. The manuscript cites
it, so the finished paper and the exact passage mappings follow it in
Git. The [complete release with replay evidence](https://github.com/kummahiih/tensor-cascade-obstructions/tree/a8e4dd56663a6ad385410a28c20d944fe361cefd)
includes the current README, [claim data](../paper/claims.json) and
[validator](../scripts/validate_release.py). All 42 proof inputs match.

The package checks passed from a fresh archive of that release.
From a clone containing the revision branch, run

```bash
release=a8e4dd56663a6ad385410a28c20d944fe361cefd
out=$(mktemp -d)
git archive "$release" | tar -xf - -C "$out"
cd "$out"
sha256sum -c PROOFS.sha256
python3 -B scripts/validate_release.py > reproduced.log
cmp reproduced.log verification/validation.log
```

The comparison returned identical output. That validation checks the
release files and needs Python 3 and Poppler. See the [build record](README.md)
for the separate Lean proof check.

## How to compare the tableau patterns

The [original article](https://cs.uwaterloo.ca/journals/JIS/VOL18/Vanderbei/vand3.pdf#page=3)
uses row and column deletion and permits ranking the retained cells again
(Remark 6). Replacing a retained value by its rank preserves every strict
comparison. To compare the printed subscripts with [the Lean predicates](../Obstructions/Patterns.lean#L56-L82),
subtract one from each index. Each pair below gives the two cells in a
strict comparison, using the paper's one-based indices.

| Test | Pairs in printed order | Source |
|---|---|---|
| T3 | 12 < 21, 23 < 32, 31 < 13 | Example 4, pp. 2–3 |
| T41 | 12 < 21, 24 < 33, 23 < 14, 31 < 22 | §3.1, p. 5 |
| T42 | 13 < 21, 24 < 32, 22 < 14, 31 < 23 | §3.1, p. 5 |

Here `12 < 21` means the value at (1,2) is less than the value at (2,1).
The Boolean argument of `arrow` reverses the comparisons together.
The argument `tr` in `selected` transposes the selection. The two
`skipIndex` applications implement deletions. The [4 × 4 summary](https://cs.uwaterloo.ca/journals/JIS/VOL18/Vanderbei/vand3.pdf#page=6)
in §3.2 partitions its 17,364 nonrealizable tableaux into 16,432 and
932 according to the tests. The theorem `Patterns.printed_tests` exhibits
one nonrealizable table avoiding the stated tests. This addresses the
exhaustiveness of the printed list under the specified convention.
The independent total of 6,660 realizable tableaux is a separate issue.
See [the earlier source checks](../paper/REVISION.md#L94-L121) for
Fishburn, Araujo et al., Black and Sanyal, and other attributions.

## Active branches when different walks shorten to the same path

An arbitrary feasible plan uses finitely many walks. Discard its zero
terms. Erase cycles in each remaining walk. Every retained visit already
passed the guard for that coefficient and every state in scope. For each
simple path, sum the signed coefficients of all walks reduced to that
path. The weight of the path divides every assigned coefficient, hence
also their sum. Assign that sum to one catalogue occurrence and zero to
any others. The total stays one, and the number of nonzero coefficients
can only decrease. Conversely, every simple path is itself a walk. Thus
each budget is feasible for walks exactly when it is feasible for the
finite simple-path catalogue.

This is the mathematical argument joining
[`ScalarWalk.erase_cycles`](../Obstructions/ScalarWalk.lean#L34),
[`ScalarChart.uniform_weight`](../Obstructions/ScalarPlans.lean#L25) and
[`ScalarSupport.matrix_budget`](../Obstructions/ScalarMinimum.lean#L189).
The replayed development has a direct theorem for unrestricted totals
and one for finite-catalogue budgets. The step grouping coefficients
for the unrestricted minimum is explained here in prose. It has no
separate registered Lean theorem in Version 2.
