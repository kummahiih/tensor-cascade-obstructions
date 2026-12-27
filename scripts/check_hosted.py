#!/usr/bin/env python3
"""Read only. Compare the public, versioned certXiv evidence with this checkout.

Use python3 scripts/check_hosted.py for a current check. Alternatively supply
--record, --pdf and --report for a previously captured set of public files.
The individual rows use evidence embedded in the full public JSON response.
"""
from argparse import ArgumentParser
from collections import Counter
import hashlib
import json
from pathlib import Path
import re
import subprocess

ROOT = Path(__file__).resolve().parents[1]
EDITION = 'certxiv:2612.00183v2'
ORIGIN = 'https://certxiv.org'
JOB = 'job-215d008e2f34'
REPORT = '/objects/verifications/job-215d008e2f34/2MK2I6TEDVAS3D4BPQJ7CRQE6F/report.json'


def fetch(path):
    return subprocess.check_output(['curl', '-fsSL', '--max-time', '60', ORIGIN + path])


def require(test, label):
    if not test:
        raise ValueError(label)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def is_direct(claim, job):
    """Require a declaration-specific kernel check in this edition's hosted job."""
    if not (job['status'] == 'verified' and claim['verified']
            and claim['evidence_scope'] == 'declaration'):
        return False
    for check in claim['evidence'].get('checks') or []:
        if (check.get('status') == 'verified'
                and check.get('job_id') == job['job_id']
                and check.get('checker') == 'lean4-kernel'
                and check.get('commit_sha') == job['commit_sha']
                and check.get('checked_declaration') == claim['lean_declaration']
                and check.get('report_url') == job['report_url']
                and all(row.get('artifact_sha256') in (None, job['merkle_root'])
                        for row in (claim, check))):
            return True
    return False


def check_report(job, raw, public, targets):
    report = json.loads(raw)
    require(job['report_url'] == REPORT, 'Unexpected report URL')
    for key in ('status', 'commit_sha', 'merkle_root', 'earned_tcb', 'proof_system'):
        require(report[key] == job[key], 'Report mismatch in '+key)
    require(report['status'] == 'verified' and report['earned_tcb'] == 'TCB-0'
            and report['lean_kernel_replayed'] and report['standard_axioms_only'],
            'No TCB-0 kernel replay with standard axioms only')
    inspection = report['inspection']
    require(inspection['merkle_root'] == job['merkle_root']
            and not inspection['sorry_hits'] and not inspection['custom_axioms'],
            'Source inspection')
    require(job['log_text'].startswith(report['log_text'])
            and '[lake build] exit 0' in report['log_text']
            and '[leanchecker] exit 0' in report['log_text'], 'Replay log')
    names = set(report['checked_theorems'])
    require(len(names) == len(report['checked_theorems']), 'Duplicate replay names')
    coverage = (ROOT/'verification/COVERAGE.md').read_text()
    mapped = set(re.findall(r'^```lean\n(Obstructions\.[^\s]+) :$', coverage, re.MULTILINE))
    require(len(mapped) == 186 and targets <= mapped <= public <= names,
            'Mismatch between selected, mapped, public and kernel-checked declarations')
    auto = {c['claim_key']: c['lean_declaration'] for c in report['claims']
            if c['verified'] and c['verifier_kind'] == 'lean4-kernel'}
    require(list(auto.values()) == inspection['lean_theorems'][:15], 'Automatic list')
    print('Report SHA-256', sha(raw))
    print('Replay root', job['merkle_root'])
    print('Kernel replay and standard axioms only confirmed for',len(names),'reported names.')
    print('Full names in replay:',len(public),'public source theorems,',
          len(mapped),'mapped,',len(targets),'author selections.')
    return auto


def inspect(paper, pdf, report):
    package = json.loads((ROOT/'verification/revision.json').read_text())
    source = (ROOT/'paper/tensor-cascade-obstructions.tex').read_bytes()
    target = package['source_commit_sha']
    require(paper['version'] == 2 and paper['id']+'v2' == EDITION, 'Wrong article')
    require(paper['authors'] == ['Pauli Rikula'], 'Author mismatch')
    require(paper['title'] == package['title'], 'Title mismatch')
    abstract = source.decode().split(r'\begin{abstract}')[1].split(r'\end{abstract}')[0]
    require(paper['abstract'].split() == abstract.split(), 'Abstract versus TeX')
    require(paper['source_repo_url'] == package['source_repo_url'], 'Repository')
    require(paper['audit_report']['source_commit_sha'] == target, 'Proof SHA')
    require(paper['declared_tcb'] == package['requested_tcb'], 'Requested tier')
    require(pdf == (ROOT/package['pdf_path']).read_bytes(), 'PDF bytes')
    require(package['manuscript_text'].encode() == source, 'Manuscript bytes')
    require(next(v for v in paper['versions'] if v['version']==2)['revision_notes']
            == package['revision_notes'], 'Version notes')
    provenance = paper['ai_provenance']
    require(all(provenance[k] == v for k,v in package['ai_provenance'].items()), 'Disclosure')
    require(provenance['plain_summary'] == package['plain_summary'], 'Summary')
    require(set(package['keywords']) <= set(provenance['keywords']), 'Keywords')
    maps = {r['key']: r for r in package['claim_mappings']}
    require(len(maps) == 64, 'Expected 64 author mappings')
    public = {json.loads(line)['name'] for line in
              (ROOT/'verification/declarations.jsonl').read_text().splitlines()}
    print('Edition', paper['canonical_url'])
    print('TeX SHA-256',sha(source))
    print('PDF SHA-256',sha(pdf),len(pdf),'bytes')
    print('Submitted proof SHA',target)
    job = next(j for j in paper['verification_jobs'] if j['job_id']==JOB)
    require(job['commit_sha'] == target or
            (job['commit_sha'] is None and job['status'] != 'verified'), 'Wrong replay SHA')
    require(job['repo_url'] == package['source_repo_url'], 'Wrong replay repository')
    print('Journal replay',JOB,job['status'],'tier',paper['tcb_grade'])
    auto = check_report(job, report, public, {m['declaration'] for m in maps.values()})
    review = paper['latest_review']
    require(review['version'] == 2, 'Wrong review version')
    print('Review',review['status'],review['composite_score'])
    counts, matched, results, automatic = Counter(), set(), [], {}
    require(len({c['claim_key'] for c in paper['claims']}) == len(paper['claims']),
            'Duplicate claim keys')
    for claim in paper['claims']:
        key = claim['claim_key']
        declaration = claim['lean_declaration']
        e = claim['evidence']
        require(e['version'] == 2 and e['manuscript_sha256']==sha(source), key+' source')
        if key in maps:
            kind='author'
            require(e['origin']=='Author mapping', key+' origin')
            matched.add(key)
            m = maps[key]
            require(declaration == m['declaration'] and declaration in public, key+' declaration')
            require(claim['statement']==m['statement'], key+' statement')
            require(e['passage_status']=='exact', key+' match')
            q=e['passage']
            require(source[q['start_byte']:q['end_byte']].decode()==q['quote']==m['quote'],
                    key+' UTF-8 quote or range')
            for field in ('dependencies','background','references'):
                require([v['key'] for v in (e.get(field) or [])]==m.get(field,[]),
                        key+' '+field)
            for field in ('assumptions','invalidated_by'):
                require(e.get(field)==m.get(field),key+' '+field)
        else:
            kind='automatic'
            require(e['origin']=='Replay declaration',key+' unexpected origin')
        # No suffix matching, no checks inherited from v1, no paper-wide fallback.
        direct = is_direct(claim, job)
        standing = bool(claim['verified'] and claim['evidence_scope']=='declaration')
        if direct and kind=='automatic':
            automatic[key] = declaration
        counts[kind]+=1
        counts[kind+' standing']+=int(standing)
        counts[kind+' direct']+=int(direct)
        results.append((kind,key,declaration,'yes' if standing else 'no',
                        'direct' if direct else 'no direct check',
                        e['passage_status'],ORIGIN+e['evidence_url']))
    require(matched == set(maps), 'Missing author keys '+str(sorted(set(maps)-matched)))
    require(automatic == auto, 'Different automatic checks in article and report')
    print('All 64 author mappings have exact passages and matching metadata.')
    for group in ('author','automatic'):
        print(group,counts[group+' standing'],'journal declaration checks,',
              counts[group+' direct'],'exact job matches out of',counts[group])
    print('All entries',len(results))
    print('group\tkey\tjournal declaration\tverified\tresult\tpassage\tevidence')
    for row in sorted(results):
        print(*row,sep='\t')
    require(counts['author direct'] == len(maps), 'Missing direct author check')


if __name__ == '__main__':
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--record', type=Path)
    parser.add_argument('--pdf', type=Path)
    parser.add_argument('--report', type=Path)
    args = parser.parse_args()
    record = args.record.read_bytes() if args.record else fetch('/api/v1/papers/'+EDITION)
    pdf = args.pdf.read_bytes() if args.pdf else fetch('/pdf/'+EDITION+'.pdf')
    report = args.report.read_bytes() if args.report else fetch(REPORT)
    inspect(json.loads(record),pdf,report)
