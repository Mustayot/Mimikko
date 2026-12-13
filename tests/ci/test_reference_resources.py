"""L1 guide and first-use resource probes. Never forward SDK output or dump payloads."""

import hashlib
import os
from pathlib import Path
import re
import sys
import unittest
from xml.etree import ElementTree as ET

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "tools/verification"))
import ci


RES = ci.ROOT / "archived/decoded/res"
L1 = "upstream/official-2.7.6.apk"
# Logical order from the L3 GuideActivity, NOT an assertion about L1 code execution.
PAGES = ("ez", "er", "et", "es", "ex", "ey", "eu", "ew")
FILES = {"layout/" + name: ("",) for name in (*PAGES, "b0", "hv", "lw")}
FILES.update({"layout/az": ("", "-v21"), "xml/g": ("",), "xml/h": ("",),
              "drawable/qk": ("",), "anim/a2": ("",)})
FILES.update({"layout/c0": ("",), "layout/e9": ("",)})
FILES.update({"layout/ay": ("",), "layout/bb": ("",)})
FILES.update({"layout/ei": ("",), "layout/ej": ("",)})
FILES.update({"layout/hw": ("",), "layout/fu": ("",)})
SCALARS = ("integer/ac", "integer/ab", "dimen/dt", "dimen/dc", "dimen/dk", "dimen/dj",
           "color/f0", "color/f1", "color/f2", "color/f3",
           "color/ew", "color/ex", "color/ey", "color/ez",
           "dimen/g_", "dimen/gc", "color/ep", "color/eq", "color/er",
           "dimen/b", "dimen/d", "dimen/mr", "color/lj", "string/a", "string/b", "string/c",
           "color/c4", "color/c_", "color/al", "color/ah", "color/g_", "color/kz", "color/mg",
           "string/h7", "string/h9", "string/a8k", "string/tl", "string/a2m", "string/um", "string/y2",
           "string/r5", "string/r2", "string/r8", "string/r3",
           "string/r7", "string/r_", "string/r6", "string/r4",
           "dimen/hq", "dimen/hr", "dimen/hm", "dimen/hn",
           "dimen/da", "string/ph", "string/g5", "string/g6", "string/g7", "string/g8",
           "string/g9", "string/fd", "string/sm", "string/sz", "string/tk", "string/a9q")


def selected_table(report, names):
    """Select complete aapt2 entries (all configurations), not a substring match."""
    headers = list(re.finditer(r"(?m)^[ \t]*resource (0x[0-9a-fA-F]{8}) (\S+).*$", report))
    entries = {}
    for i, header in enumerate(headers):
        name = header[2].split(":")[-1]
        if name not in names:
            continue
        end = headers[i + 1].start() if i + 1 < len(headers) else len(report)
        rows = tuple(line.strip() for line in report[header.end():end].splitlines()
                     if line.lstrip().startswith("("))
        ci.require(name not in entries and rows, "Ambiguous or empty table entry: " + name)
        entries[name] = header[1], rows
    ci.require(entries.keys() == set(names),
               f"Missing resource table entries: {len(names) - len(entries)}")
    return entries


def check_table(table, public):
    resolved = {}
    for name, (identity, rows) in table.items():
        ci.require(public.get(name) == identity, "Resource ID mismatch: " + name)
        if name in FILES:
            variants = {}
            for row in rows:
                config = re.match(r"^\(([^)]*)\)", row)[1]
                suffix = "" if config in ("", "default") else "-" + config
                # AAPT2 can report a shortened path in the original package.
                paths = re.findall(r'(?<![\w./-])(?:[\w-]+/)+[\w.-]+\.xml\b', row)
                ci.require(len(paths) == 1 and suffix not in variants,
                           f"Missing/ambiguous XML path for {name}: {len(paths)} candidates")
                variants[suffix] = paths[0]
            ci.require(set(variants) == set(FILES[name]),
                       f"Resource qualifiers differ: {name} ({len(rows)} configs)")
            resolved[name] = variants
    return resolved


def check_default_names(tables):
    for table, units in zip(tables, (4, 9)):
        rows = table["string/a8k"][1]
        match = re.fullmatch(r'\(\) "(.*)"', rows[0])
        ci.require(len(rows) == 1 and match and len(match[1].encode("utf-16-le")) == units * 2,
                   "Unexpected guide default name qualifier or length")
        if units == 4:
            ci.require(match[1] == "兽耳桌面", "L1 default is not the original product name")


def xml_projection(report):
    """Ordered hierarchy and typed attributes; source line numbers are not resource semantics."""
    nodes = []
    attrs = []
    for line in report.splitlines():
        match = re.match(r"^(\s*)E:[ \t]*(\S+)", line)
        if match:
            nodes.append((len(match[1]), match[2]))
            attrs.append([])
        elif line.lstrip().startswith("A:"):
            ci.require(nodes, "Attribute before first element")
            value = re.sub(r" \(Raw: .*\)$", "", line.strip())
            # A resolved attribute is keyed by its numeric ID, not a namespace prefix.
            value = re.sub(r"^A: [^=]*?(\(0x[0-9a-fA-F]{8}\)=)", r"A: \1", value)
            attrs[-1].append(value)
    ci.require(nodes and any(attrs), "Incomplete XML tree")
    return [(node, sorted(values)) for node, values in zip(nodes, attrs)]


def check_structure(left, right, archived):
    left, right = xml_projection(left), xml_projection(right)
    ci.require([node[1] for node, _ in left] == [el.tag for el in archived.iter()],
               "Element order differs from archived XML")
    ci.require([node for node, _ in left] == [node for node, _ in right], "L1/L3 hierarchy differs")
    ci.require(left == right, "L1/L3 typed attributes differ")
    return left


def candidate_groups(source):
    # Only this literal initializer is supported. Reject escapes (including
    # pre-tokenization Unicode escapes) and expressions instead of guessing.
    ci.require("\\" not in source, "Unexpected escape in ClassicPresets")
    code = re.sub(r'"[^"\r\n]*"|/\*.*?\*/|//[^\r\n]*',
                  lambda m: m[0] if m[0].startswith('"') else " ", source, flags=re.S)
    declarations = re.findall(r'(?m)^\s*static final String\[\]\[\] GROUPS\s*=\s*\{([^;]*)\};', code)
    ci.require(len(declarations) == 1, "Missing or ambiguous GROUPS initializer")
    body = declarations[0]
    # Preserve the unusual multiplication sign in one legacy compatibility key.
    literal = r'"[\w.$×]+/[\w.$×]+"'
    group = r'\{\s*' + literal + r'(?:\s*,\s*' + literal + r')*\s*,?\s*\}'
    ci.require(re.fullmatch(r'\s*' + group + r'(?:\s*,\s*' + group + r')*\s*,?\s*', body),
               "Unexpected GROUPS syntax")
    return [re.findall(r'"([^"]+)"', row) for row in re.findall(group, body)]


def check_presets(root, compiled, source):
    # Tie the decoded F list to every ordered, literal APK component before normalizing.
    attributes = [values for (_, tag), values in compiled if tag == "folderapp"]
    groups = []
    index = 0
    for folder in root.findall("folders/folder"):
        group = []
        for node in folder.findall("folderapp"):
            component = node.get("{http://schemas.android.com/apk/res-auto/com.android.launcher3}componentName", "")
            package, _, activity = component.partition("/")
            ci.require(package and activity and index < len(attributes)
                       and len(attributes[index]) == 1
                       and attributes[index][0].partition("=")[2] == '"' + component + '"',
                       "F literal differs")
            index += 1
            group.append(package + "/" + (package if activity.startswith(".") else "") + activity)
        groups.append(group)
    candidate = candidate_groups(source)
    ci.require(len(groups) == 8 and index == len(attributes) == 119 and candidate == groups,
               "F group, order or component mismatch")


class ReferenceResources(unittest.TestCase):
    def test_l1_resources(self):
        if not os.environ.get("ANDROID_HOME") and os.environ.get("GITHUB_ACTIONS") != "true":
            self.skipTest("L1 resources NOT_RUN: set ANDROID_HOME to a complete SDK")
        sdk = Path(os.environ["ANDROID_HOME"])
        aapt = sdk / "build-tools/35.0.0" / ("aapt2.exe" if os.name == "nt" else "aapt2")
        public = {node.get("type") + "/" + node.get("name"): node.get("id")
                  for node in ET.parse(RES / "values/public.xml").iter("public")}
        tables = []
        paths = []
        for track in (L1, ci.BASELINE):
            apk = ci.ROOT / track
            ci.require(hashlib.sha256(apk.read_bytes()).hexdigest() == ci.APK_HASHES[track],
                       "Unpinned APK; inspection stopped")
            table = selected_table(ci.capture(str(aapt), "dump", "resources", str(apk)),
                                   set(FILES).union(SCALARS))
            paths.append(check_table(table, public))
            tables.append(table)
        check_default_names(tables)
        candidate_strings = ci.ROOT / "app/src/main/res/values-zh-rCN/strings.xml"
        names = ET.parse(candidate_strings).findall("./string[@name='guide_initial_name']")
        self.assertEqual(len(names), 1)
        self.assertEqual(tables[0]["string/a8k"][1], (f'() "{names[0].text}"',),
                         "Candidate zh-CN initial name drifted from L1")
        ci.require(tables[0]["string/h7"][1] == ('() "yyyy-MM-dd"',),
                   "Profile service-date parser no longer matches the host replay")
        ci.require(tables[0]["string/h9"][1] == ('() "yyyy年MM月dd日"',),
                   "Guide date formatter no longer matches the host replay")
        for name in SCALARS:
            if name == "string/a8k":
                continue
            with self.subTest(scalar=name):
                ci.require(tables[0][name] == tables[1][name], "L1/L3 scalar differs: " + name)
        print(f"L1/L3: checked {len(FILES)} file IDs and variants; {len(SCALARS)} scalar entries")

        for name, variants in FILES.items():
            kind, stem = name.split("/")
            for suffix in variants:
                with self.subTest(resource=name, qualifier=suffix):
                    path = f"{kind}{suffix}/{stem}.xml"
                    reports = [ci.capture(str(aapt), "dump", "xmltree", "--file",
                                          entries[name][suffix], str(ci.ROOT / track))
                               for track, entries in zip((L1, ci.BASELINE), paths)]
                    archived = ET.parse(RES / path).getroot()
                    compiled = check_structure(*reports, archived)
                    if name == "xml/h":
                        candidate = ci.ROOT / "app/src/main/java/com/android/launcher3/ClassicPresets.java"
                        check_presets(archived, compiled, candidate.read_text(encoding="utf-8"))
                    print("L1 and L3 XML matched: " + path)

    def test_table_identity_and_qualifier(self):
        source = ("  resource 0x7f0d003e layout/az\n"
                  "    () (file) res/layout/az.xml type=XML\n"
                  "    (v21) (file) res/layout-v21/az.xml type=XML\n"
                  "  resource 0x7f0d003f layout/az_extra\n")
        pins = {"layout/az": "0x7f0d003e"}
        check_table(selected_table(source, pins), pins)
        for bad in (source.replace("003e", "003f"), source.replace("(v21)", "(land)"),
                    source + source, source.replace("layout/az", "layout/a")):
            with self.assertRaises(SystemExit):
                check_table(selected_table(bad, pins), pins)

    def test_only_active_groups_members_count(self):
        source = 'static final String[][] GROUPS = {\n { "a/b",\n "c/d" }\n};'
        self.assertEqual(candidate_groups(source), [["a/b", "c/d"]])
        for comment in ('// "a/b",', '/* "a/b", */'):
            self.assertEqual(candidate_groups(source.replace('"a/b",', comment)), [["c/d"]])
        for bad in (source.replace("GROUPS", "UNRELATED"), "/* " + source + " */",
                    source.replace('"a/b"', 'make("a/b")')):
            with self.assertRaises(SystemExit):
                candidate_groups(bad)

    def test_default_is_not_the_v19_override(self):
        official = {"string/a8k": ("id", ('() "兽耳桌面"',))}
        patched = {"string/a8k": ("id", ('() "123456789"',))}
        check_default_names((official, patched))
        for wrong in (patched, {"string/a8k": ("id", ('() "1234"',))}):
            with self.assertRaises(SystemExit):
                check_default_names((wrong, patched))

    def test_attribute_identity_not_namespace_spelling(self):
        source = 'E: View\n  A: app:label(0x7f010001)=@0x7f020002\n'
        archived = ET.fromstring("<View/>")
        check_structure(source, source.replace("app:", "other:"), archived)
        for bad in (source.replace("0001", "0002"), source.replace("0002", "0001")):
            with self.assertRaises(SystemExit):
                check_structure(source, bad, archived)

    def test_guide_order_size_and_state(self):
        source = ('E: View (line=2)\n  E: A\n    A: checked=true\n  E: B\n    A: width=129dp\n')
        archived = ET.fromstring("<View><A/><B/></View>")
        check_structure(source.replace("line=2", "line=1"), source, archived)
        for bad in (source.replace("129", "120"), source.replace("true", "false"),
                    source.replace("E: B", "E: A"), source.replace("  E: B", "    E: B")):
            with self.assertRaises(SystemExit):
                check_structure(bad, source, archived)
