# Version 2 on certXiv

The [article](https://certxiv.org/abs/certxiv:2612.00183v2) is live.
At 14:49 UTC on 27 December 2026 the journal still reported
[the GitHub replay](https://certxiv.org/api/v1/jobs/job-215d008e2f34)
as queued. The displayed grade was TCB-3. Of 64 author entries and
15 inherited entries, none had a standing Version 2 check at this point.
The [AI review](https://certxiv.org/abs/certxiv:2612.00183v2#ai-review)
was also queued. When the job finishes, retrieve the kernel report and
repeat the comparison below.

## Publication and proof correspondence

The author published the [second edition](https://certxiv.org/abs/certxiv:2612.00183v2)
of the same article on 27 December 2026. The [public PDF](https://certxiv.org/pdf/certxiv:2612.00183v2.pdf)
matches the packaged file byte for byte (325,060 bytes). The 64 author
entries have the exact manuscript digest, UTF-8 passages, statements,
assumptions, invalidation conditions, prerequisite lists, background keys,
references and Lean names in the [submission package](revision.json).
Their full names all resolve in the [local theorem index](declarations.jsonl).
The [correspondence](COVERAGE.md) also covers 122 supporting entries.

The [original scan](https://certxiv.org/api/v1/jobs/job-91b57ef70d6d)
looked at the source. It did not build the project. The proof snapshot
[4f97313daf4a30ddcd1b557a48491f3ec37b88ab](https://github.com/kummahiih/tensor-cascade-obstructions/tree/4f97313daf4a30ddcd1b557a48491f3ec37b88ab)
contains 37 project modules and the separate Lean audit script.
The [local replay](clean-replay.log) and [repository CI](github-actions.log)
both passed. Of the 64 selected theorems, 60 use only the three permitted
axioms together, three use `propext` and `Quot.sound`, and one uses
`propext` alone. See the [local verification record](README.md) for all
1,810 constants and the public theorem counts.

## How to check the individual decisions

From this checkout, run `python3 scripts/check_hosted.py` with curl available.
The [script](../scripts/check_hosted.py) downloads the [versioned record](https://certxiv.org/api/v1/papers/certxiv:2612.00183v2)
and PDF. It lists each [journal entry](https://certxiv.org/abs/certxiv:2612.00183v2#claims-heading)
and its evidence URL. The [saved output](hosted-checks.log) distinguishes
a standing declaration check from a direct match to the specified replay.
A direct match requires a verified kernel check on the exact name, job,
report and proof SHA, with consistent artifact digests wherever provided.
A paper-wide grade, a short name matching the end of a longer one, or a
check from Version 1 cannot establish that match.

The [inherited entries](inherited-names.tsv) have the same IDs and short
names as in the [first edition](HISTORY.md). The compiled declaration
ranges in `Obstructions/Cascade.ilean` identify 13 public theorems and two
private helpers, `cast_ne_zero` and `guard_cast`. One public theorem also
appears in the submitted set as `forced-exchange`. This name reconciliation
is independent of the site's decision for each entry.

## References

The journal counted the 15 bibliography entries and the inline link to
Version 1. It matched 14 bibliography entries and the inline link. The
unmatched entry, `StacksLocal`, points directly to [Stacks Project,
Lemma 10.23.1, part 1](https://stacks.math.columbia.edu/tag/00HN). The
equivalence of (a) and (c) gives the maximal-ideal test used in §4.
