"""Run the real New shortcut editor reorder, adapter count and packed selection with host doubles."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

JAVA = Path(__file__).resolve().parents[2] / "app/src/main/java/com/android/launcher3"


def method(source, signature):
    start = source.index(signature)
    end = source.index("{", start) + 1
    depth = 1
    while depth:
        depth += (source[end] == "{") - (source[end] == "}")
        end += 1
    return source[start:end]


class ShortcutDragCapacityTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_wide_tile_changes_add_cell_only_in_the_owned_preview(self):
        grid = (JAVA / "ShortcutDragGrid.java").read_text()
        pool = (JAVA / "HomeShortcutPool.java").read_text()
        editor = (JAVA / "HomeShortcutEditor.java").read_text()
        self.assertIn("awaitingRefresh || drag != null", grid)
        self.assertIn("grid.post(this::render)", editor)
        count = method(grid, "public int getItemCount()")
        pieces = {
            "$COUNT": count, "$NEW": str("showAdd" in count).lower(),
            "$OFFER": method(pool, "static final class ReorderOffer"),
            "$SAME": method(pool, "static boolean sameSlot("),
            "$SELECTED": method(pool, "private static Item<AppInfo> selectedSlot("),
            "$MOVE": method(grid, "public boolean onMove(RecyclerView"),
            "$FINISH": method(grid, "private void finish(boolean commit, boolean notify)"),
            "$ADD": method(grid, "private void refreshAddPresence(") if "private void refreshAddPresence(" in grid else "",
        }
        probe = r'''package com.android.launcher3;
import java.util.*;
import com.android.launcher3.ShortcutProjection.Item;
import com.android.launcher3.HomeShortcutPool.ReorderOffer;
final class AppInfo {}
final class HomeShortcutPool {
    $SAME
    $SELECTED
    $OFFER
    static ReorderOffer offer(List<Item<AppInfo>> shown, ShortcutSelection saved) {
        return new ReorderOffer(shown, saved);
    }
}
final class CapacityProbe {
    final List<String> events = new ArrayList<>();
    final Tiles tiles = new Tiles();
    final List<List<Item<AppInfo>>> settlements = new ArrayList<>();
    final java.util.function.BiConsumer<ReorderOffer,List<Item<AppInfo>>> settle = (owner,result)->settlements.add(result);
    boolean singlePointer = true, closed, awaitingRefresh, showAdd;
    Runnable add;
    List<Item<AppInfo>> rows = new ArrayList<>();
    final ReorderOffer offer;
    final ShortcutSelection saved;
    ShortcutDragOrder<Item<AppInfo>> drag;
    CapacityProbe(int units,int widePosition,String hidden) {
        List<Item<AppInfo>> all = new ArrayList<>();
        for(int i=0;i<units;i++) all.add(item("a"+i));
        all.add(widePosition,item(ShortcutPresets.TODAY));
        List<ShortcutSelection.Pin> pins = new ArrayList<>();
        for(Item<AppInfo> app:all) pins.add(app.explicitPin());
        saved=ShortcutSelection.read(null,pins);
        List<ShortcutSelection.Pin> placed = saved.placedPins();
        for(Item<AppInfo> app:all) {
            if(placed.contains(app.explicitPin())&&!app.preset.id.equals(hidden)) rows.add(app);
        }
        offer=HomeShortcutPool.offer(rows,saved);
        showAdd=saved.occupied()<16;
        if(showAdd || $NEW) add=()->{ throw new AssertionError("unexpected Add action"); };
    }
    static Item<AppInfo> item(String id) {
        return new Item<>(new ShortcutPresets.Preset(id,Collections.emptyList(),null),null);
    }
    static final class RecyclerView {}
    static final class ViewHolder {
        final int index;
        ViewHolder(int index){this.index=index;}
        int getAdapterPosition(){return index;}
    }
    final class Tiles {
        $COUNT
        void notifyItemMoved(int from,int to){events.add("move:"+from+":"+to);}
        void notifyItemInserted(int p){events.add("insert:"+p);}
        void notifyItemRemoved(int p){events.add("remove:"+p);}
    }
    $MOVE
    $FINISH
    $ADD
    private boolean validPosition(int p){return p>=0&&p<rows.size();}
    void start(int p){drag=new ShortcutDragOrder<>(rows,p);}
    boolean move(int a,int b){return onMove(new RecyclerView(),new ViewHolder(a),new ViewHolder(b));}
    static void check(boolean pass,String detail){if(!pass)throw new AssertionError(detail);}
    void events(String... expected){check(events.equals(Arrays.asList(expected)),"adapter updates "+events);}
    public static void main(String[] args){
        CapacityProbe growing=new CapacityProbe(13,0,null);
        String original=growing.saved.encode();
        check(growing.tiles.getItemCount()==15,"initial Add visible");
        growing.start(0);
        check(growing.move(0,3)&&growing.tiles.getItemCount()==14,"wide tile's row gap must remove Add at sixteen");
        growing.events("move:0:3","remove:14");
        check(!growing.move(3,14),"Add cannot be a target");
        check(growing.move(3,0)&&growing.tiles.getItemCount()==15,"backtracking restores the tail before idle");
        growing.events("move:0:3","remove:14","move:3:0","insert:14");
        growing.finish(true,true);
        check(growing.settlements.size()==1&&growing.settlements.get(0)==null&&growing.saved.encode().equals(original),"backtracked release has no edit");
        List<Item<AppInfo>> wrong=new ArrayList<>(growing.offer.shown);
        wrong.set(0,new Item<>(wrong.get(0).preset,new ShortcutProjection.Activity<>("4:allowed/app.Main","allowed",false,new AppInfo())));
        check(!growing.offer.allows(wrong),"same preset cannot swap its exact target during preview");

        CapacityProbe shrinking=new CapacityProbe(13,3,null);
        check(shrinking.tiles.getItemCount()==14,"full initial order has no Add");
        shrinking.start(3);
        check(shrinking.move(3,0)&&shrinking.tiles.getItemCount()==15,"space released in preview inserts Add immediately");
        shrinking.events("move:3:0","insert:14");
        shrinking.finish(false,true);
        check(shrinking.settlements.size()==1&&shrinking.settlements.get(0)==null&&shrinking.awaitingRefresh
                &&shrinking.tiles.getItemCount()==15,"cancel waits for notified authoritative rebind");

        CapacityProbe over=new CapacityProbe(14,0,null);
        over.start(0);
        check(!over.move(0,3)&&over.tiles.getItemCount()==15,"17 packed cells refused");
        over.events();

        CapacityProbe legacy=new CapacityProbe(14,3,null);
        original=legacy.saved.encode();
        List<Item<AppInfo>> initialRows=new ArrayList<>(legacy.rows);
        check(legacy.saved.occupied()==17&&legacy.saved.pins().size()==15
                &&legacy.saved.placedPins().size()==14&&legacy.saved.byId("a13")!=null
                &&!legacy.saved.placedPins().contains(legacy.saved.byId("a13"))
                &&legacy.tiles.getItemCount()==14&&!legacy.offer.hasAdd(initialRows),"legacy overflow clips only a13 and has no Add");
        legacy.start(3);
        check(legacy.move(3,0)&&legacy.tiles.getItemCount()==14&&!legacy.offer.hasAdd(legacy.rows),
                "repair packs to sixteen but still has no Add");
        legacy.events("move:3:0");
        check(!legacy.move(0,7)&&legacy.tiles.getItemCount()==14,"different legacy-overflowing order remains refused");
        legacy.events("move:3:0");
        check(legacy.move(0,3)&&legacy.rows.equals(initialRows)&&legacy.tiles.getItemCount()==14
                &&!legacy.offer.hasAdd(legacy.rows),"exact legacy overflow backtrack restores initial order with no Add");
        legacy.events("move:3:0","move:0:3");
        legacy.finish(true,true);legacy.finish(true,true);
        check(legacy.settlements.size()==1&&legacy.settlements.get(0)==null&&legacy.saved.encode().equals(original),
                "release after exact legacy backtrack leaves saved seventeen-cell order unchanged");
        legacy.events("move:3:0","move:0:3");

        CapacityProbe hidden=new CapacityProbe(13,0,"a1");
        original=hidden.saved.encode();
        hidden.start(0);
        check(hidden.move(0,2)&&hidden.tiles.getItemCount()==13,"invisible unit still creates a packed row gap");
        hidden.events("move:0:2","remove:13");
        hidden.finish(true,true);hidden.finish(true,true);
        check(hidden.settlements.size()==1&&hidden.settlements.get(0)!=null&&hidden.saved.encode().equals(original),"one proposal, no write from preview");
    }
}
'''
        for key, body in pieces.items():
            probe = probe.replace(key, body)
        with tempfile.TemporaryDirectory() as tmp:
            source = Path(tmp) / "CapacityProbe.java"
            source.write_text(probe)
            names = ("ShortcutSelection", "ShortcutPresets", "ShortcutProjection", "ShortcutDragOrder")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp, str(source),
                            *(str(JAVA / (name + ".java")) for name in names)], check=True, timeout=25)
            subprocess.run(["java", "-cp", tmp, "com.android.launcher3.CapacityProbe"], check=True, timeout=20)
