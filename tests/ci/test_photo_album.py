"""Targeted host controls for the exact album selection, URI boundary and editor handoff."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main"
JAVA = APP / "java/com/android/launcher3"


class PhotoAlbumTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "Java development runtime required")
    def test_selection_order_and_explicit_revocation_reconfirmation(self):
        probe = '''
package com.android.launcher3;
import java.util.Arrays;
import java.util.List;
public final class AlbumProbe {
    private static void check(boolean yes) { if (!yes) throw new AssertionError(); }
    public static void main(String[] args) {
        PhotoAlbumSelection<String> s = new PhotoAlbumSelection<>(Arrays.asList("a", "b", "a", "c"));
        check(s.sources().equals(Arrays.asList("a", "b", "c")));
        check(s.count() == 0 && s.finish(x -> true).isEmpty());
        check(!s.toggle("foreign") && s.count() == 0);
        s.toggle("c"); s.toggle("a"); s.toggle("b"); s.toggle("a"); s.toggle("a");
        check(s.order("c") == 1 && s.order("b") == 2 && s.order("a") == 3);
        check(s.finish(x -> !x.equals("b")).isEmpty());
        check(s.order("c") == 1 && s.order("a") == 2 && s.order("b") == 0);
        List<String> result = s.finish(x -> true);
        check(result.equals(Arrays.asList("c", "a")));
        // Closing preview without acceptance leaves the same ordered album available.
        check(s.finish(x -> true).equals(result));
        s.cancel();
        check(s.count() == 0 && !s.toggle("a") && s.finish(x -> true).isEmpty());
        check(result.equals(Arrays.asList("c", "a")));
    }
}
'''
        with tempfile.TemporaryDirectory() as temp:
            helper = Path(temp) / "AlbumProbe.java"
            helper.write_text(probe, encoding="utf-8")
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            result = subprocess.run(compiler + ["-d", temp, helper, JAVA / "PhotoAlbumSelection.java"],
                                    capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stderr)
            result = subprocess.run(["java", "-cp", temp, "com.android.launcher3.AlbumProbe"],
                                    capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stderr)

    def test_album_uses_only_item_grants_and_keeps_secure_explicit_handoff(self):
        metadata = (JAVA / "PhotoAlbumInfo.java").read_text(encoding="utf-8")
        album = (JAVA / "PhotoAlbumDialog.java").read_text(encoding="utf-8")
        photo = (JAVA / "PhotoActivity.java").read_text(encoding="utf-8")
        preview = (JAVA / "PhotoReviewDialog.java").read_text(encoding="utf-8")
        self.assertEqual(metadata.count(".query("), 1)
        self.assertIn(".query(item, columns, null, null, null)", metadata)
        self.assertIn("checkUriPermission(item, Process.myPid()", metadata)
        self.assertNotIn("EXTERNAL_CONTENT_URI", metadata)
        self.assertNotIn("takePersistableUriPermission", album + photo + metadata)
        self.assertIn("PhotoReviewSelection.read(result, getPackageName())", photo)
        self.assertIn("selection.finish(item -> PhotoAlbumInfo.granted(owner, item))", album)
        self.assertIn("if (closed.accepted()) album.close();\n                else album.resume();", photo)
        self.assertIn("if (!PhotoAlbumInfo.granted(owner, source))", preview)
        self.assertIn("FLAG_SECURE", album)
        self.assertNotIn("READ_MEDIA_IMAGES", (APP / "AndroidManifest.xml").read_text(encoding="utf-8"))
        names = []
        for config in ("values", "values-zh-rCN"):
            names.append({node.get("name") for node in ET.parse(APP / "res" / config / "photo_album.xml").getroot()})
        self.assertEqual(names[0], names[1])
        self.assertIn("photo_album_finish", names[0])

    def test_crop_routes_keep_m304_toolbar_and_separate_screen_crop(self):
        crop = (JAVA / "SquareCropView.java").read_text(encoding="utf-8")
        photo, theme = crop.split("// The settings-theme crop retains", 1)
        self.assertIn("R.string.photo_crop_back", photo)
        self.assertIn("R.string.photo_crop_done", photo)
        self.assertIn("R.color.photo_crop_stage", photo)
        self.assertIn("back.setOnClickListener(v -> editor.dismiss())", photo)
        self.assertNotIn(".setNeutralButton", photo)
        self.assertIn(".setNeutralButton(R.string.photo_adjust", theme)
        self.assertIn("if (confirm.use(view.crop)) editor.dismiss()", theme)
        colors = {n.get("name"): n.text for n in ET.parse(APP / "res/values/photo_crop.xml").getroot()
                  if n.tag == "color"}
        self.assertEqual(colors, {"photo_crop_toolbar": "#fff7657c", "photo_crop_stage": "#ff2b2b2b"})
