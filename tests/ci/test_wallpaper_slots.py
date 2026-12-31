"""Test the real offline M234 day, rotation and bounded state record without Android."""
import re
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"


@unittest.skipUnless(shutil.which("java"), "JDK required")
class WallpaperSlotsTest(unittest.TestCase):
    def test_source_backed_decks_roundtrip_without_side_effect(self):
        model = APP / "WallpaperSlots.java"
        self.assertTrue(model.is_file(), "M234 does not yet have a local weekly/rotating slot model")
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp, "WallpaperSlotsProbe.java")
            probe.write_bytes((ROOT / "tests/analysis/WallpaperSlotsProbe.java.in").read_bytes())
            javac = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            subprocess.run(javac + ["-source", "8", "-target", "8", "-Xlint:-options",
                                    "-d", tmp, model, probe], check=True, timeout=30)
            result = subprocess.run(["java", "-cp", tmp, "com.android.launcher3.WallpaperSlotsProbe"],
                                    check=True, text=True, capture_output=True, timeout=30)
            self.assertIn("22 controls passed", result.stdout)

    def test_weekly_automatic_store_and_confirmed_android_edge(self):
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp, "WallpaperWeeklyStoreProbe.java")
            probe.write_bytes((ROOT / "tests/analysis/WallpaperWeeklyStoreProbe.java.in").read_bytes())
            javac = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            subprocess.run(javac + ["-source", "8", "-target", "8", "-Xlint:-options",
                                    "-d", tmp, APP / "WallpaperSlots.java",
                                    APP / "WallpaperImageFormat.java", APP / "WallpaperSlotStore.java", probe], check=True, timeout=30)
            result = subprocess.run(["java", "-cp", tmp, "com.android.launcher3.WallpaperWeeklyStoreProbe",
                                     tmp], text=True, capture_output=True, timeout=30)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("weekly consent, Shanghai-day, private data and OS edge controls passed",
                          result.stdout)

    def test_transactional_app_private_store_and_apply_receipt(self):
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp, "WallpaperSlotStoreProbe.java")
            probe.write_bytes((ROOT / "tests/analysis/WallpaperSlotStoreProbe.java.in").read_bytes())
            javac = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            subprocess.run(javac + ["-source", "8", "-target", "8", "-Xlint:-options",
                                    "-d", tmp, APP / "WallpaperSlots.java",
                                    APP / "WallpaperImageFormat.java", APP / "WallpaperSlotStore.java", probe], check=True, timeout=30)
            result = subprocess.run(["java", "-cp", tmp, "com.android.launcher3.WallpaperSlotStoreProbe", tmp],
                                    check=True, text=True, capture_output=True, timeout=30)
            self.assertIn("44 controls passed", result.stdout)

    def test_restored_wallpaper_retires_only_the_prior_scheduler_receipt(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            probe = root / "WallpaperBackupSchedulerProbe.java"
            probe.write_bytes((ROOT / "tests/analysis/WallpaperBackupSchedulerProbe.java.in").read_bytes())
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            APP / "WallpaperImageFormat.java", APP / "WallpaperSlotStore.java", APP / "WallpaperSlots.java", probe],
                           check=True, timeout=30)
            run = subprocess.run(["java", "-cp", tmp, "com.android.launcher3.WallpaperBackupSchedulerProbe",
                                  tmp], text=True, capture_output=True, timeout=30)
            self.assertEqual(run.returncode, 0, run.stderr)
            self.assertIn("weekly and rotating, durable and process fallback passed", run.stdout)

    def test_named_wallpaper_backup_and_native_system_restore(self):
        names = ("DesktopWallpaperBackup.java", "WallpaperSlotsPlatform.java", "WallpaperImportFrame.java", "WallpaperImportDecode.java")
        with tempfile.TemporaryDirectory() as tmp:
            work = Path(tmp)
            for name in names:
                (work / name).write_text(re.sub(r"(?m)^import android\.[^;]+;\n", "",
                    (APP / name).read_text(encoding="utf-8")), encoding="utf-8")
            probe = work / "WallpaperBackupJourneyProbe.java"
            probe.write_bytes((ROOT / "tests/analysis/WallpaperBackupJourneyProbe.java.in").read_bytes())
            platform = work / "WallpaperPlatformProbe.java"
            platform.write_bytes((ROOT / "tests/analysis/WallpaperPlatformProbe.java.in").read_bytes())
            sources = [APP / (name + ".java") for name in ("WallpaperImageFormat", "DesktopSnapshot", "LocalBackupRequest",
                       "LocalBackupShelf", "WallpaperSlotStore", "WallpaperSlots", "WallpaperCenterCrop", "PhotoOrientation")]
            javac = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            subprocess.run(javac + ["-d", tmp, *sources, *[work / n for n in names],
                                    probe, platform], check=True, timeout=30)
            result = subprocess.run(["java", "-cp", tmp, "com.android.launcher3.WallpaperBackupJourneyProbe",
                                    tmp], text=True, capture_output=True, timeout=30)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("private shelf, stale and locked review, and SYSTEM-only restore passed",
                          result.stdout)
            self.assertIn("HD synthetic WebP transport, bounded review and cold backup passed", result.stdout)

    def test_both_wallpaper_slot_tiles_offer_original_camera(self):
        source = (APP / "WallpaperSlotsActivity.java").read_text(encoding="utf-8")
        # Both decks use this exact shared tile. Older code went straight to ACTION_OPEN_DOCUMENT.
        self.assertIn("() -> chooseSource(snapshot, mode, slot)", source,
                      "M234's weekly/rotating tile has no way to open the original still-camera entry")

    def test_activity_receipt_and_explicit_android_transport(self):
        manifest = ET.parse(ROOT / "app/src/main/AndroidManifest.xml")
        ns = "{http://schemas.android.com/apk/res/android}"
        permissions = {node.get(ns + "name") for node in manifest.findall("./uses-permission")}
        self.assertIn("android.permission.SET_WALLPAPER", permissions)
        for permission in ("READ_EXTERNAL_STORAGE", "WRITE_EXTERNAL_STORAGE", "READ_MEDIA_IMAGES"):
            self.assertNotIn("android.permission." + permission, permissions)
        self.assertNotIn("android.permission.QUERY_ALL_PACKAGES", permissions)
        gallery_queries = [intent for intent in manifest.findall("./queries/intent")
                           if any(node.get(ns + "name") == "android.intent.category.APP_GALLERY"
                                  for node in intent.findall("./category"))]
        self.assertEqual(len(gallery_queries), 1)
        self.assertEqual([(node.tag, node.get(ns + "name")) for node in gallery_queries[0]],
                         [("action", "android.intent.action.MAIN"), ("category", "android.intent.category.APP_GALLERY")])
        activity = manifest.find("./application/activity[@%sname='com.android.launcher3.WallpaperSlotsActivity']" % ns)
        self.assertIsNotNone(activity)
        self.assertEqual(activity.get(ns + "exported"), "false")
        self.assertEqual(len(activity), 0)

        source = (APP / "WallpaperSlotsActivity.java").read_text(encoding="utf-8")
        self.assertNotIn("takePersistableUriPermission", source)
        self.assertEqual(source.count("WallpaperSlotsPlatform.applyHome("), 1)
        # P9OwnershipProbe exercises the production Services click listener,
        # including loss/restoration of focus before Wallpaper dispatch.

        def extract(signature):
            first = source.index(signature)
            first_line = source[first:source.index("\n", first)]
            if first_line.endswith(" }"):
                return first_line
            return source[first:source.index("\n    }", first) + len("\n    }")]

        route = "\n".join(extract(signature) for signature in ("    private static final class Pick",
                          "    @Override protected void onActivityResult(", "    private WallpaperCenterCrop importFrame(",
                          "    private static final class Imported", "    private void performImport(",
                          "    private void chooseSource(", "    private boolean ownsSource(",
                          "    private boolean captureForeground(", "    private void prepareCapture(",
                          "    private void interruptCaptureDecode(", "    private boolean takePhoto(",
                          "    private void showImported(", "    private void choose(WallpaperSlots",
                          "    private boolean ready()", "    private void bindSlotControl(",
                          "    private void preview(Bitmap"))
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            exact = root / "WallpaperSlotsPlatform.java"
            platform = (APP / exact.name).read_text(encoding="utf-8")
            exact.write_text(re.sub(r"(?m)^import android\.[^;]+;\n", "", platform), encoding="utf-8")
            frame = root / "WallpaperImportFrame.java"
            frame.write_text(re.sub(r"(?m)^import android\.[^;]+;\n", "",
                                    (APP / frame.name).read_text(encoding="utf-8")), encoding="utf-8")
            decode = root / "WallpaperImportDecode.java"
            decode.write_text(re.sub(r"(?m)^import android\.[^;]+;\n", "",
                                    (APP / decode.name).read_text(encoding="utf-8")), encoding="utf-8")
            platform_probe = root / "WallpaperPlatformProbe.java"
            platform_probe.write_bytes((ROOT / "tests/analysis/WallpaperPlatformProbe.java.in").read_bytes())
            owner_probe = root / "WallpaperOwnerRouteProbe.java"
            template = (ROOT / "tests/analysis/WallpaperOwnerRouteProbe.java.in").read_text(encoding="utf-8")
            owner_probe.write_text(template.replace("$ACTIVITY", route), encoding="utf-8")
            gallery_probe = root / "WallpaperGalleryProbe.java"
            gallery_template = (ROOT / "tests/analysis/WallpaperGalleryProbe.java.in").read_text(encoding="utf-8")
            gallery_probe.write_text(gallery_template.replace("$GALLERY", extract("    private void gallery()")),
                                     encoding="utf-8")
            javac = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            sources = [APP / n for n in ("WallpaperSlots.java", "WallpaperImageFormat.java", "WallpaperSlotStore.java", "WallpaperCenterCrop.java", "PhotoOrientation.java")]
            subprocess.run(javac + ["-source", "8", "-target", "8", "-Xlint:-options",
                                    "-d", tmp, *sources, exact, frame, decode, platform_probe, owner_probe, gallery_probe], check=True, timeout=30)
            for harness, count in (("WallpaperPlatformProbe", 22), ("WallpaperOwnerRouteProbe", 12),
                                   ("WallpaperGalleryProbe", 11)):
                result = subprocess.run(["java", "-cp", tmp, "com.android.launcher3." + harness],
                                        text=True, capture_output=True, timeout=30)
                self.assertEqual(result.returncode, 0, result.stderr)
                self.assertIn(f"{count} host controls passed", result.stdout)
                if harness == "WallpaperOwnerRouteProbe":
                    self.assertIn("45 camera route controls passed", result.stdout)
                if harness == "WallpaperPlatformProbe":
                    self.assertIn("12 geometry and raster controls passed", result.stdout)
                    self.assertIn("10 controls passed", result.stdout)
