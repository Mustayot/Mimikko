"""Targeted host controls for the exact album selection, URI boundary and editor handoff."""
from pathlib import Path
import re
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
import java.util.HashSet;
import java.util.Set;
import java.util.Map;
import java.util.LinkedHashMap;
public final class AlbumProbe {
    static final class R { static final class string { static final int photo_album_other = 1; } }
    static final class Owner { String getString(int id) { return "No folder"; } }
    static final class Info {
        final String name, folderName;
        Info(String name, String folderName) { this.name = name; this.folderName = folderName; }
    }
    static final class Card {
        final Object thumb = new Object();
        final Info info;
        Card(String name, String folder) { info = new Info(name, folder); }
        String bucket() { return info.folderName; }
    }
    final Owner owner = new Owner();
    final Set<String> grants = new HashSet<>(Arrays.asList("a", "b", "late"));
    final PhotoAlbumSelection<String> selection = new PhotoAlbumSelection<>(Arrays.asList("a", "b", "late"));
    final PhotoAlbumCardCache<String, Card> cards = new PhotoAlbumCardCache<>();
    boolean lost, menuClosed;
    Map<String, String> shownFolders;
    boolean granted(String item) { return grants.contains(item); }
    void closeFolders() { menuClosed = true; shownFolders = null; }
    $PRESENTATION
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

        // Use the exact cache read by renderCard and the folder chooser. The
        // production refresh must retire a displayed title, not just uncheck it.
        AlbumProbe album = new AlbumProbe();
        check(album.cards.publish("a", new Card("portrait", "public folder"), album::granted));
        check(album.cards.publish("b", new Card("letter", "private folder"), album::granted));
        album.selection.toggle("a"); album.selection.toggle("b");
        album.shownFolders = album.availableFolders();
        check(album.shownFolders.containsValue("private folder"));
        check("letter".equals(album.cards.get("b").info.name));
        Card queued = new Card("late private pixels", "private folder");
        album.grants.remove("b"); album.grants.remove("late");
        check(!album.cards.publish("late", queued, album::granted) && album.cards.get("late") == null);
        album.refreshGrants();
        check(album.cards.get("b") == null && !album.availableFolders().containsValue("private folder"));
        check(album.menuClosed && album.lost && album.selection.count() == 1);
        check("portrait".equals(album.cards.get("a").info.name));
        check(album.availableFolders().containsValue("public folder"));
    }
}
'''
        production = (JAVA / "PhotoAlbumDialog.java").read_text(encoding="utf-8")
        methods = re.findall(r"^    private (?:Map<String, String> availableFolders|void refreshGrants)\(\) \{.*?^    \}",
                             production, re.M | re.S)
        self.assertEqual(len(methods), 2)
        probe = probe.replace("$PRESENTATION", "\n".join(methods).replace("Uri item", "String item"))
        with tempfile.TemporaryDirectory() as temp:
            helper = Path(temp) / "AlbumProbe.java"
            helper.write_text(probe, encoding="utf-8")
            compiler = [shutil.which("javac")] if shutil.which("javac") else [
                "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]
            result = subprocess.run(compiler + ["-d", temp, helper, JAVA / "PhotoAlbumSelection.java",
                                                JAVA / "PhotoAlbumCardCache.java"],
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
        self.assertIn(".query(item, columns, null, null, null, signal)", metadata)
        self.assertIn("checkUriPermission(item, Process.myPid()", metadata)
        self.assertNotIn("EXTERNAL_CONTENT_URI", metadata)
        self.assertNotIn("takePersistableUriPermission", album + photo + metadata)
        self.assertIn("PhotoReviewSelection.read(result, getPackageName())", photo)
        self.assertIn("selection.finish(this::granted)", album)
        self.assertIn("return PhotoAlbumInfo.granted(owner, item);", album)
        self.assertIn("if (closed.accepted()) album.close();\n                else album.resume();", photo)
        self.assertIn("if (!PhotoAlbumInfo.granted(owner, source))", preview)
        self.assertIn("FLAG_SECURE", album)
        self.assertIn("cards.publish(item, card, this::granted)", album)
        self.assertIn("Card revoked = cards.remove(item)", album)
        self.assertIn("if (!focused) clearPresentation()", album)
        self.assertIn("shownFolders.entrySet()", album)
        self.assertIn("pickerAlbum.setOwnerForeground(false)", photo)
        self.assertIn("PhotoReviewLoad.abort(metadata::cancel)", album)
        self.assertNotIn("READ_MEDIA_IMAGES", (APP / "AndroidManifest.xml").read_text(encoding="utf-8"))
        names = []
        for config in ("values", "values-zh-rCN"):
            names.append({node.get("name") for node in ET.parse(APP / "res" / config / "photo_album.xml").getroot()})
        self.assertEqual(names[0], names[1])
        self.assertIn("photo_album_finish", names[0])

    def test_selection_preview_reuses_guarded_finish_and_retires_stale_dialog(self):
        album = (JAVA / "PhotoAlbumDialog.java").read_text(encoding="utf-8")
        self.assertIn("setNeutralButton(owner.getString(R.string.photo_album_preview, 0), null)", album)
        self.assertIn("selection.preview(this::granted)", album)
        self.assertIn("if (selectionPreview != closed) return;", album)
        self.assertIn("if (!closed.accepted() || !publishSelection()) resume();", album)
        self.assertIn("if (closed.emptySelection()) {", album)
        self.assertIn("Toast.makeText(owner, R.string.photo_album_choose_one, Toast.LENGTH_SHORT)", album)
        self.assertIn("if (canPresent() && selectionPreview == null && !publishSelection()) render();", album)
        self.assertIn("selectionPreview = null;\n        if (preview != null) preview.close();", album)

    def test_crop_routes_keep_m304_toolbar_and_separate_screen_crop(self):
        crop = (JAVA / "SquareCropView.java").read_text(encoding="utf-8")
        photo, theme = crop.split("// The settings-theme crop retains", 1)
        self.assertIn("R.string.photo_crop_back", photo)
        self.assertIn("R.string.photo_crop_done", photo)
        self.assertIn("R.color.photo_crop_stage", photo)
        self.assertIn("back.setOnClickListener(v -> editor.dismiss())", photo)
        self.assertNotIn(".setNeutralButton", photo)
        self.assertIn(".setNeutralButton(R.string.photo_adjust", theme)
        self.assertIn("new SquareCropView(owner, image, start, title == R.string.photo_square)", photo)
        screen = photo.split("static AlertDialog openScreen(", 1)[1].split("private interface Confirm", 1)[0]
        self.assertIn("SquareCrop.screen(image.getWidth(), image.getHeight(),", screen)
        self.assertIn("return show(owner, image, start, R.string.settings_theme_crop", screen)
        done = theme.split("accept.setOnClickListener(v -> {", 1)[1].split("});", 1)[0]
        self.assertRegex(
            done,
            r"if \(!editor.isShowing\(\) \|\| owner.isFinishing\(\) \|\| owner.isDestroyed\(\)\) return;\s+"
            r"if \(view.releaseBounds && \(!v.isAttachedToWindow\(\) \|\| !v.hasWindowFocus\(\)\)\) return;\s+"
            r"if \(confirm.use\(view.coveredCrop\(\)\)\) editor.dismiss\(\);",
        )
        covered = crop.split("private SquareCrop coveredCrop() {", 1)[1].split("\n    }", 1)[0]
        self.assertRegex(
            covered,
            r"^\s+stopCorrection\(\);\s+if \(releaseBounds\) crop = crop.covered\(\);\s+"
            r"invalidate\(\);\s+return crop;\s*$",
        )
        colors = {n.get("name"): n.text for n in ET.parse(APP / "res/values/photo_crop.xml").getroot()
                  if n.tag == "color"}
        self.assertEqual(colors, {"photo_crop_toolbar": "#fff7657c", "photo_crop_stage": "#ff2b2b2b"})
