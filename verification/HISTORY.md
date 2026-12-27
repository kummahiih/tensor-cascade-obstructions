# Reconstruction on 27 December 2026

The [versioned record](https://certxiv.org/api/v1/papers/certxiv:2612.00183v1)
and unversioned record returned the same edition (v1). The open
[PR 2](https://github.com/kummahiih/tensor-cascade-obstructions/pull/2)
had no discussion or review comments. Both the [push](https://github.com/kummahiih/tensor-cascade-obstructions/actions/runs/51668673535)
and [pull request](https://github.com/kummahiih/tensor-cascade-obstructions/actions/runs/51668700611)
checks succeeded. Its head was the most recent tip and descends from the v1 submission.

## Git comparison

Run `git diff --name-status A B` for each pair. The results agree with the
GitHub compare API. All Lean files, scripts, checksums and toolchain files
are identical within each pair.

| A | B | Complete difference |
|---|---|---|
| 247ca5ffb8c1a1932b974f2922ad32ddbebe7b9b | 086d0231135a2f34b6c8d5536add441bb55227ae | Added README.md, paper/references.bib and paper/tensor-cascade-obstructions.tex |
| fd84f49e61b363d1a29083bdca47e1cd1bcc0a8a | 3dfffb14ea70021fe4201efe1e571866348a0093 | Modified those three files and added paper/REVISION.md |

## The two v1 checks

The server scan job-0d0a52db42d4 explicitly performed no Lean build.
The [sandbox report](https://certxiv.org/objects/verifications/job-f32820e3b442/YDEKFMMVCLC6DBQ4TGR7NUWLNB/report.json)
at 086d0231135a2f34b6c8d5536add441bb55227ae records a successful build
and kernel replay of 12 files, TCB-0 on Lean 4.34.0. Its inspection lists
50 names with namespace prefixes omitted, including private helpers.
The journal has since annotated that 50 was a counting limit. Its 15
claim records are exactly the first 15 of that list, from tick_eq through
via021_iff. All 15 are automatic entries. None is a full-name match for
any of the 23 author mappings, even when the last component matches
(as for commutes_iff). The 23 evidence records show paper-only coverage.
These observations identify a truncated, differently named index. They
do not establish an unpublished implementation detail of the matcher.

From a detached checkout of the replayed commit, run `lake build` then
`lake env lean /path/to/Names.lean`, with `import Obstructions` followed
by one `#check` per full author declaration. [All 23 types](v1-types.log)
resolved locally. For example, Sorting.connected still assumed closure,
Reversal.two_routes spoke about chart equations and Routes.totals took a
list of fraction lists. Resolution alone cannot supply their missing
applications. The v2 index must distinguish such coverage from the
journal's individual checks and use fully qualified names as required
by the [current specification](https://certxiv.org/developers#author-claims).
