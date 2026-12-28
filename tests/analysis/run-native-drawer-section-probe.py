#!/usr/bin/env python3
"""Recompose the native app list and rail model from disposable app identities."""
import argparse
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
PIN = "51722a312d590cd591ae53a87dcf13c113e8407d"
NATIVE = "src/com/android/launcher3/allapps/AlphabeticalAppsList.java"
SRC = ROOT / "app/src/main/java/com/android/launcher3/allapps"


def method(source, signature):
    start = source.index("    " + signature)
    return source[start:source.index("\n    }", start) + 6]


def run():
    args = argparse.ArgumentParser(description=__doc__)
    args.add_argument("launcher3", type=Path, help="Git repository holding the pinned upstream commit")
    args.add_argument("--patch", type=Path, default=ROOT / "app/launcher3.patch")
    opts = args.parse_args()
    with tempfile.TemporaryDirectory(prefix="mimikko-drawer-rail-") as folder:
        work = Path(folder)
        upstream = work / NATIVE
        upstream.parent.mkdir(parents=True)
        upstream.write_bytes(subprocess.check_output(
            ["git", "-C", str(opts.launcher3), "show", f"{PIN}:{NATIVE}"]))
        patch, = [part for part in re.split(r"(?=^diff --git )", opts.patch.read_text(), flags=re.M)
                  if part.startswith(f"diff --git a/{NATIVE} ")]
        path = work / "apps.patch"
        path.write_text(patch)
        subprocess.run(["git", "apply", "--check", "--unidiff-zero", str(path)], cwd=work, check=True)
        subprocess.run(["git", "apply", "--unidiff-zero", str(path)], cwd=work, check=True)
        subprocess.run(["git", "apply", "-R", "--check", "--unidiff-zero", str(path)], cwd=work, check=True)
        native = upstream.read_text()
        sections = method(native, "private void refillAdapterItems()")
        start = sections.index("        for (AppInfo info : getFiltersAppInfos())")
        declaration = "        int appsInSection = 0;\n"
        if sections[start - len(declaration):start] == declaration:
            start -= len(declaration)
        row_start = sections.index("\n\n        if (mNumAppsPerRow != 0)", start)
        supplemental = sections.find("\n\n        if (hasFilter()", start, row_start)
        end = supplemental if supplemental >= 0 else row_start
        applied = [
            ("$NATIVE_UPDATE", method(native, "private void onAppsUpdated()")
                .replace("com.android.launcher3.WorkspaceMenu.reverse", "WorkspaceMenu.reverse")),
            ("$NATIVE_HEADING", method(native, "private String getAndUpdateCachedSectionName(")),
            ("$NATIVE_SECTIONS", sections[start:end]),
            ("$NATIVE_FILTER", method(native, "private List<AppInfo> getFiltersAppInfos()")),
        ]
        helper = SRC / "search/DrawerSectionHeadings.java"
        extras = {}
        fixture_args = []
        if helper.exists():
            qualified = work / "original.mpy"
            builder = ROOT / "tools/build/PrepareDrawerPinyin.java"
            subprocess.run(["java", builder, ROOT / "archived/decoded/smali/def", qualified], check=True)
            fixture_args.append(qualified)
            extras = {
                "ClassicDrawerPinyin.java": """package com.android.launcher3.allapps.search;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.function.Function;
public class ClassicDrawerPinyin {
    public static boolean available=true;
    private static OriginalPinyinTable table;
    public static void load(String name) throws IOException {
        try (var input=Files.newInputStream(Path.of(name))) { table=OriginalPinyinTable.read(input); }
    }
    static Function<String,String> open() {
        return available && table != null ? table::romanize : null;
    }
}""",
                "AlphabeticIndex.java": """package android.icu.text;
import java.util.Locale;
public class AlphabeticIndex<T> {
    public AlphabeticIndex(Locale locale) {}
    public AlphabeticIndex<T> addLabels(Locale labels) { return this; }
    public ImmutableIndex<T> buildImmutableIndex() { return new ImmutableIndex<>(); }
    public static class ImmutableIndex<T> {
        public int getBucketIndex(CharSequence label) {
            return label.toString().equals("重") ? 1 : label.toString().equals("北") ? 2 : 0;
        }
        public Bucket<T> getBucket(int index) {
            return new Bucket<>(index == 1 ? "C" : index == 2 ? "B" : "…");
        }
    }
    public static class Bucket<T> {
        final String label;
        Bucket(String label) { this.label=label; }
        public String getLabel() { return label; }
    }
}""",
            }
            applied += [
                ("$EXTRA_IMPORT", "import com.android.launcher3.allapps.search.DrawerSectionHeadings;\n"
                    "import com.android.launcher3.allapps.search.ClassicDrawerPinyin;"),
                ("$DRAWER_FIELDS", "Locale mSectionLocale;\n"
                    "    final DrawerSectionHeadings mDrawerHeadings=new DrawerSectionHeadings();"),
                ("$QUALIFIED", "        ClassicDrawerPinyin.load(args[0]);"),
                ("$FALLBACK",
                 '        ClassicDrawerPinyin.available=false;\n'
                 '        drawer.onAppsUpdated(); drawer.expect("B", "C", "L", "Z", "#");\n'
                 '        ClassicDrawerPinyin.available=true;\n'
                 '        drawer.onAppsUpdated(); drawer.expect("B", "L", "Z", "#");'),
            ]
        else:
            applied += [("$EXTRA_IMPORT", ""), ("$DRAWER_FIELDS", ""), ("$FALLBACK", ""), ("$QUALIFIED", "")]
        fixture = (ROOT / "tests/analysis/NativeDrawerSectionProbe.java.in").read_text()
        for name, code in applied:
            fixture = fixture.replace(name, code)
        probes = {"NativeDrawerSectionProbe.java": fixture, **extras}
        for name, source in probes.items():
            (work / name).write_text(source)
        inputs = [SRC / "DrawerSections.java", *[work / name for name in probes]]
        if helper.exists():
            inputs.extend([helper, SRC / "search/OriginalPinyinTable.java"])
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", work, *inputs], check=True)
        subprocess.run(["java", "-cp", work, "com.android.launcher3.allapps.NativeDrawerSectionProbe", *fixture_args], check=True)


if __name__ == "__main__":
    run()
