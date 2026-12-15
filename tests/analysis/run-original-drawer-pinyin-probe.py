#!/usr/bin/env python3
"""Verify original P4 drawer aliases against the frozen project tables using JDK-only fixtures."""
from pathlib import Path
import argparse
import hashlib
import re
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"
BYTE_NAME = "07507c8bf0da50292a60608fe2a25dfba6372f5221311a24a35a6a1281695255"


P4_MARKER = ("// The original P4 table is projected from already frozen Smali only in\n"
             "// the explicit local Classic profile. Ordinary builds do not read it.\n")


RES_REGISTRATION = "android.sourceSets.debug.res.srcDir(res)"
P4_INPUT_PREFIX = (
    "    def source = rootProject.file('archived/decoded/smali/def')\n"
    "    def inputs = ['zc.smali', 'zd.smali', 'ze.smali', 'zf.smali'].collect { new File(source, it) }\n"
)
P4_INPUT_TEST = "    if (inputs.every { it.isFile() && it.canonicalFile == it.absoluteFile }) {"


def executable_layout_code(text):
    # The layout script uses ordinary single/double quoted strings and comments.
    # Keep offsets so a brace in quoted XML, a comment or an interpolated label
    # cannot masquerade as the end of a Gradle control block.
    return re.sub(r'''/\*.*?\*/|//[^\n]*|'(?:\\.|[^'\\])*'|"(?:\\.|[^"\\])*"''',
                  lambda match: re.sub(r"[^\n]", " ", match.group()), text, flags=re.S)


def enclosing_braces(code, stop):
    result = []
    for match in re.finditer(r"[{}]", code):
        if match.start() >= stop:
            break
        if match.group() == "{":
            result.append(match.start())
        else:
            assert result, "Unbalanced layout block"
            result.pop()
    return result


def check_pinyin_profile(build, ordinary_values):
    # M309 and P9 use separate Classic-only assets. Neither must be able to
    # satisfy this P4 check, and ordinary must never get a staged asset dir.
    start = P4_MARKER + "if (classic) {\n"
    assert build.count(start) == 1
    source_start = build.index(start) + len(start)
    classic_open = source_start - 2
    assert build.startswith(P4_INPUT_PREFIX + P4_INPUT_TEST, source_start), "P4 must depend only on its inputs"
    inputs_open = source_start + len(P4_INPUT_PREFIX + P4_INPUT_TEST) - 1

    code = executable_layout_code(build)
    assert not enclosing_braces(code, classic_open), "P4 optional gate must be top-level"
    assert code.count(RES_REGISTRATION) == 1
    assert not enclosing_braces(code, code.index(RES_REGISTRATION)), "Layout resources must be top-level"
    assert not enclosing_braces(code, len(code)), "Unbalanced layout block"

    guard, stop, _ = build[source_start:].partition("\n}\n")
    assert stop and "def classic = gradle.startParameter.projectProperties['localClassic'] == 'true'" in build
    for token in ("PrepareDrawerPinyin.java", "'p4_original'", "'pinyin.mpy'",
                  '<bool name="drawer_classic_pinyin_source">true</bool>'):
        assert guard.count(token) == 1 and build.count(token) == 1
    asset_registration = "android.sourceSets.debug.assets.srcDir(assets)"
    assert guard.count(asset_registration) == 1
    at = source_start + guard.index(asset_registration)
    assert enclosing_braces(code, at) == [classic_open, inputs_open], "P4 asset staging is nested"
    assert not any(path in guard for path in (
        "china_cities.db", "m309_original", "archived/decoded/res/raw/d.json", "p9_original"
    )), "P4 must not require M309 or P9 assets"
    outside = re.sub(r"(?ms)^if \(classic\) \{\n.*?^}\n", "", build)
    assert "sourceSets.debug.assets" not in outside
    assert '<bool name="drawer_classic_pinyin_source">false</bool>' in ordinary_values



def check_profile_negative_controls(build, ordinary_values):
    check_pinyin_profile(build, ordinary_values)
    mutations = [
        ("resources inside an optional block",
         build.replace(RES_REGISTRATION, "if (classic) {\n    " + RES_REGISTRATION + "\n}")),
    ]
    for feature, uri in (("M309", "archived/decoded/assets/china_cities.db"),
                         ("P9", "archived/decoded/res/raw/d.json")):
        dependency = "rootProject.file('" + uri + "').exists() && "
        mutations.append((feature + " dependency", build.replace(
            P4_INPUT_TEST, P4_INPUT_TEST.replace("inputs.every", dependency + "inputs.every"))))
        # Also guard against moving just asset registration into a second owner.
        registration = "        android.sourceSets.debug.assets.srcDir(assets)"
        p4 = build.index(P4_MARKER)
        left, right = build[:p4], build[p4:]
        nested = "        if (rootProject.file('" + uri + "').exists()) {\n    " + registration + "\n        }"
        mutations.append((feature + " nested staging", left + right.replace(registration, nested, 1)))
    for case, changed in mutations:
        assert changed != build, "Scope mutation did not run: " + case
        try:
            check_pinyin_profile(changed, ordinary_values)
        except AssertionError:
            continue
        raise AssertionError("Scope violation accepted: " + case)
    print("P4 packaging scope and five negative controls passed")


def run():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--source", type=Path, default=ROOT / "archived/decoded/smali/def",
                        help="the same exact tracked original Smali files")
    parser.add_argument("--profile-only", action="store_true", help="check Gradle packaging scopes only")
    args = parser.parse_args()
    check_profile_negative_controls((ROOT / "app/local-layout-art.gradle").read_text(),
                                    (ROOT / "app/src/main/res/values/desktop_drawer.xml").read_text())
    if args.profile_only:
        return
    reference = args.source.resolve()
    menu = (APP / "WorkspaceMenu.java").read_text()
    assert "ClassicDrawerPinyin.configure(home);" in menu
    assert "home.getAppsView().setApps(catalog.visible());" in menu
    with tempfile.TemporaryDirectory(prefix="mimikko-p4-source-") as directory:
        work = Path(directory)
        generated = work / "pinyin.mpy"
        builder = ROOT / "tools/build/PrepareDrawerPinyin.java"
        subprocess.run(["java", str(builder), str(reference), str(generated)], check=True)
        raw = generated.read_bytes()
        assert len(raw) == 25351 and hashlib.sha256(raw).hexdigest() == BYTE_NAME
        second = work / "second.mpy"
        subprocess.run(["java", str(builder), str(reference), str(second)], check=True)
        assert second.read_bytes() == raw
        damaged = work / "changed"
        damaged.mkdir()
        for name in ("zc", "zd", "ze", "zf"):
            shutil.copyfile(reference / (name + ".smali"), damaged / (name + ".smali"))
        target = damaged / "zc.smali"
        target.write_bytes(target.read_bytes() + b"\n")
        invalid = work / "not-written.mpy"
        assert subprocess.run(["java", str(builder), str(damaged), str(invalid)],
                              capture_output=True).returncode != 0 and not invalid.exists()

        # Independent source traversal: the frozen class emits the syllable
        # table in sequential assignment order, then splits nine bits across
        # the high bit mask and low byte in each code block.
        syllables = re.findall(r'^    const-string v\d+, "([A-Z^]*)"$',
                              (reference / "zf.smali").read_text(), re.M)
        assert len(syllables) == 408 and syllables[0] == "" and syllables.count("E^") == 1
        codes = []
        for name in ("zc", "zd", "ze"):
            text = (reference / (name + ".smali")).read_text()
            high, low = [[int(value[:-1], 0) & 255 for value in digits.split()]
                         for digits in re.findall(r"\.array-data 1\s+(.*?)\.end array-data", text, re.S)]
            assert len(high) == 875 and len(low) == 7000
            for i, byte in enumerate(low):
                codes.append(byte + 256 * ((high[i // 8] >> (i % 8)) & 1))
        oracle = work / "oracle.txt"
        oracle.write_text("".join(syllables[code] + "\n" if code else chr(0x4e00 + i) + "\n"
                                  for i, code in enumerate(codes[:20902])), encoding="utf-8")

        patch = (ROOT / "app/launcher3.patch").read_text()
        section = patch.split("diff --git a/src/com/android/launcher3/allapps/search/DefaultAppSearchAlgorithm.java")[1]
        section = section.split("\ndiff --git", 1)[0]
        plus = "\n".join(line[1:] for line in section.splitlines() if line.startswith("+") and not line.startswith("+++"))
        buckets = plus[plus.index("        final String aliasQuery"):plus.index("                direct.add(")]
        added = plus[plus.index("                direct.add("):plus.index("        direct.addAll(")]
        result = plus[plus.index("        direct.addAll("):].strip()
        buckets = buckets.replace("final LinkedHashSet<ComponentKey>", "final LinkedHashSet<String>")
        catalog = (APP / "DrawerCatalog.java").read_text().split("final class DrawerCatalog", 1)[1]
        probe = work / "OriginalDrawerPinyinProbe.java"
        probe.write_text(Path(__file__).with_name("OriginalDrawerPinyinProbe.java.in").read_text()
                         .replace("$CATALOG", "static final class DrawerCatalog" + catalog)
                         .replace("$BUCKETS", buckets).replace("$ADD", added).replace("$RESULT", result))

        doubles = {
            "android/annotation/TargetApi.java": "package android.annotation; public @interface TargetApi { int value(); }",
            "android/os/Build.java": "package android.os; public final class Build { public static final class VERSION { public static int SDK_INT = 28; } }",
            "android/icu/text/Transliterator.java": "package android.icu.text; public class Transliterator { public static Transliterator getInstance(String id) { throw new AssertionError(\"Unexpected ICU\"); } public String transliterate(String title) { return title; } }",
            "android/content/res/AssetManager.java": "package android.content.res; public class AssetManager { public java.io.InputStream open(String name) throws java.io.IOException { throw new java.io.IOException(); } }",
            "android/content/res/Resources.java": "package android.content.res; public class Resources { public boolean getBoolean(int id) { return false; } }",
            "android/content/Context.java": "package android.content; public class Context { public android.content.res.Resources getResources() { return null; } public Context getApplicationContext() { return this; } public android.content.res.AssetManager getAssets() { return null; } }",
            "com/android/launcher3/R.java": "package com.android.launcher3; public class R { public static class bool { public static int drawer_classic_pinyin_source = 1; } }",
        }
        for name, source in doubles.items():
            p = work / name
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_text(source, encoding="utf-8")
        sources = [APP / "allapps/search" / (name + ".java") for name in
                   ("ClassicDrawerPinyin", "OriginalPinyinTable", "DrawerSearchAliases")]
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", directory,
                        *map(str, sources), *[str(work / path) for path in doubles], str(probe)], check=True)
        subprocess.run(["java", "-cp", directory, "com.android.launcher3.allapps.search.OriginalDrawerPinyinProbe",
                        str(generated), str(oracle)], check=True)


if __name__ == "__main__":
    run()
