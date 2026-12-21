#!/usr/bin/env python3
"""Run native Launcher3 drawer search and ordered-result rebind against host doubles."""
import argparse
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
BASE = "src/com/android/launcher3"
SEARCH = BASE + "/allapps/search"
SRC = ROOT / "app/src/main/java/com/android/launcher3/allapps/search"


def sections(patch, names):
    return "".join(part for part in re.split(r"(?=^diff --git )", patch, flags=re.M)
                   if any(part.startswith(f"diff --git a/{name} ") for name in names))


def run():
    args = argparse.ArgumentParser(description=__doc__)
    args.add_argument("launcher3_root", type=Path, help="Git checkout containing the pinned Launcher3 revision")
    args.add_argument("--patch", type=Path, default=ROOT / "app/launcher3.patch")
    cmd = args.parse_args()
    algorithm = SEARCH + "/DefaultAppSearchAlgorithm.java"
    contract = SEARCH + "/SearchAlgorithm.java"
    catalog = BASE + "/allapps/AlphabeticalAppsList.java"
    with tempfile.TemporaryDirectory(prefix="mimikko-native-drawer-") as tmp:
        root = Path(tmp)
        paths = []
        for name in (algorithm, contract, catalog):
            p = root / name
            p.parent.mkdir(parents=True, exist_ok=True)
            p.write_bytes(subprocess.check_output(
                ["git", "-C", str(cmd.launcher3_root), "show", f"51722a312d590cd591ae53a87dcf13c113e8407d:{name}"]))
            if name != catalog:
                paths.append(p)
        patch = root / "drawer.patch"
        patch.write_text(sections(cmd.patch.read_text(), [algorithm, catalog]))
        subprocess.run(["git", "apply", "--check", "--unidiff-zero", str(patch)], cwd=root, check=True)
        subprocess.run(["git", "apply", "--unidiff-zero", str(patch)], cwd=root, check=True)
        subprocess.run(["git", "apply", "-R", "--check", "--unidiff-zero", str(patch)], cwd=root, check=True)
        model = (root / catalog).read_text()
        start = model.index("    private List<AppInfo> getFiltersAppInfos()")
        filter_method = model[start:model.index("\n    }", start) + 6]
        doubles = {
            "Handler.java": """package android.os; import java.util.*;
public class Handler {
    private static final ArrayList<Runnable> queue = new ArrayList<>();
    public void post(Runnable r) { queue.add(r); }
    public void removeCallbacksAndMessages(Object token) { queue.clear(); }
    public static void drain() { while (!queue.isEmpty()) queue.remove(0).run(); }
}""",
            "Build.java": """package android.os;
public class Build { public static class VERSION { public static int SDK_INT = 35; } }""",
            "TargetApi.java": "package android.annotation; public @interface TargetApi { int value(); }",
            "Transliterator.java": """package android.icu.text;
public class Transliterator {
    public static Transliterator getInstance(String id) { return new Transliterator(); }
    public String transliterate(String text) { return text.replace("重庆", "Zhong Qing"); }
}""",
            "ClassicDrawerPinyin.java": """package com.android.launcher3.allapps.search;
import java.util.function.Function;
final class ClassicDrawerPinyin {
    static boolean configured() { return false; }
    static Function<String,String> open() { return null; }
}""",
            "ComponentKey.java": """package com.android.launcher3.util;
public record ComponentKey(int user, String component) {}""",
            "AppInfo.java": """package com.android.launcher3;
import com.android.launcher3.util.ComponentKey;
public class AppInfo {
    public final CharSequence title;
    private final ComponentKey key;
    public AppInfo(String title, int user, String component) {
        this.title = title; key = new ComponentKey(user, component);
    }
    public ComponentKey toComponentKey() { return key; }
}""",
            "AllAppsSearchBarController.java": """package com.android.launcher3.allapps.search;
import java.util.ArrayList;
import com.android.launcher3.util.ComponentKey;
class AllAppsSearchBarController {
    interface Callbacks { void onSearchResult(String query, ArrayList<ComponentKey> apps); }
}""",
            "DrawerSearchProbe.java": (ROOT / "tests/analysis/NativeDrawerSearchProbe.java.in")
                .read_text().replace("$FILTER", filter_method),
        }
        for name, source in doubles.items():
            p = root / name
            p.write_text(source)
            paths.append(p)
        paths += [SRC / (name + ".java") for name in ("DrawerSearchAliases", "DrawerSearchResults")]
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp, *paths], check=True)
        subprocess.run(["java", "-cp", tmp, "com.android.launcher3.allapps.search.DrawerSearchProbe"],
                       check=True)


if __name__ == "__main__":
    run()
