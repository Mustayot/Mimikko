"""Original Old replacement pool: native list callbacks, visible anchors, and finite input modes."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "app/src/main/java/com/android/launcher3"

STUBS = {
    "View.java": """package android.view;
public class View {
    public int top, height, screenY; public float alpha = 1;
    public boolean attached = true, focused = true;
    public boolean hasWindowFocus() { return focused; }
    public int getTop() { return top; } public int getHeight() { return height; }
    public void getLocationOnScreen(int[] a) { a[1] = screenY; }
    public void setAlpha(float n) { alpha=n; }
    public boolean isAttachedToWindow() { return attached; }
}""",
    "MotionEvent.java": """package android.view;
public class MotionEvent {
    public static final int ACTION_CANCEL=3;
    private final int action;
    public MotionEvent(int action) { this.action=action; }
    public int getActionMasked() { return action; }
}""",
    "AbsListView.java": """package android.widget;
public class AbsListView extends android.view.View {
    public interface OnScrollListener {
        int SCROLL_STATE_IDLE=0, SCROLL_STATE_TOUCH_SCROLL=1, SCROLL_STATE_FLING=2;
        void onScrollStateChanged(AbsListView view,int state);
        void onScroll(AbsListView view,int first,int n,int total);
    }
}""",
    "ListView.java": """package android.widget;
import android.view.View; import java.util.*;
public class ListView extends AbsListView {
    public final List<View> rows = new ArrayList<>();
    public interface TouchListener { boolean onTouch(View v, android.view.MotionEvent event); }
    public OnScrollListener listener; public TouchListener touch;
    public boolean bar = true;
    public void setOnTouchListener(TouchListener t) { touch=t; }
    public void cancel() { touch.onTouch(this,new android.view.MotionEvent(3)); }
    public final List<Runnable> queue = new ArrayList<>();
    public int first, selected = -1, offset, lastDelta, moves, selects;
    public int getPaddingTop() { return 8; } public int getPaddingBottom() { return 12; }
    public int getChildCount() { return rows.size(); }
    public View getChildAt(int n) { return rows.get(n); }
    public int getFirstVisiblePosition() { return first; }
    public void setVerticalScrollBarEnabled(boolean v) { bar=v; }
    public void setOnScrollListener(OnScrollListener l) { listener=l; }
    public void setSelectionFromTop(int n, int d) { selected=n; offset=d; selects++; }
    public void smoothScrollBy(int d, int ms) { lastDelta=d; moves++; }
    public boolean post(Runnable r) { queue.add(r); return true; }
    public void dispatchScroll(int f, int... tops) {
        first=f; rows.clear();
        for (int t:tops) { View v=new View(); v.height=70; v.top=t; rows.add(v); }
        listener.onScroll(this,f,tops.length,132);
    }
    public void state(int s) { listener.onScrollStateChanged(this,s); }
    public void flush() { for(Runnable r:new ArrayList<>(queue)) r.run(); queue.clear(); }
}"""
}

PROBE = """package com.android.launcher3;
import android.view.View; import android.widget.ListView;
public class WheelProbe {
    static void check(boolean b, String why) { if(!b) throw new AssertionError(why); }
    public static void main(String[] unused) {
        OldQuickMenuWheel wheel=new OldQuickMenuWheel(4,true);
        ListView v=new ListView(); View anchor=new View();
        anchor.screenY=390; v.screenY=300; v.height=222;
        boolean[] owner={true};
        var commits=new java.util.ArrayList<Integer>();
        var snapWasScheduled=new java.util.ArrayList<Integer>();
        wheel.attach(v,anchor,()->owner[0], index -> {
            commits.add(index); snapWasScheduled.add(v.moves);
        });
        check(!v.bar && wheel.count()==132 && wheel.index(-1)==-1
                && wheel.index(132)==-1, "bounded native pool");
        v.dispatchScroll(0,8,78,148); v.flush();
        check(v.selected==67 && v.offset==82,"excluded saved slot starts on last candidate at physical edited slot");
        check(wheel.index(63)==3 && wheel.index(64)==0 && wheel.index(67)==3
                && wheel.index(68)==0,"browse backward and forward across wrap");
        v.dispatchScroll(62,20,90,160);
        check(v.rows.get(1).alpha==1 && Math.abs(v.rows.get(0).alpha-.2f)<.0001,
                "line focuses selected row, other rows fade");
        check(commits.isEmpty(),"opening and layout never select");
        v.state(2); v.dispatchScroll(93,27,97,167); v.state(0);
        check(commits.isEmpty(),"programmatic non-touch fling does not write");
        // A genuine touch reaches IDLE with the selected row still off the line.
        int before=v.moves;
        v.state(1); v.state(2); v.dispatchScroll(93,27,97,167); v.state(0);
        check(v.moves==before+1 && v.lastDelta==7,"idle chooses nearest and snaps once");
        check(commits.equals(java.util.List.of(2)) && snapWasScheduled.get(0)==v.moves,
                "offset settle submits exact candidate after requesting snap but before its completion");
        v.state(2); v.dispatchScroll(93,20,90,160); v.state(0);
        check(v.selected==66 && v.offset==82 && wheel.index(v.selected)==wheel.index(94),
                "same snapped choice recenters with no write");
        check(commits.size()==1,"programmatic completion doesn't submit twice");
        v.state(1); v.dispatchScroll(101,28,98,168); v.state(0);
        v.state(2); v.dispatchScroll(101,21,91,161); v.state(0);
        check(v.moves==before+2 && v.selected==66, "rounded scroll cannot loop");
        v.state(1); v.dispatchScroll(0,95,165); v.state(0);
        check(v.moves==before+2 && v.selected==64, "physical buffer edge recenters without repeated attempts");
        int count=commits.size();
        v.state(1); v.dispatchScroll(64,20,90,160); v.state(0);
        check(commits.size()==count,"already-aligned idle does not submit");
        v.state(1); v.dispatchScroll(64,27,97,167); v.cancel(); v.state(0);
        check(commits.size()==count,"ACTION_CANCEL before settle does not submit");
        v.state(1); v.dispatchScroll(64,28,98,168); v.focused=false; v.state(0); v.focused=true;
        check(commits.size()==count,"focus loss prevents write");
        anchor.screenY=900; v.height=200; v.dispatchScroll(65,20,90,160); v.flush();
        check(v.offset==110 && v.selected==66,"on resize keep candidate, clamp anchor above bottom padding");
        int prev=v.selects, selectedCount=commits.size(); v.height=100; v.dispatchScroll(1,25); owner[0]=false; v.flush();
        v.state(1); v.state(0);
        check(v.selects==prev && commits.size()==selectedCount,"retired owner cannot snap, reposition or submit");
        OldQuickMenuWheel empty=new OldQuickMenuWheel(0,true), single=new OldQuickMenuWheel(1,true);
        OldQuickMenuWheel keys=new OldQuickMenuWheel(4,false);
        for (OldQuickMenuWheel finite : new OldQuickMenuWheel[]{empty,single,keys}) {
            ListView list=new ListView(); finite.attach(list,anchor,()->true,index -> { throw new AssertionError("finite wheel committed"); });
            check(!finite.loops && list.bar && list.listener==null,"ordinary finite list untouched");
        }
        check(empty.index(0)==-1 && single.index(0)==0 && single.index(1)==-1
                && keys.count()==4 && keys.index(4)==-1,"finite choices do not repeat");
        OldQuickMenu.Activity<String> baidu = new OldQuickMenu.Activity<>(
                "baidu/.Browse","com.baidu.searchbox","browser");
        OldQuickMenu<String> menu = new OldQuickMenu<>(java.util.List.of(baidu));
        OldQuickMenu.Slots saved = OldQuickMenu.Slots.read(null);
        OldQuickMenu.Picker<String> offer = menu.offer(saved,menu.rows(saved).get(3));
        OldQuickMenuWheel actual = new OldQuickMenuWheel(offer.options.size(),true);
        int pos=actual.count()-1;
        OldQuickMenu.Row<String> target=offer.options.get(actual.index(pos));
        check(actual.loops && target.activity==baidu,"last physical copy resolves exact eligible app");
        OldQuickMenu.Slots changed=menu.exchange(saved,offer,target);
        check(changed!=null && menu.rows(OldQuickMenu.Slots.read(changed.encoded())).get(3).activity==baidu,
                "ordinary replacement tap survives cold reopen at selected slot");
        check(menu.exchange(changed,offer,target)==null,"already retired picker cannot write twice");
        var retained=menu.afterExchange(changed,offer);
        check(retained!=null && retained.options.equals(offer.options),"editor retains frozen choices after own save");
        check(menu.exchange(changed,retained,target)==null,"same semantic choice cannot write twice");
        var second=menu.exchange(changed,retained,retained.options.get(0));
        check(second!=null && menu.rows(OldQuickMenu.Slots.read(second.encoded())).get(3)
                .preset.id.equals("my_servant"),"second distinct settle changes same slot");
        check(menu.exchange(second,retained,target)==null,"outside save revokes the existing editor");
        check(new OldQuickMenu<String>(java.util.List.of()).exchange(saved,offer,target)==null,
                "a previously visible option that disappeared cannot be committed by a repeated row");
        ListView reopened = new ListView();
        reopened.height=222; reopened.screenY=300; anchor.screenY=390;
        class Visit {
            OldQuickMenu.Slots value=saved; OldQuickMenu.Picker<String> expected=offer;
            boolean showing=true; int writes;
            void settle(int index) {
                OldQuickMenu.Slots next=menu.exchange(value,expected,offer.options.get(index));
                if (next==null) return;
                value=next; expected=menu.afterExchange(next,expected); writes++;
            }
        }
        Visit visit=new Visit();
        actual.attach(reopened,anchor,()->visit.showing,visit::settle);
        reopened.dispatchScroll(0,8,78,148); reopened.flush();
        reopened.state(1); reopened.dispatchScroll(60,26,96,166); reopened.state(0);
        check(visit.writes==1 && visit.showing,"off-line genuine settle commits before Back without closing");
        reopened.state(2); reopened.dispatchScroll(60,20,90,160); reopened.state(0);
        check(visit.writes==1,"requested snap and recenter do not trigger a second write");
        visit.showing=false;
        reopened.state(0);
        OldQuickMenu.Slots reopenedSaved=OldQuickMenu.Slots.read(visit.value.encoded());
        check(menu.rows(reopenedSaved).get(3).activity==baidu
                && menu.rows(reopenedSaved).get(2).preset.id.equals("yunyinyue"),
                "Back closes and cold reading keeps the settled choice at only the edited slot");
        System.out.println("WheelProbe passed");
    }
}"""


class OldQuickMenuWheelTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_pool_against_android_list_callbacks(self):
        with tempfile.TemporaryDirectory() as t:
            tmp = Path(t)
            for name, source in {**STUBS, "WheelProbe.java": PROBE}.items():
                (tmp / name).write_text(source, encoding="utf-8")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", t,
                            *tmp.glob("*.java"), SRC / "OldQuickMenuWheel.java",
                            SRC / "OldQuickMenu.java", SRC / "OldQuickMenuCatalog.java"],
                           check=True, timeout=30)
            subprocess.run(["java", "-cp", t, "com.android.launcher3.WheelProbe"],
                           check=True, timeout=15)

    def test_real_picker_uses_same_mapping_for_bind_and_commit(self):
        dialog = (SRC / "HomeMenuDialog.java").read_text()
        self.assertIn("anchor.isInTouchMode() && accessibility != null && !accessibility.isEnabled()", dialog)
        self.assertIn("oldMenu.poolRows(offer.options, wheel)", dialog)
        self.assertIn("select.accept(wheel.index(position));", dialog)
        self.assertIn("exchange == picker && picker.isShowing()", dialog)
        self.assertIn("oldMenu.exchange(previous, offer.options.get(index))", dialog)
        self.assertIn("wheel.attach(optionsView, anchor, owns, select)", dialog)
        bridge = (SRC / "HomeOldQuickMenu.java").read_text()
        self.assertIn("return preview.get(wheel.index(position));", bridge)
        self.assertIn("bindLabel(view, getItem(position), readOnly, !readOnly)", bridge)
