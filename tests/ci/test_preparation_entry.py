"""Exercise FirstRun's exact preparation transition against view doubles."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest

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
