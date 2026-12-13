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
ANDROID = "{http://schemas.android.com/apk/res/android}"
# Logical order from the L3 GuideActivity, NOT an assertion about L1 code execution.
PAGES = ("ez", "er", "et", "es", "ex", "ey", "eu", "ew")
FILES = {"layout/" + name: ("",) for name in (*PAGES, "b0", "hv")}
FILES.update({"layout/az": ("", "-v21"), "xml/g": ("",), "xml/h": ("",),
              "drawable/qk": ("",), "anim/a2": ("",)})
SCALARS = ("integer/ac", "integer/ab", "dimen/dt", "dimen/dc", "dimen/dk", "dimen/dj",
           "color/al", "color/ah", "color/g_", "color/kz", "color/mg",
           "string/a8k", "string/tl", "string/a2m", "string/um", "string/y2",
           "string/r5", "string/r2", "string/r8", "string/r3",
           "string/r7", "string/r_", "string/r6", "string/r4")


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


def shape(node):
    return node.tag, tuple(shape(child) for child in node)


def dimension(value):
    return re.sub(r"^(\d+)(?:\.0+)?(?:dp|dip)$", r"\1dp", value)


def check_layout(path, official, archived):
    ci.require(shape(official) == shape(archived), "Element hierarchy differs: " + path)
    attrs = ("layout_width", "layout_height", "layout_marginTop", "layout_marginBottom",
             "layout_marginStart", "layout_marginEnd", "paddingLeft", "maxLength",
             "singleLine", "checked", "fitsSystemWindows", "clipToPadding")
    for left, right in zip(official.iter(), archived.iter()):
        for attr in attrs:
            key = ANDROID + attr
            value = right.get(key, "")
            if value.startswith(("@", "?")) or value in ("wrap_content", "fill_parent"):
                continue
            ci.require(dimension(left.get(key, "")) == dimension(value),
                       f"Literal differs: {path} {attr}")


def check_workspace(name, official, archived):
    ci.require(shape(official) == shape(archived), "Workspace hierarchy differs: " + name)
    for left, right in zip(official.iter(), archived.iter()):
        for key, value in right.attrib.items():
            if not value.startswith("@"):
                ci.require(left.get(key) == value, "Workspace literal differs: " + name)


def check_presets(root, source):
    groups = []
    for folder in root.findall("folders/folder"):
        group = []
        for node in folder.findall("folderapp"):
            component = node.get("{http://schemas.android.com/apk/res-auto/com.android.launcher3}componentName", "")
            package, _, activity = component.partition("/")
            ci.require(package and activity, "Invalid F component")
            group.append(package + "/" + (package if activity.startswith(".") else "") + activity)
        groups.append(group)
    candidate = [re.findall(r'"([^"]+)"', body) for body in re.findall(r'\{([^{}]*)\}', source)
                 if '"' in body]
    ci.require(len(groups) == 8 and sum(map(len, groups)) == 119 and candidate == groups,
               "F group, order or component mismatch")


class ReferenceResources(unittest.TestCase):
    def test_l1_resources(self):
        if not os.environ.get("ANDROID_HOME") and os.environ.get("GITHUB_ACTIONS") != "true":
            self.skipTest("L1 resources NOT_RUN: set ANDROID_HOME to a complete SDK")
        sdk = Path(os.environ["ANDROID_HOME"])
        aapt = sdk / "build-tools/35.0.0" / ("aapt2.exe" if os.name == "nt" else "aapt2")
        analyzer = sdk / "cmdline-tools/latest/bin" / ("apkanalyzer.bat" if os.name == "nt" else "apkanalyzer")
        public = {node.get("type") + "/" + node.get("name"): node.get("id")
                  for node in ET.parse(RES / "values/public.xml").iter("public")}
        tables = []
        for track in (L1, ci.BASELINE):
            apk = ci.ROOT / track
            ci.require(hashlib.sha256(apk.read_bytes()).hexdigest() == ci.APK_HASHES[track],
                       "Unpinned APK; inspection stopped")
            table = selected_table(ci.capture(str(aapt), "dump", "resources", str(apk)),
                                   set(FILES).union(SCALARS))
            paths = check_table(table, public)
            if track == L1:
                official_paths = paths
            tables.append(table)
        candidate = ET.parse(ci.ROOT / "app/src/main/res/values-zh-rCN/strings.xml").findtext(
            "string[@name='guide_initial_name']")
        for index, table in enumerate(tables, 1):
            for row in table["string/a8k"][1]:
                match = re.fullmatch(r'\(([^)]*)\) "(.*)"', row)
                if match:
                    name = match[2]
                    print(f"Name probe {index}: default={not match[1]} "
                          f"utf16={len(name.encode('utf-16-le')) // 2} "
                          f"same={name == candidate} prefix8={name[:8] == candidate[:8]}")
                else:
                    print(f"Name probe {index}: unrecognized format; length={len(row)}")
        for name in SCALARS:
            with self.subTest(scalar=name):
                ci.require(tables[0][name] == tables[1][name], "L1/L3 scalar differs: " + name)
        print(f"L1/L3: checked {len(FILES)} file IDs and variants; {len(SCALARS)} scalar entries")

        for name, variants in FILES.items():
            kind, stem = name.split("/")
            for suffix in variants:
                with self.subTest(resource=name, qualifier=suffix):
                    path = f"{kind}{suffix}/{stem}.xml"
                    report = ci.capture(str(analyzer), "resources", "xml", "--file", "/" + official_paths[name][suffix],
                                        str(ci.ROOT / L1))
                    root = ET.fromstring(report)
                    archived = ET.parse(RES / path).getroot()
                    if kind == "xml":
                        check_workspace(name, root, archived)
                        if name == "xml/h":
                            check_presets(root, (ci.ROOT / "app/src/main/java/com/android/launcher3"
                                                 / "ClassicPresets.java").read_text(encoding="utf-8"))
                    else:
                        check_layout(path, root, archived)
                    print("L1 structure and selected literals matched: " + path)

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

    def test_guide_order_size_and_state(self):
        source = ('<View xmlns:android="http://schemas.android.com/apk/res/android">'
                  '<A android:checked="true"/><B android:layout_width="129.0dip"/></View>')
        archived = ET.fromstring(source)
        check_layout("control", ET.fromstring(source.replace("129.0dip", "129dp")), archived)
        for bad in (source.replace("129", "120"), source.replace("true", "false"),
                    source.replace("<B", "<A")):
            with self.assertRaises(SystemExit):
                check_layout("control", ET.fromstring(bad), archived)
