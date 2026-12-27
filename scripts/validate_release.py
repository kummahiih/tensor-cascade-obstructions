#!/usr/bin/env python3
"""Read-only local checks for the Version 2 package.

Run python3 scripts/validate_release.py from a checkout. The Python code uses
only the standard library. PDF extraction requires Poppler's pdfinfo and
pdftotext. Compare printed byte ranges with the journal's revision preview.
"""
from collections import Counter
import graphlib
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import unicodedata

ROOT = Path(__file__).resolve().parents[1]
PAPER = ROOT / "paper"
SOURCE = PAPER / "tensor-cascade-obstructions.tex"
PDF = PAPER / "tensor-cascade-obstructions-v2.pdf"
BIB = PAPER / "references.bib"
MAPPINGS = PAPER / "claims.json"
INDEX = ROOT / "verification" / "declarations.jsonl"
V1 = set("""
cancellation tensor-deletion restriction-supports vertex-bound route-weight
scalar-totals scalar-local facet-cover forced-exchange descent-paths
uniform-reversal integral-reversal coordinate-split flat-domain nested-domain
parity-separation category-equations facet-necessity eight-routes endpoint-split
sharp-multiples parity-scalar swap-clock
""".split())
AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
REQUIRED = {"key", "statement", "quote", "dependencies", "assumptions",
            "declaration", "invalidated_by"}
OPTIONAL = {"references", "background", "occurrence"}
BAD_LABEL = re.compile(
    r"(?<![a-z])(?:d\s*r\s*a\s*f\s*t(?:s|watermark|copy|mode)?|preliminary|"
    r"work[\s_-]+in[\s_-]+progress|not[\s_-]+for[\s_-]+distribution|"
    r"uncorrected[\s_-]+proof|proof[\s_-]+copy)(?![a-z])|\\SetWatermark\w*",
    re.I,
)


def require(condition, message):
    if not condition:
        raise ValueError(message)


def unique(items, where):
    counts = Counter(items)
    duplicates = sorted(k for k, count in counts.items() if count > 1)
    require(not duplicates, f"{where} has duplicates {duplicates}")
    return set(counts)


def read_object(pairs):
    unique((key for key, _ in pairs), "JSON object")
    return dict(pairs)


def nonempty(x):
    return isinstance(x, str) and bool(x.strip())


def strings(values, where):
    require(isinstance(values, list) and all(map(nonempty, values)),
            f"{where} must be a list of nonempty strings")
    return unique(values, where)


def scan(text, where):
    match = BAD_LABEL.search(unicodedata.normalize("NFKC", text))
    require(match is None, f"{where} contains an unwanted publication label")


def visible(raw):
    """Mask TeX comments without changing any UTF-8 offsets or line endings."""
    require(b"\0" not in raw, "NUL in manuscript")
    out = bytearray(raw)
    for mark in re.finditer(rb"%", raw):
        i = mark.start()
        if out[i] == 0:
            continue
        j = i
        while j > 0 and raw[j - 1] == 92:
            j -= 1
        if (i - j) % 2 == 0:
            end = raw.find(b"\n", i)
            end = len(raw) if end < 0 else end
            out[i:end] = b"\0" * (end - i)
    return bytes(out)


def passage(row, source):
    key, q = row["key"], row["quote"].encode("utf-8")
    require(b"\0" not in q and len(q) <= 1024, f"{key} invalid quote ({len(q)} bytes)")
    hits, start = [], 0
    while True:
        i = source.find(q, start)
        if i < 0:
            break
        hits.append(i)
        start = i + len(q)
    require(hits, f"{key} no exact uncommented source match")
    require(len(hits) == 1 or "occurrence" in row,
            f"{key} has {len(hits)} matches and needs occurrence")
    occurrence = row.get("occurrence", 1)
    require(type(occurrence) is int and 1 <= occurrence <= len(hits),
            f"{key} invalid occurrence {occurrence!r} of {len(hits)}")
    a = hits[occurrence - 1]
    return a, a + len(q)


def commands(text, names):
    # Literal commands used in this manuscript, including optional locators.
    pattern = (r"\\(?:" + names + r")\*?\s*(?:\[[^\]]*\]\s*)*\{([^{}]*)\}")
    return [k.strip() for arg in re.findall(pattern, text) for k in arg.split(",")]


def references(source):
    text = source.decode("utf-8").replace("\0", "")
    labels = unique(commands(text, "label"), "TeX labels")
    refs = commands(text, r"ref|eqref|pageref|autoref|[Cc]ref|nameref|vref")
    unknown = set(refs) - labels
    require(not unknown, f"Undefined TeX cross-references {sorted(unknown)}")
    require("references" in commands(text, "bibliography"),
            "The manuscript does not load references.bib")
    entries = re.findall(r"(?im)^\s*@([a-z]+)\s*[{(]\s*([^,\s]+)\s*,",
                         BIB.read_text(encoding="utf-8"))
    keys = unique((key for kind, key in entries
                   if kind.lower() not in {"string", "preamble", "comment"}), "BibTeX keys")
    cites = commands(text, r"[Cc]ite[tp]?|parencite|textcite|autocite|nocite")
    require(keys and cites, "Missing bibliography or in-text citations")
    unknown = set(cites) - keys
    require(not unknown, f"Unknown citation keys {sorted(unknown)}")
    unused = keys - set(cites)
    require(not unused, f"Uncited bibliography entries {sorted(unused)}")
    print(f"{len(labels)} labels, {len(refs)} cross-references, "
          f"{len(keys)} bibliography entries, {len(cites)} citation keys in use")
    return keys


def inventory():
    names = {}
    for i, line in enumerate(INDEX.read_text(encoding="utf-8").splitlines(), 1):
        row = json.loads(line, object_pairs_hook=read_object)
        require(isinstance(row, dict) and all(nonempty(row.get(k))
                for k in ("name", "module", "type")), f"Bad theorem record on line {i}")
        name = row["name"]
        require(name not in names, f"Duplicate theorem {name}")
        extra = strings(row.get("axioms"), name) - AXIOMS
        require(not extra, f"Unexpected axioms for {name} {sorted(extra)}")
        names[name] = row["module"]
    print(f"{len(names)} public theorems in {len(set(names.values()))} modules with public theorems")
    return names


def claims(source, keys, names):
    rows = json.loads(MAPPINGS.read_text(encoding="utf-8"), object_pairs_hook=read_object)
    require(isinstance(rows, list) and 1 <= len(rows) <= 64,
            "Expected a JSON array with 1 to 64 mappings")
    graph, ranges, targets = {}, {}, set()
    for i, row in enumerate(rows, 1):
        require(isinstance(row, dict), f"Mapping {i} must be an object")
        missing, extra = REQUIRED - row.keys(), row.keys() - REQUIRED - OPTIONAL
        require(not missing and not extra,
                f"Mapping {i} missing {sorted(missing)}, unexpected {sorted(extra)}")
        for field in ("key", "statement", "quote", "declaration", "invalidated_by"):
            require(nonempty(row[field]), f"Mapping {i} requires nonempty {field}")
        key, name = row["key"], row["declaration"]
        require(key == key.strip() and key not in graph, f"Invalid or duplicate key {key!r}")
        require(name in names, f"{key} unresolved public theorem {name!r}")
        targets.add(name)
        graph[key] = strings(row["dependencies"], f"{key}.dependencies")
        strings(row["assumptions"], f"{key}.assumptions")
        for field in ("references", "background"):
            unknown = strings(row.get(field, []), f"{key}.{field}") - keys
            require(not unknown, f"{key}.{field} unknown BibTeX keys {sorted(unknown)}")
        ranges[key] = passage(row, source)
    require(V1 <= graph.keys(), f"Missing v1 keys {sorted(V1 - graph.keys())}")
    for key, deps in graph.items():
        missing = deps - graph.keys()
        require(not missing, f"{key} missing dependencies {sorted(missing)}")
    list(graphlib.TopologicalSorter(graph).static_order())
    print(f"{len(rows)} mappings, {len(V1)} retained keys, {len(targets)} distinct targets, "
          f"{sum(map(len, graph.values()))} acyclic dependency links")
    print("Claim key, UTF-8 byte interval [start,end), fully qualified declaration")
    for row in rows:
        a, b = ranges[row["key"]]
        print(f'{row["key"]} [{a},{b}) {row["declaration"]}')


def extract(*args):
    result = subprocess.run(args, capture_output=True, env={**os.environ, "LC_ALL": "C"})
    require(result.returncode == 0, f"{args[0]} failed {result.stderr.decode(errors='replace')}")
    return result.stdout.decode("utf-8")


def release_files():
    files = [p for p in PAPER.rglob("*") if p.is_file()]
    files += [p for p in ROOT.iterdir() if p.suffix.lower() in {".md", ".txt"}]
    for path in sorted(files):
        scan(str(path.relative_to(ROOT)), path)
        if path.suffix.lower() in {".md", ".txt", ".tex", ".bib", ".json", ".yaml", ".yml"}:
            scan(path.read_text(encoding="utf-8"), path)
    info = extract("pdfinfo", str(PDF))
    scan(info, "PDF metadata")
    scan(extract("pdfinfo", "-meta", str(PDF)), "PDF XMP")
    text = extract("pdftotext", "-layout", "-enc", "UTF-8", str(PDF), "-")
    scan(text, "PDF text")
    pages = re.search(r"(?m)^Pages:\s*(\d+)", info)
    require(pages and int(pages[1]) > 0 and text.strip(), "Empty or unreadable PDF")
    require(re.search(r"\bVersion\s+2\b", text), "Missing Version 2 in PDF text")
    require("??" not in text and "[?]" not in text, "Unresolved references in PDF text")
    print(f"Checked release names and text, PDF metadata and extracted text ({pages[1]} pages)")


def main():
    raw = SOURCE.read_bytes()
    for path in (SOURCE, BIB, MAPPINGS, INDEX, PDF):
        data = path.read_bytes()
        print(f"{path.relative_to(ROOT)} {len(data)} bytes SHA-256 {hashlib.sha256(data).hexdigest()}")
    source = visible(raw)
    claims(source, references(source), inventory())
    release_files()
    print("Local package checks passed. Visual inspection and journal checks are separate.")


if __name__ == "__main__":
    try:
        main()
    except (OSError, ValueError) as error:
        sys.exit(f"Release validation failed: {error}")
