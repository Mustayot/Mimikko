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
        final PhotoAlbumCardCache<String,Card> cards=new PhotoAlbumCardCache<>();
        final Queue<Runnable> ui=new ArrayDeque<>();
        final Set<String> grants=new HashSet<>(Arrays.asList("a","b","c"));
        final PhotoAlbumSelection<String> selection;
        final boolean single;
        int publishes;
        AlbumRoute() { this(false); }
        AlbumRoute(boolean single) {
            this.single = single;
            selection = new PhotoAlbumSelection<>(Arrays.asList("a","b","c"), single);
        }
        final class Dialog { void hide() { showing = false; } }
        final Dialog dialog = new Dialog();
        List<String> delivered;
        final java.util.function.Consumer<List<String>> review = sources -> {
            publishes++;
            delivered = sources;
        };
        PhotoAlbumSelection.Preview<String> selectionPreview;
        boolean showing=true, owned=true, lost;
        int renders;
        Map<String,String> shownFolders;
        String filter="folder";
        boolean canPresent() { return owned && showing; }
        boolean owns() { return owned; }
        boolean granted(String item) { return grants.contains(item); }
        Map<String,String> availableFolders() { return Collections.emptyMap(); }
        void closeFolders() { shownFolders=null; }
        void render() { renders++; }
        void queueCard(String item, Card card) { ui.add(() -> publishLoadedCard(item,card)); }
        void showAlbumPreview(PhotoAlbumSelection.Preview<String> preview) {
            selectionPreview=preview;
            if (preview!=null) showing=false;
        }
        $PRODUCTION
    }
    static void require(boolean ok, String reason) { if (!ok) throw new AssertionError(reason); }
    private static void queuedGrantLoss() {
        AlbumRoute route=new AlbumRoute();
        AlbumRoute.Card first=new AlbumRoute.Card("folder");
        AlbumRoute.Card other=new AlbumRoute.Card("other");
        route.cards.publish("a",first,route::granted);
        route.cards.publish("b",other,route::granted);
        route.selection.toggle("a"); route.selection.toggle("b");
        // The background decode queues a live card before the album is hidden.
        route.queueCard("c", new AlbumRoute.Card("other"));
        route.openFolderPreview(new AlbumRoute.View(),"a",first);
        PhotoAlbumSelection.Preview<String> preview=route.selectionPreview;
        require(route.owned && !route.showing && preview.pages().equals(Arrays.asList("a"))
                && preview.count()==2,"queue setup should hide the live album with both checked items");
        route.grants.remove("b");
        route.ui.remove().run();
        require(route.renders==0 && route.cards.get("b")==null && preview.count()==1,
                "production queued grant refresh did not retire the checked off-folder photo");
        require(preview.finish()==PhotoAlbumSelection.Preview.Finish.GRANT_LOST,
                "first Finish advanced after the hidden album dropped an off-folder pick");
        require(preview.finish()==PhotoAlbumSelection.Preview.Finish.READY,
                "the next deliberate Finish must acknowledge only once");
        route.selection.toggle("c"); // New checked grant outside the fixed folder pages.
        route.grants.remove("c");
        route.queueCard("a", first);
        route.ui.remove().run();
        require(preview.finish()==PhotoAlbumSelection.Preview.Finish.GRANT_LOST
                && preview.finish()==PhotoAlbumSelection.Preview.Finish.READY,
                "a later selection loss must be acknowledged again");
        require(preview.toggle("a") && preview.finish()==PhotoAlbumSelection.Preview.Finish.EMPTY,
                "a manual uncheck is not a loss of permission");
        route.selection.toggle("a");
        route.grants.remove("a");
        preview.close();
        route.owned=false;
        route.queueCard("a", first);
        route.ui.remove().run();
        require(route.selection.count()==1 && preview.finish()==PhotoAlbumSelection.Preview.Finish.RETIRED,
                "retired owner received a queued revoke or acknowledged Finish");
    }

    public static void main(String[] ignored) {
        queuedGrantLoss();
        AlbumRoute actual=new AlbumRoute();
        actual.cards.publish("a",new AlbumRoute.Card("folder"),actual::granted);
        actual.cards.publish("b",new AlbumRoute.Card("other"),actual::granted);
        AlbumRoute.Card target=new AlbumRoute.Card("folder");
        actual.cards.publish("c",target,actual::granted);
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
        actual.showing=true;
        actual.grants.remove("c");
        actual.openFolderPreview(tile,"c",target);
        require(actual.selectionPreview==null,"revoked tile opened a different photo as fallback");

        AlbumRoute theme = new AlbumRoute(true);
        AlbumRoute.Card themeCard = new AlbumRoute.Card("folder");
        theme.cards.publish("b",themeCard,theme::granted);
        theme.toggleCard(tile,"b",themeCard);
        theme.toggleCard(tile,"b",themeCard);
        require(theme.selection.count()==1 && theme.publishes==1 && actual.publishes==0
                && theme.delivered.equals(Collections.singletonList("b")) && !theme.selection.toggle("a"), "single grid pick must return once without affecting ordinary multi-mode");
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
            self.assertIn("owner.runOnUiThread(() -> publishLoadedCard(item, card))", album)
            publish = album[album.index("    private void publishLoadedCard("):album.index("    private Card read(")]
            refresh = album[album.index("    private void refreshGrants("):album.index("    private void closeFolders(")]
            confirm = album[album.index("    private boolean publishSelection("):album.index("    void resume(")]
            methods = (album[start:stop] + publish + refresh + confirm).replace("Uri", "String")
            probe.write_text(PROBE.replace("$PRODUCTION", methods))

            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            SOURCE / "PhotoAlbumSelection.java", SOURCE / "PhotoAlbumCardCache.java",
                            probe], check=True)
            subprocess.run(["java", "-cp", tmp, "com.android.launcher3.PhotoFolderPreviewProbe"], check=True)
