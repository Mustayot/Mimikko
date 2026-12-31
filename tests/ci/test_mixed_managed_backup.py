"""Managed multi-category copies: actual codecs and private directory, no Android claim."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"


class MixedManagedBackupTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_private_shelf_and_category_projections(self):
        with tempfile.TemporaryDirectory() as work:
            probe = Path(work) / "MixedManagedBackupProbe.java"
            probe.write_bytes((ROOT / "tests/analysis/MixedManagedBackupProbe.java.in").read_bytes())
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", work,
                            *(APP / (name + ".java") for name in
                              ("WallpaperImageFormat", "DesktopSnapshot", "LocalBackupRequest", "LocalBackupShelf")), probe],
                           check=True)
            subprocess.run(["java", "-cp", work, "com.android.launcher3.MixedManagedBackupProbe", work],
                           check=True)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_exact_activity_dispatch(self):
        activity = (APP / "DesktopTools.java").read_text(encoding="utf-8")
        methods = (activity[activity.index("    private void reviewRestore("):
                            activity.index("    private boolean ownsRestore(")] +
                   activity[activity.index("    private void revokeWallpaperRestore("):
                            activity.index("    private void applyBackground(")])
        with tempfile.TemporaryDirectory() as work:
            probe = Path(work) / "MixedRestoreDispatchProbe.java"
            template = (ROOT / "tests/analysis/MixedRestoreDispatchProbe.java.in").read_text(encoding="utf-8")
            probe.write_text(template.replace("/* INSERT_PRODUCTION_METHODS */", methods), encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", work,
                            APP / "WallpaperImageFormat.java", APP / "DesktopSnapshot.java", APP / "DesktopRestoreSession.java", probe], check=True)
            subprocess.run(["java", "-cp", work, "com.android.launcher3.MixedRestoreDispatchProbe"], check=True)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_live_home_sizing_restore_order(self):
        patch = (ROOT / "app/launcher3.patch").read_text(encoding="utf-8")

        def added(owner):
            source = patch.split("diff --git a/src/com/android/launcher3/" + owner + ".java ", 1)[1]
            source = source.split("\ndiff --git ", 1)[0]
            return "\n".join(line[1:] for line in source.splitlines()
                             if line.startswith("+") and not line.startswith("+++"))

        launcher = added("Launcher")
        model = added("LauncherModel")
        begin = launcher.index("    DesktopIconSizing desktopIconSizing() {")
        refresh = launcher.index("    private void refreshDesktopIconSizing() {", begin)
        end = launcher.index("\n        });", refresh) + len("\n        });")
        # A zero-context patch can retain the upstream closing brace outside its added lines.
        sizing_methods = launcher[begin:end] + "\n    }"
        load = launcher.index("            // A confirmed resize while Home was away")
        load_end = launcher.index("            }", load) + len("            }")
        model_begin = model.index("    void reloadAfterDesktopRestore(")
        model_end = model.index("            if (mApp.desktopGridChange().isPending())", model_begin)
        template = (ROOT / "tests/analysis/DesktopRestoreSizingLifecycleProbe.java.in").read_text(encoding="utf-8")
        source = (template.replace("/* DEFERRED_LOAD */", launcher[load:load_end])
                  .replace("/* LAUNCHER_METHODS */", sizing_methods)
                  .replace("/* MODEL_METHODS */", model[model_begin:model_end]))
        with tempfile.TemporaryDirectory() as work:
            probe = Path(work) / "DesktopRestoreSizingLifecycleProbe.java"
            probe.write_text(source, encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", work,
                            APP / "DesktopIconSizing.java", probe], check=True)
            subprocess.run(["java", "-cp", work, "com.android.launcher3.DesktopRestoreSizingLifecycleProbe"],
                           check=True)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_exact_retained_save_job(self):
        form = (APP / "NewBackupForm.java").read_text(encoding="utf-8")
        job = form[form.index("    static final class ExportJob {"):form.rindex("\n}")]
        with tempfile.TemporaryDirectory() as work:
            probe = Path(work) / "MixedSaveJobProbe.java"
            template = (ROOT / "tests/analysis/MixedSaveJobProbe.java.in").read_text(encoding="utf-8")
            probe.write_text(template.replace("/* INSERT_SAVE_JOB */", job), encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", work,
                            *(APP / (name + ".java") for name in
                              ("WallpaperImageFormat", "DesktopSnapshot", "LocalBackupRequest", "LocalBackupShelf")), probe],
                           check=True)
            subprocess.run(["java", "-Djava.io.tmpdir=" + work, "-cp", work, "com.android.launcher3.NewBackupForm"],
                           check=True)
