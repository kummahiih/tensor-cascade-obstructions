#!/usr/bin/env python3
"""Regenerate the correspondence, direct claim set and revision preview from the paper."""
import graphlib
import json
from pathlib import Path
import re
from validate_release import (PAPER, ROOT, SOURCE, BIB, INDEX, MAPPINGS,
                              references, visible, passage, V1, scan)

CHECKS = ROOT / 'verification'
SCRIPTS = ROOT / 'scripts'
tex = SOURCE.read_text()
lines = tex.splitlines()
body = visible(SOURCE.read_bytes())
keys = references(body)
compiled = {t['name']: t for t in map(json.loads, INDEX.read_text().splitlines())}
original = dict(r.split('|') for r in (CHECKS/'v1-keys.tsv').read_text().splitlines())
assert set(original) == V1
# Comments, author sign-off, the revision token and OTP are never part of these records.
rows, spans, direct = {}, {}, set()
for file in ['claims.tsv', 'extra.tsv', 'supplement.tsv', 'catalogue.tsv']:
    for line in (SCRIPTS/file).read_text().splitlines():
        if line.startswith('#') or not line.strip():
            continue
        key, interval, decl, deps, statement, assumptions, test, bg = line.split('|')
        lo, hi = map(int, interval.split('-'))
        quote = '\n'.join(lines[lo-1:hi]).strip()
        assert key not in rows and all((statement,assumptions,test,decl))
        assert set(bg.split()) <= keys and 'Obstructions.'+decl in compiled, key
        # Restrict excerpts to the sentence or display supporting each assertion.
        trims = {
            'descent-closure': (None,'Traversing the second'), 'inverse-endpoint': ('If the target',None),
            'parity-execution': ('For a nested split','The endpoint guard'), 'facet-necessity': ('In every realization', None),
            'floor-error': ('At sample', 'Thus a tied pair'),
            'suffix-chart': ('For a common',None), 'compatible': (None,'Section~'),
            'tie-rounding': (None,'Translate each'), 'real-scores': (None,'Indeed,'),
            'repeat-arrow': ('We check balance','Similarly,'),
            'cycle': (None,'In the notation'), 'comparison-count': (None,'The eight'),
            'prime-labels': (None,'The support of'), 'restriction-supports': (None,'In every realization'),
            'tensor-transfer': (None,'Theorem~'), 'matrix-rows': ('To construct',None),
            'chart-execution': (None,'Erasing a'), 'cycle-erasure': ('Erasing a',None),
            'generator-choice': ('If ',None), 'scalar-totals': (None,'In particular'),
            'endpoint-local': ('Taking the',None), 'active-minimum': ('Whenever a plan','Taking the'),
            'facet-cover': (None,'Thus the minimum'), 'future-output': (None,'An integral move'),
            'clock-limit': ('An integral move',None), 'prime-word': (None,'We now construct'),
            'parity-scalar': (None,'A fixed integer-linear'), 'flat-domain': ('From ',None),
            'coordinate-split': ('For a flat split',None), 'nested-domain': ('For a nested split',None),
            'no-tensor': (None,'This comparison'), 'obstruction-supports': (None,'For any integer'),
            'physical-joint': (None,'In either interpretation'),
            'word-weights': ('More generally',None), 'sharp-multiples': ('For any integer',None),
            'integral-exchange': ('An integral move',None),
            'upper-reading': (None,'The first exchange'), 'lower-reading': (None,'The first exchange'),
            'cross-identities': ('The first exchange',None), 'shortest-words': (None,'This proof'),
            'parity-flat-merge': ('For a flat split',None),
        }
        start, end = trims.get(key,(None,None))
        if start: quote = quote[quote.index(start):]
        if end: quote = quote[:quote.index(end)]
        row = dict(key=key, statement=statement, quote=quote.strip(), dependencies=deps.split(),
                   assumptions=[assumptions], declaration='Obstructions.'+decl, invalidated_by=test)
        if bg: row['background'] = bg.split()
        a,b = passage(row, body)
        spans[key] = (body.count(b'\n',0,a)+1,body.count(b'\n',0,b)+1,a,b)
        assert lo <= spans[key][0] <= spans[key][1] <= hi, key
        rows[key] = row
        if file=='claims.tsv': direct.add(key)

# These are dependencies between conclusions in the exposition. They are
# separate from the kernel's transitive axiom check and import graph.
links = {
 'descent-closure':'valuation-order valuation-ratio adjacent-rows',
 'word-divisor':'least-word', 'physical-converse':'prime-labels exact-word-supports joint-first sharp-weights',
 'real-scores':'products-to-scores scores-to-products',
 'cancellation':'integer-cancellation real-scores', 'category-equations':'assembled-edges',
 'tensor-deletion':'cycle proper-witness cancellation', 'cycle-erasure':'cycle-sublist simple-catalogue',
 'generators':'matrix-rows residue-generators', 'matrix-rows':'common-denominator',
 'scalar-totals':'physical-plan route-weight weight-plan bezout',
 'scalar-local':'scalar-totals common-primes route-prime',
 'endpoint-local':'generators scalar-local cycle-erasure walk-local',
 'active-minimum':'active-budget', 'facet-minimum':'facet-cover facet-budget',
 'suffix-chart':'suffix-product recursive-row adjacent-rows register-inverse reading-uniqueness',
 'word-clearing':'sort-clearing valuation-order descent-closure',
 'prime-word':'word-clearing physical-run compatible', 'signed-transport':'signed-words prime-word register-sum future-output',
 'uniform-reversal':'suffix-chart compatible triple-compatible odds-uniformity upper-reading lower-reading',
 'word-weights':'unsplit-reversal cross-identities uniform-reversal',
 'integral-reversal':'numerical-first numerical-upper numerical-lower forced-exchange',
 'endpoint-split':'integral-reversal numerical-pair',
 'physical-supports':'word-weights physical-joint joint-first word-support-test word-denominators',
 'no-tensor':'physical-facets tensor-deletion',
}
for k,deps in links.items(): rows[k]['dependencies']=deps.split()
graph = {k:r['dependencies'] for k,r in rows.items()}
order = list(graphlib.TopologicalSorter(graph).static_order())
assert set(order)==set(rows),set(order)-set(rows)
direct.difference_update('''repeat-arrow table-strict transversals unit-test prime-labels general-vertices
generator-choice swap-inverse clock-limit tensor-transfer least-weight'''.split())
direct.update('''physical-joint sharp-weights obstruction-supports parity-execution
inverse-endpoint word-clearing overlapping-cover descent-closure catalogue-minimum'''.split())
assert V1<=direct<=rows.keys() and len(direct)==64
def frontier(k):
    for dep in graph[k]:
        if dep in direct: yield dep
        else: yield from frontier(dep)
selected=[dict(rows[k],dependencies=list(dict.fromkeys(frontier(k)))) for k in order if k in direct]
def save(path,data):
    text=json.dumps(data,ensure_ascii=False,indent=2)+'\n'
    scan(text,path)
    path.write_text(text)
save(MAPPINGS,selected)

title=re.search(r'\\newcommand\{\\fulltitle\}\{([^}]+)',tex)[1]
sha=re.search(r'/tree/([a-f0-9]{40})',tex)[1]
abstract=tex.split(r'\begin{abstract}')[1].split(r'\end{abstract}')[0].strip()
abstract='\n\n'.join(' '.join(t.splitlines()) for t in abstract.split('\n\n'))
abstract=abstract.replace(r'\(','').replace(r'\)','').replace(r'\times',' × ')
meta=json.loads((SCRIPTS/'edition.json').read_text())
assert sha==meta['source_commit_sha'] and sha in tex and sha!=meta['pdf_commit']
payload=dict(meta, title=title,abstract=abstract,manuscript_text=tex,bibtex_text=BIB.read_text(),
             claim_mappings=selected)
save(CHECKS/'revision.json',payload)

builder = []
put=builder.append
put('# Version 2 claim correspondence\n')
put(f'All {len(rows)} entries below resolve in the [compiled index](declarations.jsonl) at '
    f'[the citation commit]({meta["source_repo_url"]}/tree/{sha}). '
    f'The 64 rows marked **Direct** are selected for the [revision form](../paper/claims.json). '
    'Other rows record supporting results in this repository. See the [hosted record](HOSTED.md) for individual journal outcomes. '
    'The status column records the local proof audit. No mathematical gap is identified within the hypotheses printed for a row.\n')
put('Passages link to the exact source lines. Byte ranges are zero-based, end exclusive, UTF-8. '
    'Each entry gives its mathematical reading, assumptions, prerequisites and the compiled Lean type with explicit quantifiers. '
    'Lean may suppress proof arguments in its pretty printer. The linked file defines every predicate. '
    'Prerequisites refer to manuscript results. The form contracts paths through supporting rows to the nearest other selected keys. '
    'The claim map distinguishes mathematical assertions from cited history, hardware interpretation, definitions and open questions. '
    'The existence of a longer reversal requiring three active branches is open. The tableau result concerns the printed tests under reranking. '
    'It makes no claim to a new enumeration.\n')
put('## Numbered results\n')
put('| Result | Direct entries and relevant supporting statements |\n|---|---|')
for label, claimkeys in [
('Lemma 1','cancellation integer-cancellation category-equations'),
('Theorem 2','tensor-deletion cycle row-deletions column-deletions real-scores tensor-products'),
('Theorem 3','restriction-supports family-realization facet-necessity'),
('Corollary 4','vertex-bound eight-routes'),
('Theorem 5','route-weight scalar-totals scalar-local endpoint-local'),
('Corollary 6','facet-cover facet-minimum active-minimum'),
('Lemma 7','forced-exchange swap-inverse future-output'),
('Lemma 8','descent-paths valuation-order descent-closure prime-word signed-transport'),
('Theorem 9','uniform-reversal triple-compatible word-weights sharp-weights'),
('Theorem 10 and Figure 1','integral-reversal endpoint-split sharp-multiples numerical-both numerical-obstruction two-active'),
('Theorem 11','parity-scalar coordinate-split flat-domain nested-domain parity-execution parity-separation parity-all swap-clock'),
('Proposition 12','physical-joint physical-classification physical-supports physical-converse overlapping-cover no-tensor')]:
    put('| '+label+' | '+' · '.join(f'[{k}](#{k})' for k in claimkeys.split())+' |')
put('\n## The 23 surviving keys\n')
put('All 23 original names [resolved locally at v1](v1-types.log). All had paper-level evidence only. '
    'The 15 automatic entries are accounted for [separately](HISTORY.md). A changed target denotes the stronger or more direct application in this edition.\n')
put('| Key | v1 declaration | Version 2 declaration |\n|---|---|---|')
for k,n in original.items():
    put(f'| [{k}](#{k}) | §{n}§ | §{rows[k]["declaration"]}§ |')
put('\n## Passage index\n')
put('| Entry | Source lines | Local | Selection | Fully qualified declaration and source |\n|---|---:|---|---|---|')
by_source=sorted(rows,key=spans.get)
for k in by_source:
    lo,hi,a,b=spans[k]
    name=rows[k]['declaration']
    lean=compiled[name]['module'].replace('.','/')+'.lean'
    put(f'| [{k}](#{k}) | [{lo}–{hi}](../paper/{SOURCE.name}#L{lo}-L{hi}) | Passed | '
        f'{"Direct" if k in direct else "Supporting"} | [§{name}§](../{lean}) |')
put('\n## Statements and hypotheses\n')
for k in by_source:
    row=rows[k]
    td=compiled[row['declaration']]
    lo,hi,a,b=spans[k]
    put(f'### {k}\n')
    put(row['statement']+'\n')
    put('**Assumptions**  '+' '.join(row['assumptions'])+'\n')
    put('**Prerequisites**  '+(' · '.join(f'[{x}](#{x})' for x in graph[k]) or 'None')+'\n')
    put(f'**Passage**  [{lo}–{hi}](../paper/{SOURCE.name}#L{lo}-L{hi}) · bytes §[{a},{b})§\n')
    put('§§§tex\n'+row['quote']+'\n§§§\n')
    put('§§§lean\n'+td['name']+' :\n'+td['type']+'\n§§§\n')
    put('**Axiom dependencies**  '+(', '.join(td['axioms']) or 'None')+'\n')
(CHECKS/'COVERAGE.md').write_text('\n'.join(builder).replace('§',chr(96)))
print(f'{len(rows)} exact source passages and compiled types, {len(selected)} selected mappings, proof {sha}')
