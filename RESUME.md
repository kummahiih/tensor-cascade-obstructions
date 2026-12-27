# Version 2 handoff

The revision branch descends from PR 2. Keep the historical snapshots
and both original branches intact. The proof commit is
`4f97313daf4a30ddcd1b557a48491f3ec37b88ab`. The paper is packaged in
`66c2d5ec1f20f9070cd1c433d06b49aa4fd73f00`. Use the latter for the PDF
and the former for certXiv replay. The [prepared fields](verification/revision.json)
contain the final source, bibliography, metadata, 64 claim mappings and
public PDF location. No credentials or author consent are included.
[Validation](verification/validation.log) lists the exact UTF-8 intervals.

The target is the [revision form](https://certxiv.org/revise/certxiv:2612.00183)
for the existing article with base version 1. Confirm the latest edition
before resuming. No publication or merge is authorized. The author handles
authentication, agreement and the final button. Keep social sharing off.
The form is transient. A reopened URL alone may reset its fields.

Once the author confirms publication, compare the edition, manuscript,
PDF and source SHA to the prepared fields. Inspect the new review status,
kernel log, axiom report and per-claim evidence. Count direct matches for
the 64 named author keys independently from any automatic entries. Report
any missing or misidentified declarations and distinguish a scan, queued
replay and completed replay. Never infer Version 2's grade from Version 1.

For a new local session with the package checked out, the
[restoration script](scripts/prepare_form.py) uses Python Playwright with
Chromium to populate and read back the form, including the PDF. It contains
no step that sends an email code, checks the agreement or publishes.
See the [offline regression result](verification/form-test.log).
