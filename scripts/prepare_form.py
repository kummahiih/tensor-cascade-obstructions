#!/usr/bin/env python3
"""Populate the Version 2 author form in an isolated browser. Never submit.

For an offline regression test, pass --test-html with a saved, public copy
of the revision form. All external connections are blocked in test mode.
Otherwise leave the live page to the author until they close its window.
"""
import argparse
import hashlib
import json
from pathlib import Path
from playwright.sync_api import sync_playwright

ROOT = Path(__file__).resolve().parents[1]
URL = 'https://certxiv.org/revise/certxiv:2612.00183'
DATA = json.loads((ROOT/'verification/revision.json').read_text())
PDF = ROOT/'paper/tensor-cascade-obstructions-v2.pdf'
DIGEST = 'b305ba4dbd1f35aae9dc7a93476001d06a5ef0326f99df40a5060c96b67e266b'


def require(condition, what):
    if not condition:
        raise RuntimeError(what)


def populate(page):
    require('for certxiv:2612.00183' in page.locator('h1').inner_text() and
            'v2' in page.locator('h1').inner_text(), 'Unexpected article or edition')
    require(page.locator('#revise-form').get_attribute('action') ==
            '/api/v1/papers/certxiv:2612.00183/revise', 'Unexpected destination')
    require(page.locator('#mapping-rows fieldset').count() == 0,
            'Already populated form. Leave prior work untouched.')
    require(DATA['base_version']==1 and DATA['allow_social_reposting'] is False,
            'Version or sharing mismatch')
    require(hashlib.sha256(PDF.read_bytes()).hexdigest()==DIGEST, 'Wrong PDF')
    require(DATA['manuscript_text']==(ROOT/'paper/tensor-cascade-obstructions.tex').read_text()
            and DATA['bibtex_text']==(ROOT/'paper/references.bib').read_text()
            and DATA['claim_mappings']==json.loads((ROOT/'paper/claims.json').read_text()),
            'The form data and the paper differ')
    p = DATA['ai_provenance']
    fields = {'notes':DATA['revision_notes'], 'title':DATA['title'],
              'repo':DATA['source_repo_url'], 'commit':DATA['source_commit_sha'],
              'abs':DATA['abstract'], 'body':DATA['manuscript_text'],
              'plain':DATA['plain_summary'], 'keywords':', '.join(DATA['keywords']),
              'models':', '.join(p['models']), 'role':p['human_role'],
              'bib':DATA['bibtex_text']}
    for suffix,value in fields.items():
        page.locator('#rv-'+suffix).fill(value)
    page.locator('#rv-tcb').select_option(value=DATA['requested_tcb'])
    page.locator('#rv-pdf-file').set_input_files(PDF)
    page.locator('#s-social-sharing').uncheck()
    if not page.locator('#add-claim-mapping').is_visible():
        page.locator('#claim-mappings summary').click()
    for i,claim in enumerate(DATA['claim_mappings']):
        page.locator('#add-claim-mapping').click()
        row = page.locator('#mapping-rows fieldset').nth(i)
        for k,v in claim.items():
            if k=='dependencies' and not v:
                row.locator('[data-none]').check()
                continue
            if isinstance(v,list):
                v=('\n' if k=='assumptions' else ', ').join(v)
            row.locator('[data-field="'+k+'"]').fill(str(v))
    for suffix,value in {**fields,'tcb':DATA['requested_tcb']}.items():
        require(page.locator('#rv-'+suffix).input_value()==value, suffix)
    # Read back the public controls without inspecting any authentication data.
    actual=page.locator('#mapping-rows fieldset').evaluate_all("""rows => rows.map(row=>{
        const values = {};
        for (const ctrl of row.querySelectorAll('[data-field]')) {
            const k = ctrl.dataset.field, v = ctrl.value;
            if (k === 'dependencies' && ctrl.disabled) values[k] = [];
            else if (!v) continue;
            else if (['background','references','dependencies','assumptions'].includes(k))
                values[k] = v.split(k === 'assumptions' ? '\\n' : ',').map(t=>t.trim());
            else values[k] = k === 'occurrence' ? Number(v) : v;
        }
        return values;
    })""")
    require(actual==DATA['claim_mappings'], 'Claim readback mismatch')
    require(not page.locator('#rv-terms').is_checked() and
            not page.locator('#s-social-sharing').is_checked(), 'Author options changed')
    require(page.locator('#revise-form input:invalid:not(#rv-token):not(#rv-terms), '
                          '#revise-form textarea:invalid').count()==0,'Invalid article fields')
    selected=page.locator('#rv-pdf-file').evaluate(
        'el=>Array.from(el.files, f=>[f.name, f.size])')
    require(selected==[[PDF.name,PDF.stat().st_size]], 'PDF selection mismatch')
    require(not page.locator('#rv-pdf-warn').inner_text().strip(),'PDF warning')
    print(f'{len(fields)+1} article fields matched including the proof SHA and TCB-0.')
    print(f'{len(actual)} claim rows matched the JSON, including optional and empty fields.')
    print(f'PDF selected, {PDF.name}, {PDF.stat().st_size} bytes, SHA-256 {DIGEST}.')
    print('Social sharing and agreement unchecked. No code sent or submission made.')
    page.locator('#rv-notes').scroll_into_view_if_needed()


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--test-html',type=Path)
    parser.add_argument('--chromium',type=Path)
    args=parser.parse_args()
    with sync_playwright() as pw:
        browser=pw.chromium.launch(headless=bool(args.test_html),executable_path=args.chromium)
        page=browser.new_page()
        page.set_default_timeout(10000)
        if args.test_html:
            print('Offline browser regression using saved public revision HTML. Network requests blocked.')
            page.route('**/*',lambda route:route.abort())
            page.set_content(args.test_html.read_text(),wait_until='domcontentloaded')
        else:
            page.goto(URL,wait_until='domcontentloaded')
            require(page.url==URL,'The journal did not open the expected form.')
        populate(page)
        if not args.test_html:
            print('Review the form in the browser. Closing the window discards unsent edits.')
            page.wait_for_event('close',timeout=0)
        browser.close()


if __name__=='__main__':
    main()
