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
                              ("DesktopSnapshot", "LocalBackupRequest", "LocalBackupShelf")), probe],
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
                            APP / "DesktopSnapshot.java", APP / "DesktopRestoreSession.java", probe], check=True)
            subprocess.run(["java", "-cp", work, "com.android.launcher3.MixedRestoreDispatchProbe"], check=True)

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
                              ("DesktopSnapshot", "LocalBackupRequest", "LocalBackupShelf")), probe],
                           check=True)
            subprocess.run(["java", "-Djava.io.tmpdir=" + work, "-cp", work, "com.android.launcher3.NewBackupForm"],
                           check=True)
