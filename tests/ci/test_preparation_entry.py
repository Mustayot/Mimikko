"""Exercise FirstRun's exact preparation transition against view doubles."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET

JAVA = Path(__file__).resolve().parents[2] / "app/src/main/java/org/mimikko/launcher"
HARNESS = """
package org.mimikko.launcher;

final class PreparationEntryProbe {
    final Pager pager = new Pager();
    final Dialog dialog = new Dialog();
    final Callbacks callbacks = new Callbacks();
    final Profile profile = new Profile();
    final Source source = new Source();
    final GuideClickGate.Pager navigationTiming = new GuideClickGate.Pager();
    Preparation attempt;
    int label, renders;
    boolean renderedRecheck;

    static final int WRAP_CONTENT = -2;
    static final class Pager {
        int children;
        int getChildCount() { return children; }
    }
    static final class Context { }
    static final class Dialog {
        Context getContext() { return new Context(); }
    }
    static final class LinearLayout {
        int title;
        void addView(int value, int w, int h) { title = value; }
    }
    static final class GuideForm {
        static int title(Context context, int text) { return text; }
    }
    static final class R {
        static final class string { static final int guide_check = 7; }
    }
    static final class Callbacks {
        Runnable pending;
        void postDelayed(Runnable task, long delay) {
            check(delay == 200, "changed reveal delay");
            pending = task;
        }
    }
    static final class Profile {
        void recordPackage() { throw new AssertionError("unexpected write"); }
    }
    static final class Source implements Preparation.Source {
        @Override public boolean verified() { return false; }
        @Override public void prepare(Preparation owner) { }
        @Override public void load(Preparation owner) { throw new AssertionError("unexpected load"); }
    }
    void closeSky() { }
    LinearLayout column(Context context) { return new LinearLayout(); }
    void display(LinearLayout page, int direction) {
        check(direction == 0, "unexpected transition");
        pager.children = 1;
        label = page.title;
    }
    void showPreparation(boolean recheck) {
        renders++;
        renderedRecheck = recheck;
    }

$METHOD

    static void check(boolean ok, String message) {
        if (!ok) throw new AssertionError(message);
    }
    public static void main(String[] args) {
        PreparationEntryProbe cold = new PreparationEntryProbe();
        cold.prepare();
        check(cold.pager.children == 1 && cold.label == R.string.guide_check,
                "cold entry blank instead of availability");
        check(cold.renders == 0, "premature loading");
        cold.attempt.unavailable();
        cold.callbacks.pending.run();
        check(cold.renders == 1 && cold.attempt.state() == Preparation.State.UNAVAILABLE,
                "missing input showed loading");
        cold.callbacks.pending = null;
        cold.prepare();
        check(cold.callbacks.pending == null, "retry showed fictional unpacking");
        cold.attempt.unavailable();
        check(cold.renderedRecheck, "retry discarded current panel");

        PreparationEntryProbe guide = new PreparationEntryProbe();
        guide.pager.children = 1;
        guide.label = 123;
        GuideClickGate.Pager.Binding old = guide.navigationTiming.show(GuidePresenter.Page.CONFIRM);
        check(old.accept(false, 0), "first guide click did not open the window");
        guide.prepare();
        check(!old.accept(true, 1), "preparation did not revoke the outgoing guide callback");
        GuideClickGate.Pager.Binding fresh = guide.navigationTiming.show(GuidePresenter.Page.CONFIRM);
        check(fresh.accept(false, 1), "preparation did not retire the old timing window");
        check(guide.label == 123 && guide.renders == 0, "replaced existing guide too early");
        guide.callbacks.pending.run();
        check(guide.renders == 1 && guide.attempt.state() == Preparation.State.PREPARING,
                "delayed progress not shown");
    }
}
"""


PANEL_PROBE = """
package org.mimikko.launcher;

final class PreparationPanelProbe {
    static class View {
        static final int VISIBLE = 0, GONE = 8;
        int visibility = GONE;
        boolean focused;
        void setVisibility(int value) { visibility = value; if (value == GONE) focused = false; }
        int getVisibility() { return visibility; }
        boolean visible() { return visibility == VISIBLE; }
    }
    static class Button extends View {
        java.util.function.Consumer<View> click;
        void setOnClickListener(java.util.function.Consumer<View> listener) { click = listener; }
    }
    static class ProgressBar {
        boolean indeterminate;
        int value;
        void setIndeterminate(boolean flag) { indeterminate = flag; }
        void setProgress(int percent) { value = percent; }
    }
    static class TextView extends View {
        int label;
        void setText(int text) { label = text; }
    }
    static class R { static class string { static int guide_missing = 1, guide_interrupted = 2; } }
    static class Toast {
        static int LENGTH_LONG = 1, shown;
        static Toast makeText(Object home, int label, int duration) { return new Toast(); }
        void show() { shown++; }
    }
    static class Dialog { Object getContext() { return this; } }
    final Dialog dialog = new Dialog();
    Object next, home;
    int displays;
    Preparation attempt, clicked;
    PreparationPanel preparationPanel;

    final class PreparationPanel {
        final View page = new View(), progress = new View();
        final ProgressBar bar = new ProgressBar();
        final TextView notice = new TextView();
        final Button retry = new Button(), enter = new Button();
        PreparationPanel(Object context) {}
$BINDING
    }
    void display(View page, int direction) { displays++; }
    void preparationAction(Preparation owner) { clicked = owner; }
    void start(boolean recheck) {
        if (attempt != null) attempt.detach();
        attempt = new Preparation(Preparation.MISSING, () -> { throw new AssertionError(); },
                () -> showPreparation(recheck));
    }
$SHOW
    static void check(boolean ok) { if (!ok) throw new AssertionError(); }
    void run() {
        start(false);
        attempt.unavailable();
        PreparationPanel panel = preparationPanel;
        check(panel.retry.visible() && !panel.progress.visible() && !panel.enter.visible());
        check(panel.notice.visible() && panel.notice.label == R.string.guide_missing);
        panel.retry.focused = true;
        start(true);
        attempt.unavailable();
        check(panel.retry.focused && Toast.shown == 1);
        panel.retry.click.accept(panel.retry);
        check(clicked == attempt);

        start(true);
        attempt.begin();
        check(panel.bar.indeterminate && panel.progress.visible() && !panel.notice.visible());
        check(!panel.retry.visible() && panel.retry.click == null);
        Preparation stale = attempt;
        for (int i = 0; i <= 3; i++) {
            attempt.progress(i, 3);
            check(!panel.bar.indeterminate && panel.bar.value == i * 100 / 3);
            check(panel.progress.visible() && !panel.enter.visible());
        }
        attempt.cancel();
        check(panel.retry.visible() && panel.notice.label == R.string.guide_interrupted);
        start(false);
        attempt.begin();
        stale.unavailable();
        check(!panel.retry.visible() && panel.progress.visible());
        attempt.unavailable();
        check(panel.retry.visible() && !panel.progress.visible() && !panel.enter.visible());
        check(displays == 1 && panel == preparationPanel);
    }
    public static void main(String[] args) { new PreparationPanelProbe().run(); }
}
"""


SURFACE_PROBE = """
import java.util.ArrayList;
import java.util.List;

final class GuideSurfaceProbe {
    static final int MATCH_PARENT = -1;
    static class View {
        Object getContext() { return this; }
    }
    static final class LinearLayout extends View { }
    static final class FrameLayout extends View {
        final List<View> children = new ArrayList<>();
        FrameLayout(Object context) { }
        void addView(View child, int w, int h) { children.add(child); }
    }
    static final class GuidePresenter {
        enum Entry { GUIDE, PREPARE }
    }
    static final class GuideSky {
        GuideSky(FrameLayout parent) { parent.addView(new View(), MATCH_PARENT, MATCH_PARENT); }
    }
    private GuideSky sky;

$SURFACE

    static void check(boolean pass, String note) {
        if (!pass) throw new AssertionError(note);
    }

    public static void main(String[] args) {
        for (GuidePresenter.Entry entry : GuidePresenter.Entry.values()) {
            GuideSurfaceProbe owner = new GuideSurfaceProbe();
            LinearLayout root = new LinearLayout();
            check(owner.dialogSurface(root, false, entry) == root && owner.sky == null,
                    "ordinary entry must keep the existing root and never stage sky");
            FrameLayout art = (FrameLayout) owner.dialogSurface(root, true, entry);
            boolean guide = entry == GuidePresenter.Entry.GUIDE;
            check((owner.sky != null) == guide && art.children.size() == (guide ? 2 : 1),
                    "isolated Classic sky not scoped to guide entry");
            check(art.children.get(art.children.size() - 1) == root,
                    "the navigation layer must remain above the scene");
        }
    }
}
"""


@unittest.skipUnless(shutil.which("javac") and shutil.which("java"), "JDK required")
class PreparationEntryTest(unittest.TestCase):
    def test_cold_entry_and_existing_panel_before_delayed_progress(self):
        first_run = (JAVA / "FirstRun.java").read_text(encoding="utf-8")
        start = first_run.index("    private void prepare() {")
        end = first_run.index("\n    }", start) + len("\n    }")
        with tempfile.TemporaryDirectory() as temp:
            probe = Path(temp) / "PreparationEntryProbe.java"
            probe.write_text(HARNESS.replace("$METHOD", first_run[start:end]), encoding="utf-8")
            sources = ("Preparation.java", "GuideClickGate.java", "GuidePresenter.java")
            subprocess.run(["javac", "-d", temp, *(str(JAVA / name) for name in sources),
                            str(probe)], check=True)
            subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.PreparationEntryProbe"],
                           check=True)

    def test_single_presentation_across_progress_and_retries(self):
        first_run = (JAVA / "FirstRun.java").read_text(encoding="utf-8")
        start = first_run.index("    private void showPreparation(")
        end = first_run.index("\n    }", start) + len("\n    }")
        bind = first_run.index("        void bind(Preparation owner)")
        stop = first_run.index("        private Button action(", bind)
        source = PANEL_PROBE.replace("$SHOW", first_run[start:end]).replace("$BINDING", first_run[bind:stop])
        with tempfile.TemporaryDirectory() as temp:
            probe = Path(temp) / "PreparationPanelProbe.java"
            probe.write_text(source, encoding="utf-8")
            subprocess.run(["javac", "-d", temp, JAVA / "Preparation.java", probe], check=True)
            subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.PreparationPanelProbe"], check=True)

    def test_default_actions_hidden_until_owner_binds(self):
        layout = ET.parse(JAVA.parents[3] / "res/layout/preparation_panel.xml")
        android = "{http://schemas.android.com/apk/res/android}"
        by_id = {node.get(android + "id"): node for node in layout.iter()}
        for name in ("enter", "retry", "notice", "progress"):
            self.assertEqual(by_id["@+id/preparation_" + name].get(android + "visibility"), "gone")
        self.assertEqual(by_id["@+id/preparation_bar"].get(android + "max"), "100")

    def test_ordinary_content_root_and_classic_layer_order(self):
        first_run = (JAVA / "FirstRun.java").read_text(encoding="utf-8")
        self.assertIn("dialog.setContentView(dialogSurface(root, original, entry));", first_run)
        start = first_run.index("    private View dialogSurface(")
        end = first_run.index("\n    }", start) + len("\n    }")
        with tempfile.TemporaryDirectory() as temp:
            probe = Path(temp) / "GuideSurfaceProbe.java"
            probe.write_text(SURFACE_PROBE.replace("$SURFACE", first_run[start:end]), encoding="utf-8")
            result = subprocess.run(["java", str(probe)], capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stderr)
