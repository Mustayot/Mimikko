#!/usr/bin/env python3
"""Regenerate the deobfuscation artefacts for the archived build.

Extracts the obfuscated-to-original class-name mapping from the ``.source`` and
``.class`` attributes that ProGuard left behind in the archived apktool tree, and
optionally rebuilds the deobfuscated "shadow" Java tree from a jadx output tree.

The rules implemented here are documented in ``data/mappings/deobfuscation-rules.md``:

    G1  a top-level class is named after its own ``.source`` when that value is a
        valid Java identifier plus ``.java``;
    G2  an inner class inherits the recovered name of its outer class and keeps
        its own obfuscated suffix;
    G3  the outer class is resolved through the ``.class`` descriptor, not through
        the on-disk file stem, because apktool renames reserved DOS device names
        (``aux.smali`` becomes ``aux#.smali``).

Subcommands
-----------
``map``      write ``class-name-map.json`` and ``class-name-index.md``
``shadow``   rebuild the deobfuscated Java tree (rules S1/S2)
``verify``   re-read every ``.source`` and check the map against it

Usage
-----
    python tools/analysis/deobfuscation-map.py map \
        --decoded archived/decoded \
        --out-json data/mappings/class-name-map.json

    python tools/analysis/deobfuscation-map.py verify \
        --decoded archived/decoded --map data/mappings/class-name-map.json

Requires: Python 3.9+. No third-party packages.

The ``shadow`` subcommand additionally requires a jadx output tree, which is not
distributed with this repository; see ``docs/development/external-assets-and-dependencies.md``.
"""

from __future__ import annotations

import argparse
import collections
import datetime
import json
import os
import re
import shutil
import sys

DEX_DIRS = ("smali", "smali_classes2", "smali_classes3", "smali_classes4")
CLASS_RE = re.compile(r'^\.class\s+.*?(L[^;\s]+;)', re.MULTILINE)
SOURCE_RE = re.compile(r'^\.source\s+"(.+?)"\s*$', re.MULTILINE)
VALID_SOURCE = re.compile(r'^[A-Za-z_][A-Za-z0-9_]*\.java$')
RESERVED = {
    'con', 'prn', 'aux', 'nul',
    *(f'com{i}' for i in range(1, 10)),
    *(f'lpt{i}' for i in range(1, 10)),
}

SCHEMA_VERSION = 1


def read_head(path: str, limit: int = 200_000) -> str:
    with open(path, encoding='utf-8', errors='replace') as fh:
        return fh.read(limit)


def scan_decoded(decoded: str) -> list[dict]:
    """Return one record per ``def/*.smali`` class found in the apktool tree."""
    records = []
    for dex in DEX_DIRS:
        root = os.path.join(decoded, dex, 'def')
        if not os.path.isdir(root):
            continue
        for name in sorted(os.listdir(root)):
            if not name.endswith('.smali'):
                continue
            path = os.path.join(root, name)
            head = read_head(path)
            m_class = CLASS_RE.search(head)
            if not m_class:
                continue
            descriptor = m_class.group(1)
            m_source = SOURCE_RE.search(head)
            records.append({
                'dex': dex,
                'file_stem': name[:-len('.smali')],
                'descriptor': descriptor,
                'class_path': descriptor[1:-1],
                'source_file': m_source.group(1) if m_source else '',
                'size': os.path.getsize(path),
                'smali_path': '%s/%s/def/%s' % ('archived/decoded', dex, name),
            })
    return records


def build_entries(records: list[dict]) -> tuple[list[dict], dict]:
    """Apply G1/G2/G3 and return the recovered entries plus statistics."""
    by_descriptor = {r['descriptor']: r for r in records}
    all_stems = {r['file_stem'] for r in records}

    high = {}
    for r in records:
        if '$' in r['class_path']:
            continue
        if VALID_SOURCE.match(r['source_file']):
            high[r['descriptor']] = r['source_file'][:-len('.java')]

    entries = []
    descriptor_join_only = 0
    for r in records:
        original = None
        source = None
        confidence = None
        if '$' in r['class_path']:
            head = 'L' + r['class_path'].split('$', 1)[0] + ';'
            suffix = r['class_path'].split('$', 1)[1]
            base = high.get(head)
            if base:
                original = base + '$' + suffix
                source = 'outer-source-file-attribute'
                confidence = 'medium'
                # G3: a naive join on the file stem looks for "<head>.smali". When that
                # file does not exist (apktool sanitised a reserved device name) the
                # descriptor was the only way to find the outer class.
                stem_head = r['file_stem'].split('$', 1)[0]
                if stem_head not in all_stems:
                    descriptor_join_only += 1
        else:
            base = high.get(r['descriptor'])
            if base:
                original = base
                source = 'source-file-attribute'
                confidence = 'high'
        if not original:
            continue
        entries.append({
            'obfuscated': 'def/' + r['file_stem'],
            'original': original,
            'source': source,
            'confidence': confidence,
            'dex': r['dex'],
            'file_stem': r['file_stem'],
            'smali_path': r['smali_path'],
            'source_file': r['source_file'],
            'descriptor': r['descriptor'],
            'size': r['size'],
        })

    names = collections.Counter(e['original'] for e in entries)
    counts = {
        'def_classes_total': len(records),
        'with_original': len(entries),
        'without_original': len(records) - len(entries),
        'recovery_rate_percent': round(100.0 * len(entries) / len(records), 2) if records else 0.0,
        'confidence_high': sum(1 for e in entries if e['confidence'] == 'high'),
        'confidence_medium': sum(1 for e in entries if e['confidence'] == 'medium'),
        'distinct_original_names': len(names),
        'names_shared_by_multiple_classes': sum(1 for v in names.values() if v > 1),
        'recovered_only_by_descriptor_join': descriptor_join_only,
        'reserved_name_sanitized_entries': sum(
            1 for r in records
            if r['file_stem'].endswith('#') and r['file_stem'][:-1].lower() in RESERVED),
    }
    return entries, counts


def write_map(entries, counts, out_json, out_index, out_tsv):
    payload = {
        'schema_version': SCHEMA_VERSION,
        'generated': datetime.date.today().isoformat(),
        'generator': 'tools/analysis/deobfuscation-map.py map',
        'obfuscated_package': 'def',
        'counts': counts,
        'entries': sorted(entries, key=lambda e: (e['dex'], e['obfuscated'])),
    }
    os.makedirs(os.path.dirname(os.path.abspath(out_json)), exist_ok=True)
    with open(out_json, 'w', encoding='utf-8', newline='\n') as fh:
        json.dump(payload, fh, ensure_ascii=False, indent=1)
        fh.write('\n')
    print('wrote %s (%d entries)' % (out_json, len(entries)))

    if out_tsv:
        with open(out_tsv, 'w', encoding='utf-8', newline='\n') as fh:
            fh.write('obfuscated\toriginal\tconfidence\tdex\tdescriptor\n')
            for e in payload['entries']:
                fh.write('%s\t%s\t%s\t%s\t%s\n' % (
                    e['obfuscated'], e['original'], e['confidence'], e['dex'], e['descriptor']))
        print('wrote %s' % out_tsv)

    if out_index:
        names = collections.Counter(e['original'] for e in entries)
        lines = [
            '# Recovered class-name index',
            '',
            'Generated by `tools/analysis/deobfuscation-map.py map` from the `.source` and',
            '`.class` attributes of `archived/decoded`. Do not edit by hand.',
            '',
            '## Summary',
            '',
            '| Measure | Value |',
            '| --- | --- |',
        ]
        for key, value in counts.items():
            lines.append('| `%s` | %s |' % (key, value))
        lines += [
            '',
            'A recovered name is a search hint, not a key: %d names are claimed by more'
            % counts['names_shared_by_multiple_classes'],
            'than one class. Always confirm a class through its `descriptor` and `dex`.',
            '',
            '## Entries',
            '',
            '| Obfuscated | Recovered | Confidence | Dex | Descriptor |',
            '| --- | --- | --- | --- | --- |',
        ]
        for e in payload['entries']:
            lines.append('| `%s` | `%s` | %s | %s | `%s` |' % (
                e['obfuscated'], e['original'], e['confidence'], e['dex'], e['descriptor']))
        lines += ['', '## Sources', '',
                  '- `archived/decoded/{smali,smali_classes2,smali_classes3,smali_classes4}/def/*.smali`',
                  '']
        os.makedirs(os.path.dirname(os.path.abspath(out_index)), exist_ok=True)
        with open(out_index, 'w', encoding='utf-8', newline='\n') as fh:
            fh.write('\n'.join(lines))
        print('wrote %s' % out_index)


def cmd_map(args):
    records = scan_decoded(args.decoded)
    if not records:
        print('error: no def/*.smali classes found under %s' % args.decoded, file=sys.stderr)
        return 1
    entries, counts = build_entries(records)
    write_map(entries, counts, args.out_json, args.out_index, args.out_tsv)
    for key, value in counts.items():
        print('  %-38s %s' % (key, value))
    return 0


def cmd_verify(args):
    with open(args.map, encoding='utf-8') as fh:
        payload = json.load(fh)
    records = scan_decoded(args.decoded)
    entries, counts = build_entries(records)
    fresh = {(e['dex'], e['obfuscated']): e for e in entries}
    stored = {(e['dex'], e['obfuscated']): e for e in payload['entries']}
    problems = 0
    for key in sorted(set(stored) - set(fresh)):
        print('only in stored map: %s' % (key,))
        problems += 1
    for key in sorted(set(fresh) - set(stored)):
        print('only in fresh scan: %s' % (key,))
        problems += 1
    for key in sorted(set(stored) & set(fresh)):
        if stored[key]['original'] != fresh[key]['original']:
            print('name mismatch %s: stored=%r fresh=%r'
                  % (key, stored[key]['original'], fresh[key]['original']))
            problems += 1
    stored_counts = payload.get('counts', {})
    for key, value in counts.items():
        if key in stored_counts and stored_counts[key] != value:
            print('count mismatch %s: stored=%r fresh=%r' % (key, stored_counts[key], value))
            problems += 1
    print('entries: stored=%d fresh=%d' % (len(stored), len(fresh)))
    print('RESULT: %s (%d problems)' % ('PASS' if problems == 0 else 'FAIL', problems))
    return 0 if problems == 0 else 2


MASK_TOKEN = '\x01'


def mask_noncode(text: str) -> tuple[str, list[str]]:
    """Blank out comments and literals, returning the masked text and the removed spans."""
    out = list(text)
    i, n = 0, len(text)
    while i < n:
        c = text[i]
        if c == '/' and i + 1 < n and text[i + 1] == '/':
            j = text.find('\n', i)
            j = n if j < 0 else j
            for k in range(i, j):
                out[k] = MASK_TOKEN
            i = j
        elif c == '/' and i + 1 < n and text[i + 1] == '*':
            j = text.find('*/', i + 2)
            j = n if j < 0 else j + 2
            for k in range(i, j):
                if text[k] != '\n':
                    out[k] = MASK_TOKEN
            i = j
        elif c in '"\'':
            quote = c
            j = i + 1
            while j < n:
                if text[j] == '\\':
                    j += 2
                    continue
                if text[j] == quote or text[j] == '\n':
                    break
                j += 1
            for k in range(i + 1, min(j, n)):
                out[k] = MASK_TOKEN
            i = j + 1
        else:
            i += 1
    return ''.join(out), []


KEYWORDS = ('class', 'interface', 'enum', 'extends', 'implements', 'new',
            'instanceof', 'throws', 'catch', 'import')


def build_rewrite_pattern(name_map: dict[str, str]):
    """Compile one alternation covering rules S1 (``def.<obf>``) and S2 (keyword + name).

    A single scan keeps the whole rewrite linear in the file size; iterating the
    name table per file would be O(names x bytes) and is far too slow on a
    7,639-file tree.
    """
    names = sorted((n for n in name_map if n), key=len, reverse=True)
    if not names:
        return None
    alt = '|'.join(re.escape(n) for n in names)
    pattern = (
        r'(?<![\w$.])(?:'
        r'def\.(?P<s1>' + alt + r')'
        r'|(?P<kw>' + '|'.join(KEYWORDS) + r')(?P<ws>\s+)(?P<s2>' + alt + r')'
        r')(?![\w$])'
    )
    return re.compile(pattern)


def rewrite_source(text: str, name_map: dict[str, str], pattern) -> tuple[str, int]:
    if pattern is None:
        return text, 0
    masked, _ = mask_noncode(text)
    edits = []
    for m in pattern.finditer(masked):
        if m.group('s1') is not None:
            replacement = 'def.' + name_map[m.group('s1')]
        else:
            replacement = m.group('kw') + m.group('ws') + name_map[m.group('s2')]
        edits.append((m.start(), m.end(), replacement))
    if not edits:
        return text, 0
    result = []
    cursor = 0
    for start, end, replacement in edits:
        if start < cursor:
            continue
        result.append(text[cursor:start])
        result.append(replacement)
        cursor = end
    result.append(text[cursor:])
    return ''.join(result), len(edits)


def cmd_shadow(args):
    with open(args.map, encoding='utf-8') as fh:
        payload = json.load(fh)
    name_map = {}
    for e in payload['entries']:
        name_map[e['file_stem']] = e['original']
    # The map is not injective: 65 recovered names are claimed by more than one
    # class. Resolve deterministically in (dex, obfuscated) order: the first
    # claimant keeps the plain recovered name, every later claimant appends its
    # own obfuscated stem. Without this, one class would silently overwrite
    # another and the tree would lose files.
    file_names = {}
    taken = set()
    for e in sorted(payload['entries'], key=lambda e: (e['dex'], e['obfuscated'])):
        stem = e['file_stem']
        candidate = e['original']
        if candidate in taken:
            candidate = '%s$%s' % (e['original'], stem)
        taken.add(candidate)
        file_names[stem] = candidate
        # apktool sanitises reserved DOS device names by appending "#" to the file
        # stem, but a jadx tree keeps the plain name. Accept both spellings.
        if stem.endswith('#'):
            file_names.setdefault(stem[:-1], candidate)
    pattern = build_rewrite_pattern(name_map)
    if not os.path.isdir(args.decompiled):
        print('error: jadx tree not found at %s' % args.decompiled, file=sys.stderr)
        return 1
    if os.path.exists(args.out):
        if not args.force:
            print('error: output %s exists; pass --force to replace it' % args.out, file=sys.stderr)
            return 1
        shutil.rmtree(args.out)
    copied = renamed = rewritten = 0
    for dirpath, _dirnames, filenames in os.walk(args.decompiled):
        rel = os.path.relpath(dirpath, args.decompiled)
        target_dir = os.path.join(args.out, rel) if rel != '.' else args.out
        os.makedirs(target_dir, exist_ok=True)
        in_def = os.path.basename(dirpath) == 'def'
        for name in filenames:
            src = os.path.join(dirpath, name)
            out_name = name
            if in_def and name.endswith('.java'):
                stem = name[:-len('.java')]
                if stem in file_names:
                    out_name = file_names[stem] + '.java'
                    if out_name != name:
                        renamed += 1
            if name.endswith('.java'):
                with open(src, encoding='utf-8', errors='replace') as fh:
                    text = fh.read()
                new_text, hits = rewrite_source(text, name_map, pattern)
                if hits:
                    rewritten += 1
                    text = new_text
                target = os.path.join(target_dir, out_name)
                # Never let one class silently overwrite another: the map is fuzzy
                # and two obfuscated classes may resolve to the same file stem.
                suffix = 2
                while os.path.exists(target):
                    base = out_name[:-len('.java')]
                    target = os.path.join(target_dir, '%s$%d.java' % (base, suffix))
                    suffix += 1
                with open(target, 'w', encoding='utf-8', newline='\n') as fh:
                    fh.write(text)
            else:
                shutil.copy2(src, os.path.join(target_dir, out_name))
            copied += 1
    print('files written : %d' % copied)
    print('files renamed : %d' % renamed)
    print('files rewritten: %d' % rewritten)
    print('output        : %s' % args.out)
    return 0


def main(argv=None):
    parser = argparse.ArgumentParser(
        description='Regenerate the deobfuscation class-name map for the archived build.',
        formatter_class=argparse.RawDescriptionHelpFormatter,
        epilog=__doc__)
    sub = parser.add_subparsers(dest='command', required=True)

    p_map = sub.add_parser('map', help='write class-name-map.json and the human index')
    p_map.add_argument('--decoded', required=True, help='apktool project root, e.g. archived/decoded')
    p_map.add_argument('--out-json', default='data/mappings/class-name-map.json')
    p_map.add_argument('--out-index', default='data/mappings/class-name-index.md')
    p_map.add_argument('--out-tsv', default=None)
    p_map.set_defaults(func=cmd_map)

    p_ver = sub.add_parser('verify', help='re-scan the tree and check a stored map')
    p_ver.add_argument('--decoded', required=True)
    p_ver.add_argument('--map', default='data/mappings/class-name-map.json')
    p_ver.set_defaults(func=cmd_verify)

    p_sh = sub.add_parser('shadow', help='rebuild the deobfuscated Java tree (needs a jadx tree)')
    p_sh.add_argument('--decompiled', required=True, help='jadx output tree (not in this repository)')
    p_sh.add_argument('--map', default='data/mappings/class-name-map.json')
    p_sh.add_argument('--out', required=True)
    p_sh.add_argument('--force', action='store_true', help='replace an existing output directory')
    p_sh.set_defaults(func=cmd_shadow)

    args = parser.parse_args(argv)
    return args.func(args)


if __name__ == '__main__':
    sys.exit(main())
