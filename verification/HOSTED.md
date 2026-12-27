# Version 2 on certXiv

**TCB-0 · Kernel-Verified** · [Article](https://certxiv.org/abs/certxiv:2612.00183v2) · [PDF](https://certxiv.org/pdf/certxiv:2612.00183v2.pdf) · [Replay job](https://certxiv.org/api/v1/jobs/job-215d008e2f34) · [Journal report](https://certxiv.org/objects/verifications/job-215d008e2f34/2MK2I6TEDVAS3D4BPQJ7CRQE6F/report.json)

On 27 December 2026 at 14:52:13 UTC, certXiv recorded a successful
sandbox replay of the exact proof revision cited in §7.1. The
[public job log](hosted-replay.log) shows exit code 0 for both
`lake build` and `leanchecker` with Lean 4.34.0. All 37 proof modules
were checked. The [archived report](hosted-report.json) confirms kernel
replay, standard axioms only, no `sorry` hits and no custom axioms.
The job log adds a final line confirming all 64 author declarations.
The replay artifact digest in this job, the report and the individual
checks starts with `33318fcaf625`. The separate version history field
`versions[0].merkle_root` starts with `a8803718307a`. The comparison
uses the replay artifact digest for declaration checks.

The journal lists 423 full theorem names. These include **all 334 public
source theorems**, hence all 186 results in the correspondence. The other
89 names include generated equations and constructor lemmas. The local
audit also counts internal and private theorem constants, giving 1,075
in total. The journal separately mentions `scripts/Audit.lean` outside
the library. That file defines the audit and runs it against the root
import. It contains no mathematical theorem for the paper. Local checks
and repository CI executed it separately.

## Individual checks

| Journal entries | Registered | Directly checked | Paper only |
|---|---:|---:|---:|
| Author mappings | 64 | 64 | 0 |
| New automatic entries | 11 | 11 | 0 |
| Inherited automatic entries | 15 | 4 | 11 |
| **Total** | **90** | **79** | **11** |

The journal records **15 of 26** automatic entries as directly checked.
Its log describes a limit of 15 automatic names and a separate full-name
lookup for author declarations. The [automatic entries](automatic-names.tsv)
follow the order in the report's source inspection. The first 11 come
from `Basis`, followed by the first four names from `Cascade`. The eleven
older entries at positions 16–26 have no standing check by short name.
The journal reports no failed proof for any of them.

Nine of those eleven have a full name in the kernel list, including
`Obstructions.Cascade.commutes_iff`, which also has a direct check under
[forced-exchange](https://certxiv.org/api/v1/papers/certxiv:2612.00183v2/claims/forced-exchange/evidence).
The other two, `cast_ne_zero` and `guard_cast`, are private. Two new private
helpers, `row_linear` and `lead_ne_zero`, do have automatic short-name
checks. None of the four private names appears in the 423-name list.
The table counts the site's decisions for the registered keys. It gives
no extra credit for a corresponding full name elsewhere. The 79 direct
records correspond to 77 public names and two private helpers.

## Review and scope

The [Version 2 AI review](https://certxiv.org/abs/certxiv:2612.00183v2#ai-review)
completed on 27 December 2026 at 14:55:40 UTC. It scored the paper
**80/100, Sound — Minor Revisions**, with 5/5 for methodological soundness.
The [review notes](REVIEW-V2.md) trace its reproducibility concern to
the separate proof and publication commits, identify the finite-set
qualification and explain what is formalized about repeated paths.
Whether some pair of orders on four or more sections requires three
active branches remains open.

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
