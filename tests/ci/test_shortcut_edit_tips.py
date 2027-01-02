"""Production New-menu help transitions and local preferences with host window doubles."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree as ET

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / "app/src/main/java/com/android/launcher3"


def method(owner, signature):
    source = (SRC / (owner + ".java")).read_text()
    start = source.index("    " + signature)
    return source[start:source.index("\n    }", start) + 6]


class ShortcutEditTipsTest(unittest.TestCase):
    def test_original_labels_and_visible_edit_owner(self):
        def strings(p):
            return {el.get("name"): el.text for el in ET.parse(p).getroot().findall("string")}
        original = strings(ROOT / "archived/decoded/res/values/strings.xml")
        current = strings(ROOT / "app/src/main/res/values-zh-rCN/shortcut_pool.xml")
        self.assertEqual(original["a5m"], current["shortcut_pool_enter_hint"])
        self.assertEqual(original["a5l"].strip('"').replace(" \n", "\n"),
                         current["shortcut_pool_drag_hint"].replace(r"\n", "\n"))
        self.assertEqual(original["a5n"], current["shortcut_pool_min_item"])
        editor = (SRC / "HomeShortcutEditor.java").read_text()
        self.assertIn('hideTip.setOnClickListener(this::dismissTip)', editor)
        self.assertIn('tipRow.setVisibility(!visible.isEmpty() && prefs.needsTip(HomeMenuPreferences.Tip.ARRANGE)', editor)
        self.assertIn("transition.swap(edit, incoming, true",
                      method("HomeShortcutEditor", "private void openDraft("))
        turnover = (SRC / "ShortcutPoolTransition.java").read_text()
        self.assertIn("rest(from, View.GONE)", turnover)
        self.assertIn("arrive.addListener", turnover)

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_actual_normal_edit_and_dismiss_callbacks(self):
        store = """package android.content;
public class SharedPreferences {
    public Object bits = 8;
    public int writes;
    public int getInt(String key, int fallback) { return (Integer) bits; }
    public boolean getBoolean(String key, boolean fallback) { return fallback; }
    public SharedPreferences edit() { return this; }
    public SharedPreferences putInt(String key, int value) {
        if (!key.equals("home.menu.edit-tips.v1")) throw new AssertionError("foreign preference");
        bits=value; return this;
    }
    public SharedPreferences putBoolean(String key, boolean value) { throw new AssertionError("foreign preference"); }
    public void apply() { writes++; }
}"""
        probe = """package com.android.launcher3;
import android.content.SharedPreferences;
import android.content.Context;
import java.util.ArrayList;
import java.util.function.Function;
import java.util.function.Supplier;

enum HomeMenuVersion {
    QUICK, SHORTCUT;
    static HomeMenuVersion current=SHORTCUT;
    static HomeMenuVersion fromValue(int value) { return current; }

}

class Utilities {
    static SharedPreferences getPrefs(Context c) { return c.prefs; }
}
class DesktopSnapshot {
    static class Options {
        static final int MENU_VERSION=128, MENU_SPEED=256, MENU_LABELS=512, MENU=896;
        int value(int field,int fallback) { return fallback; }
    }
}
class DesktopStore {
    static DesktopSnapshot.Options visual(Context c,int mask) { return new DesktopSnapshot.Options(); }
    static boolean changeMenuOption(Context c,int field,int before,int value) {
        throw new AssertionError("edit tip must not write menu option");
    }
}
class EditTipsProbe {
    static void check(boolean ok, String message) { if (!ok) throw new AssertionError(message); }
    static class View {
        static final int VISIBLE=0, GONE=8;
        boolean attached=true, shown=true, focus=true;
        int visibility=VISIBLE;
        void setVisibility(int v) { visibility=v; }
        boolean isAttachedToWindow() { return attached; }
        boolean isShown() { return shown; }
        boolean hasWindowFocus() { return focus; }
    }
    static class Window {
        final View decor=new View();
        View getDecorView() { return decor; }
    }
    static class Modal {
        boolean visible, tip;
        Window owner;
        Supplier<Runnable> editorBackdrop;
        void hide() { visible=false; owner=null; editorBackdrop=null; }
        void show(Window window, boolean showTip) {
            visible=true; tip=showTip; owner=window; editorBackdrop=null;
        }
        boolean showEditor(Window window, Supplier<Runnable> backdrop) {
            if (!visible || owner != window || editorBackdrop != null) return false;
            editorBackdrop=backdrop;
            return true;
        }
    }
    static class Motion { void cancel() {} }
    static class Transit {
        boolean unsettled;
        boolean running() { return unsettled; }
    }
    static class HomeShortcutEditor {
        final EditTipsProbe panel;
        final HomeMenuPreferences prefs;
        final View tipRow=new View();
        final Transit transition=new Transit();
        Object draft, picker, settings;
        boolean closed;
        final Runnable backdrop=() -> {};
        HomeShortcutEditor(EditTipsProbe owner, Object content, Object shortcuts, Runnable returned,
                Function<Runnable,Object> configure) { panel=owner; prefs=panel.prefs; }
        void show() {}
        Runnable captureBackdrop() { return backdrop; }
        EDIT_ACTIVE
        EDIT_DISMISS
    }
    private final HomeMenuPreferences prefs;
    private final Window window=new Window();
    private final Modal newModal=new Modal();
    private final Motion tiles=new Motion(), motion=new Motion();
    private final View normal=new View();
    private final ArrayList<Object> pinned=new ArrayList<>();
    private HomeShortcutEditor editor;
    private HomeMenuVersion version=HomeMenuVersion.SHORTCUT;
    private final Object content=new Object(), shortcuts=new Object();
    private boolean closing, showing=true;
    EditTipsProbe(SharedPreferences store) { prefs=new HomeMenuPreferences(new Context(store)); }
    void leaveEditor() { editor.closed=true; editor=null; }
    Object openEditorSettings(Runnable ignored) { return null; }
    boolean isShowing() { return showing; }
    Window getWindow() { return window; }
    void stopWaitingForLayout() {}
    MENU_SYNC
    MENU_ENTER
    public static void main(String[] args) {
        SharedPreferences store=new SharedPreferences();
        EditTipsProbe menu=new EditTipsProbe(store);
        menu.syncNewModal();
        check(!menu.newModal.tip, "no tile to long-press on empty board");
        menu.pinned.add("local"); menu.syncNewModal();
        check(menu.newModal.tip && store.writes==0, "browsing retired a hint");
        menu.window.decor.focus=false;
        check(!menu.openEditor() && store.writes==0, "covered entry retired a hint");
        menu.window.decor.focus=true;
        check(menu.openEditor() && menu.openEditor() && (int)store.bits==9 && store.writes==1,
                "editor entry did not retire just bit 1 once");
        HomeShortcutEditor edit=menu.editor;
        Supplier<Runnable> backdrop=menu.newModal.editorBackdrop;
        check(backdrop!=null && backdrop.get()==edit.backdrop, "edit backdrop lost its owner");
        View source=new View();
        edit.draft="choice"; edit.dismissTip(source); edit.draft=null;
        edit.settings="child"; edit.dismissTip(source); edit.settings=null;
        edit.transition.unsettled=true; edit.dismissTip(source); edit.transition.unsettled=false;
        source.focus=false; edit.dismissTip(source); source.focus=true;
        source.attached=false; edit.dismissTip(source); source.attached=true;
        check(store.writes==1 && edit.tipRow.visibility==View.VISIBLE, "foreign owner dismissed edit hint");
        menu.leaveEditor();
        check(backdrop.get()==null, "retired editor still accepted backdrop input");
        edit.dismissTip(source); menu.syncNewModal();
        check(!menu.newModal.tip && store.writes==1, "old edit wrote or first-use hint returned");
        EditTipsProbe cold=new EditTipsProbe(store); cold.pinned.add("local");
        cold.syncNewModal(); cold.openEditor();
        check(!cold.newModal.tip && cold.prefs.needsTip(HomeMenuPreferences.Tip.ARRANGE), "edit tip not independent");
        cold.editor.dismissTip(source); cold.editor.dismissTip(source);
        check((int)store.bits==11 && store.writes==2 && cold.editor.tipRow.visibility==View.GONE,
                "explicit dismissal did not preserve the other flags");
        EditTipsProbe again=new EditTipsProbe(store);
        check(!again.prefs.needsTip(HomeMenuPreferences.Tip.ARRANGE), "dismissed editor tip returned on reopen");
        HomeMenuVersion.current=HomeMenuVersion.QUICK; store.bits=0; again.version=HomeMenuVersion.QUICK;
        again.syncNewModal(); again.prefs.retireTip(HomeMenuPreferences.Tip.ARRANGE);
        check(!again.newModal.visible && !again.openEditor() && store.writes==2, "Old mode wrote");
        HomeMenuVersion.current=HomeMenuVersion.SHORTCUT; store.bits="bad";
        check(again.prefs.needsTip(HomeMenuPreferences.Tip.ENTER_EDIT) && store.writes==2, "malformed read wrote");
        again.prefs.retireTip(HomeMenuPreferences.Tip.ARRANGE);
        check((int)store.bits==2 && store.writes==3, "explicit dismissal did not repair its private flags");
    }
}"""
        for marker, owner, signature in [
                ("MENU_SYNC", "HomeMenuDialog", "private void syncNewModal()"),
                ("MENU_ENTER", "HomeMenuDialog", "private boolean openEditor()"),
                ("EDIT_ACTIVE", "HomeShortcutEditor", "private boolean active()"),
                ("EDIT_DISMISS", "HomeShortcutEditor", "private void dismissTip(View source)")]:
            probe = probe.replace(marker, method(owner, signature))
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / "SharedPreferences.java").write_text(store)
            (root / "EditTipsProbe.java").write_text(probe)
            (root / "Context.java").write_text("""package android.content;
public class Context {
    public final SharedPreferences prefs;
    public Context(SharedPreferences prefs) { this.prefs=prefs; }
}""")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", tmp,
                            SRC / "HomeMenuPreferences.java", root / "SharedPreferences.java", root / "Context.java",
                            root / "EditTipsProbe.java"], check=True, timeout=30)
            subprocess.run(["java", "-cp", tmp, "com.android.launcher3.EditTipsProbe"], check=True, timeout=20)
