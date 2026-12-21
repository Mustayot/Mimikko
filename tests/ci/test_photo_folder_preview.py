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
    static final class AlbumRoute {
        static final class View {
            boolean attached=true;
            boolean isAttachedToWindow() { return attached; }
        }
        static final class Card {
            final Object thumb=new Object();
            final String group;
            Card(String group) { this.group=group; }
            String bucket() { return group; }
        }
        final Map<String,Card> cards=new HashMap<>();
        final Set<String> grants=new HashSet<>(Arrays.asList("a","b","c"));
        final PhotoAlbumSelection<String> selection=new PhotoAlbumSelection<>(Arrays.asList("a","b","c"));
        PhotoAlbumSelection.Preview<String> selectionPreview;
        boolean showing=true, lost;
        String filter="folder";
        boolean canPresent() { return showing; }
        boolean granted(String item) { return grants.contains(item); }
        void refreshGrants() {
            for (String source : selection.sources()) {
                if (!granted(source)) {
                    cards.remove(source);
                    selection.drop(source);
                }
            }
        }
        void render() {}
        void showAlbumPreview(PhotoAlbumSelection.Preview<String> preview) { selectionPreview=preview; }
        $PRODUCTION
    }
    static void require(boolean ok, String reason) { if (!ok) throw new AssertionError(reason); }
    public static void main(String[] ignored) {
        AlbumRoute actual=new AlbumRoute();
        actual.cards.put("a",new AlbumRoute.Card("folder"));
        actual.cards.put("b",new AlbumRoute.Card("other"));
        AlbumRoute.Card target=new AlbumRoute.Card("folder");
        actual.cards.put("c",target);
        AlbumRoute.View tile=new AlbumRoute.View();
        tile.attached=false;
        actual.openFolderPreview(tile,"c",target);
        require(actual.selectionPreview==null,"detached album tile opened a preview");
        tile.attached=true;
        actual.filter="other";
        actual.openFolderPreview(tile,"c",target);
        require(actual.selectionPreview==null,"stale folder tile opened a preview");
        actual.filter="folder";
        actual.toggleCard(tile,"a",actual.cards.get("a"));
        require(actual.selection.count()==1 && actual.selectionPreview==null,"select control also opened a preview");
        actual.openFolderPreview(tile,"c",target);
        require(actual.selectionPreview.pages().equals(Arrays.asList("a","c"))
                && actual.selectionPreview.start()==1 && actual.selection.count()==1,
                "actual album tile did not open the exact visible folder without selecting");
        actual.selectionPreview=null;
        actual.grants.remove("c");
        actual.openFolderPreview(tile,"c",target);
        require(actual.selectionPreview==null,"revoked tile opened a different photo as fallback");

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
            album = (SOURCE / "PhotoAlbumDialog.java").read_text()
            start = album.index("    private boolean presentedCard(")
            stop = album.index("    private void openSelectionPreview(", start)
            self.assertIn("cell.setOnClickListener(view -> openFolderPreview(view, item, card))", album)
            self.assertIn("mark.setOnClickListener(view -> toggleCard(view, item, card))", album)
            methods = album[start:stop].replace("Uri", "String")
            probe.write_text(PROBE.replace("$PRODUCTION", methods))

            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            SOURCE / "PhotoAlbumSelection.java", probe], check=True)
            subprocess.run(["java", "-cp", tmp, "com.android.launcher3.PhotoFolderPreviewProbe"], check=True)
