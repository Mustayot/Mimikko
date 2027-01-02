"""Connect the native chooser and cold selection to the private catalog without Android or media."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest

from test_classic_foreground_input import method

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/org/mimikko/launcher/companion"

PACKAGES = {
    "R": "com.android.launcher3", "PrivatePageSkin": "com.android.launcher3", "Resources": "android.content", "Context": "android.content",
    "DialogInterface": "android.content", "Window": "android.view", "AlertDialog": "android.app",
    "View": "android.view", "ViewParent": "android.view", "ViewGroup": "android.view",
    "LinearLayout": "android.widget",
    "TextView": "android.widget", "Button": "android.widget", "LayoutInflater": "android.view",
    "ListView": "android.widget", "ScrollView": "android.widget",
    "ViewTreeObserver": "android.view",
}


def chooser_peers():
    original = (ROOT / "tests/analysis/ClassicRoleChooserProbe.java.in").read_text(encoding="utf-8")
    peers = {}
    for name, package in PACKAGES.items():
        find = re.search(r"^    (static (?:final )?class|interface) " + name + r"\b", original, re.M)
        start = find.start()
        interface = find.group(1) == "interface"
        # Both extracted Android interfaces are single-line signature peers.
        end = original.index("\n", start) if interface else original.index("\n    }", start) + 6
        data = "public " + ("interface" if interface else "class") + original[find.end(1):end]
        # Android signature peers normally nested in one probe need public cross-package members.
        data = re.sub(r"^        (?!(?:public|protected|private))(?=[A-Za-z<])", "        public ", data, flags=re.M)
        data = data.replace("{ float density=", "{ public float density=")
        data = data.replace("{ static final int", "{ public static final int").replace(
            "; int topMargin;", "; public int topMargin;")
        if name == "R":
            # A nested resource declaration can put several fields on one line.
            data = re.sub(r"(?<!public )\bstatic final int\b", "public static final int", data)
        if name == "Context":
            data = data.rsplit("    }", 1)[0] + """
        public java.io.File files;
        public int fileReads;
        public java.io.File getFilesDir() { fileReads++; return files; }
        public Context getApplicationContext() { return this; }
    }"""
        # Some peer methods share one line with a statement annotation.
        data = data.replace('@SuppressWarnings("unchecked") <T', '@SuppressWarnings("unchecked") public <T')
        imports = "".join("import " + pkg + "." + cls + ";\n" for cls, pkg in PACKAGES.items() if cls != name)
        peers[name] = ("package " + package + ";\nimport java.util.*;\nimport java.util.function.*;\n"
                       + imports + data)
    # Reuse the same platform button IDs without importing android.R over the app's R.
    platform = method(original, "    static final class android ")
    resources = method(platform, "static final class R ")
    peers["android/R"] = ("package android;\n" + resources
                          .replace("static final class R", "public final class R", 1)
                          .replace("static final class string", "public static final class string")
                          .replace("static final int", "public static final int"))
    return peers


@unittest.skipUnless(shutil.which("java"), "JDK required")
class ReviewedClassicCatalogTest(unittest.TestCase):
    def test_ordinary_gate_and_private_chooser_commit_and_cold_reopen(self):
        java = (ROOT / "tests/analysis/ReviewedClassicCatalogProbe.java.in").read_text(encoding="utf-8")
        peers = chooser_peers()
        peers.update({
            "BuildConfig": """package com.android.launcher3;
public class BuildConfig { public static boolean DEBUG = true;
    public static String CLASSIC_ORIGINAL_CATALOG_SHA256 = ""; }""",
            "Handler": """package android.os;
public class Handler { public Handler(Looper looper) {}
    public boolean post(Runnable action) { action.run(); return true; }
    public boolean postDelayed(Runnable action, long delay) { return true; }
    public void removeCallbacks(Runnable action) {} }""",
            "Looper": """package android.os;
public class Looper { public static Looper getMainLooper() { return null; } }""",
            "SystemClock": """package android.os;
public class SystemClock { public static long elapsedRealtime() { return 50; } }""",
            "ReviewedClassicCatalogProbe": java,
        })
        with tempfile.TemporaryDirectory() as out:
            temp = Path(out)
            files = []
            for name, data in peers.items():
                path = temp / (name + ".java")
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(data, encoding="utf-8")
                files.append(path)
            actors = ("ClassicRuntime", "ClassicReviewedCatalog", "ClassicExport", "ClassicWardrobe",
                      "ClassicSelectionStore", "ClassicReadiness", "ClassicRoleChooser", "ClassicWardrobeEntry",
                      "ClassicAppearance", "ClassicActionTiming", "ClassicActions", "ClassicPlaybackProof",
                      "ClassicSession", "ClassicGaze", "ClassicVerifiedFiles", "ClassicVoiceProfile")
            files.extend(SOURCE / (name + ".java") for name in actors)
            compiled = subprocess.run(
                ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-proc:none", "-encoding", "UTF-8",
                 "-d", out, *map(str, files)], capture_output=True, text=True)
            self.assertEqual(0, compiled.returncode, compiled.stderr)
            subprocess.run(["java", "-cp", out, "org.mimikko.launcher.companion.ReviewedClassicCatalogProbe",
                            out], check=True, timeout=30)


if __name__ == "__main__":
    unittest.main()
