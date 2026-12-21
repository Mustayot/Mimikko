"""Exercise the original album's folder preview without Android or a photo provider."""
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / "app/src/main/java/com/android/launcher3"
PROBE = """package com.android.launcher3;
import java.util.*;
final class PhotoFolderPreviewProbe {
    static void require(boolean ok, String reason) { if (!ok) throw new AssertionError(reason); }
    public static void main(String[] ignored) {
        PhotoAlbumSelection<String> album = new PhotoAlbumSelection<>(Arrays.asList("a","b","c","d"));
        Set<String> granted = new HashSet<>(Arrays.asList("a","b","c","d","foreign"));
        List<String> visible = new ArrayList<>(Arrays.asList("c","a","c","d","foreign"));
        album.toggle("b");
        PhotoAlbumSelection.Preview<String> preview = album.previewFolder(visible,"c",granted::contains);
        visible.clear();
        require(preview != null && preview.start()==1, "exact tapped item, not first page or selection order");
        require(preview.pages().equals(Arrays.asList("a","c","d")), "fixed authorized folder snapshot");
        require(preview.count()==1 && !preview.checked("c"), "opening must not select the tapped image");
        require(!preview.toggle("foreign") && !preview.toggle("b"), "no foreign or off-folder edits");
        require(preview.toggle("c") && preview.checked("c"), "explicit checkbox changes live order");
        granted.remove("c");
        require(!preview.available("c") && !preview.toggle("c"), "revoked page cannot be read or chosen");
        require(preview.finish()==PhotoAlbumSelection.Preview.Finish.GRANT_LOST, "require explicit reconfirmation");
        require(preview.finish()==PhotoAlbumSelection.Preview.Finish.READY, "valid outside-folder pick remains");
        require(album.finish(granted::contains).equals(Arrays.asList("b")), "no implicit album replacement");
        preview.close();
        require(!preview.toggle("d") && preview.finish()==PhotoAlbumSelection.Preview.Finish.RETIRED, "retired window");
        require(album.previewFolder(Arrays.asList("a","c","d"),"c",granted::contains)==null, "no fallback after revocation");
        require(album.previewFolder(Arrays.asList("a","c","d"),"b",granted::contains)==null, "no off-folder starting item");
        PhotoAlbumSelection.Preview<String> selected = album.preview(granted::contains);
        require(selected.start()==0 && selected.pages().equals(Arrays.asList("b")), "unchanged selected-only branch");
        album.cancel();
        require(album.previewFolder(Arrays.asList("a","d"),"d",granted::contains)==null, "closed album");
    }
}
"""


class PhotoFolderPreviewTest(unittest.TestCase):
    def test_model_keeps_granted_order_exact_start_and_live_selection(self):
        with tempfile.TemporaryDirectory() as tmp:
            probe = Path(tmp) / "PhotoFolderPreviewProbe.java"
            probe.write_text(PROBE)
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            SOURCE / "PhotoAlbumSelection.java", probe], check=True)
            subprocess.run(["java", "-cp", tmp, "com.android.launcher3.PhotoFolderPreviewProbe"], check=True)
