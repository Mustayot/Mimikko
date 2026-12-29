"""Exercise FirstRun's exact preparation transition against view doubles."""
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET

JAVA = Path(__file__).resolve().parents[2] / "app/src/main/java/org/mimikko/launcher"
COMPILER = [shutil.which("javac")] if shutil.which("javac") else [
    "java", "-m", "jdk.compiler/com.sun.tools.javac.Main"]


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
    PreparationPanel preparationPanel;
    Object next;
    int label, renders, layouts, viewportClears;
    boolean renderedRecheck;

    static final int WRAP_CONTENT = -2;
    static final class Pager {
        int children;
        int getChildCount() { return children; }
    }
    final class PreparationPanel {
        final LinearLayout page = new LinearLayout();
        PreparationPanel(Context context) { }
        void checking() { page.title = R.string.guide_check; }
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
    Dialog coldPreparationOwner;
    static final class Profile {
        void recordPackage() { throw new AssertionError("unexpected write"); }
    }
    final class Source implements Preparation.Source {
        @Override public boolean verified() { return false; }
        @Override public void prepare(Preparation owner) {
            check(preparationPanel != null && pager.children == 1,
                    "M144 panel was not mounted before asking the source");
        }
        @Override public void load(Preparation owner) { throw new AssertionError("unexpected load"); }
    }
    void closeSky() { }
    void clearViewport() { viewportClears++; }
    LinearLayout column(Context context) { return new LinearLayout(); }
    void display(LinearLayout page, int direction) {
        check(direction == 0, "unexpected transition");
        pager.children = 1;
        layouts++;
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
        check(cold.renders == 0 && cold.layouts == 1, "premature loading or duplicate mount");
        PreparationPanel coldPanel = cold.preparationPanel;
        cold.attempt.unavailable();
        cold.callbacks.pending.run();
        check(cold.renders == 1 && cold.attempt.state() == Preparation.State.UNAVAILABLE,
                "missing input showed loading");
        cold.callbacks.pending = null;
        cold.prepare();
        check(cold.callbacks.pending == null, "retry showed fictional unpacking");
        cold.attempt.unavailable();
        check(cold.renderedRecheck && cold.layouts == 1 && coldPanel == cold.preparationPanel,
                "retry discarded current panel");

        PreparationEntryProbe guide = new PreparationEntryProbe();
        guide.pager.children = 1;
        guide.label = 123;
        GuideClickGate.Pager.Binding old = guide.navigationTiming.show(GuidePresenter.Page.CONFIRM);
        check(old.accept(false, 0), "first guide click did not open the window");
        guide.prepare();
        check(!old.accept(true, 1), "preparation did not revoke the outgoing guide callback");
        GuideClickGate.Pager.Binding fresh = guide.navigationTiming.show(GuidePresenter.Page.CONFIRM);
        check(fresh.accept(false, 1), "preparation did not retire the old timing window");
        check(guide.viewportClears == 1, "preparation did not retire the outgoing viewport");
        check(guide.label == R.string.guide_check && guide.renders == 0 && guide.layouts == 1,
                "after-form transition left the outgoing guide instead of the checking panel");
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
        boolean isAttachedToWindow() { return true; }
        boolean isShown() { return visible(); }
        boolean hasWindowFocus() { return focused; }
    }
    static class Button extends View {
        java.util.function.Consumer<View> click;
        boolean queued;
        void setPressed(boolean pressed) { }
        void setOnClickListener(java.util.function.Consumer<View> listener) { click = listener; }
        void cancelPendingInputEvents() { queued = false; }
        void dispatchQueued() { if (queued && click != null) { queued = false; click.accept(this); } }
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
    static class R { static class string { static int guide_missing = 1, guide_interrupted = 2, guide_check = 3; } }
    static class Toast {
        static int LENGTH_LONG = 1, shown;
        static Toast makeText(Object home, int label, int duration) { return new Toast(); }
        void show() { shown++; }
    }
    static class Dialog { Object getContext() { return this; } boolean isShowing() { return true; } }
    static class Home { boolean isFinishing() { return false; } boolean isDestroyed() { return false; } }
    final Dialog dialog = new Dialog();
    final Home home = new Home();
    final Preparation.Source source = Preparation.MISSING;
    static class Profile {
        GuidePresenter.Entry entry(java.util.function.BooleanSupplier verified) { return GuidePresenter.Entry.PREPARE; }
    }
    final Profile profile = new Profile();
    final View pager = new View();
    Dialog coldPreparationOwner;
    boolean coldPreparationFocused, resumed;
    Object next;
    void dispose() { throw new AssertionError("ordinary card probe must never reach Home"); }
    int displays;
    Preparation attempt, clicked;
    PreparationPanel preparationPanel;

    final class PreparationPanel {
        final View page = new View(), progress = new View();
        final ProgressBar bar = new ProgressBar();
        final TextView notice = new TextView(), checking = new TextView();
        final Button retry = new Button(), enter = new Button();
        final Button offline = new Button();
        boolean localGeometry;
        Preparation retryOwner, enterOwner;
        PreparationPanel(Object context) {}
$BINDING
    }
    void display(View page, int direction) { displays++; }
    void preparationAction(Preparation owner, View view) { clicked = owner; }
    void start(boolean recheck) {
        if (attempt != null) attempt.detach();
        attempt = new Preparation(Preparation.MISSING, () -> { throw new AssertionError(); },
                () -> showPreparation(recheck));
        if (preparationPanel == null) {
            preparationPanel = new PreparationPanel(dialog.getContext());
            preparationPanel.checking();
            display(preparationPanel.page, 0);
        } else if (!recheck) preparationPanel.checking();
    }
$SHOW
    static void check(boolean ok) { if (!ok) throw new AssertionError(); }
    void run() {
        start(false);
        check(preparationPanel.checking.visible() && !preparationPanel.progress.visible());
        attempt.unavailable();
        PreparationPanel panel = preparationPanel;
        check(panel.retry.visible() && !panel.progress.visible() && !panel.enter.visible()
                && !panel.checking.visible());
        check(panel.notice.visible() && panel.notice.label == R.string.guide_missing);
        panel.retry.focused = true;
        panel.retry.queued = true;
        start(true);
        attempt.unavailable();
        check(panel.retry.focused && Toast.shown == 1);
        panel.retry.dispatchQueued();
        check(clicked == null);  // Already queued input is not owned by the new attempt.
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
        panel.localGeometry = true;
        start(false);
        check(!panel.offline.visible());
        attempt.unavailable();
        check(panel.offline.visible() && !panel.retry.visible() && !panel.enter.visible());
        check(!panel.notice.visible() && !panel.progress.visible() && panel.enter.click == null);
        check(attempt.state() == Preparation.State.UNAVAILABLE);
    }
    public static void main(String[] args) { new PreparationPanelProbe().run(); }
}
"""


ACTION_PROBE = """
package org.mimikko.launcher;

final class PreparationActionProbe {
    Preparation attempt;
    final Profile profile = new Profile();
    final Source source = new Source();
    boolean pending, resumed = true, coldPreparationFocused;
    Dialog coldPreparationOwner;
    final View control = new View();
    final Dialog dialog = new Dialog();
    final Home home = new Home();
    int prepares, releases;

    static final class Dialog { boolean isShowing() { return true; } }
    static final class Home {
        boolean finishing, destroyed;
        boolean isFinishing() { return finishing; }
        boolean isDestroyed() { return destroyed; }
    }
    static final class View {
        boolean attached = true, enabled = true, shown = true, focused = true;
        boolean isAttachedToWindow() { return attached; }
        boolean isEnabled() { return enabled; }
        boolean isShown() { return shown; }
        boolean hasWindowFocus() { return focused; }
    }

    static final class Profile {
        GuidePresenter.Entry entry(java.util.function.BooleanSupplier verified) {
            return verified.getAsBoolean() ? GuidePresenter.Entry.HOME : GuidePresenter.Entry.PREPARE;
        }
    }
    static final class Source implements Preparation.Source {
        boolean ready;
        @Override public boolean verified() { return ready; }
        @Override public void prepare(Preparation owner) { owner.unavailable(); }
        @Override public void load(Preparation owner) { owner.loaded(); }
    }

    boolean busy() { return pending; }
    void prepare() { prepares++; }
    void dispose() { releases++; }

$ACTION

    static void check(boolean pass, String message) {
        if (!pass) throw new AssertionError(message);
    }
    void run() {
        Preparation stale = new Preparation(source, () -> {}, () -> {});
        stale.unavailable();
        attempt = new Preparation(source, () -> {}, () -> {});
        preparationAction(stale, control);
        preparationAction(attempt, control);
        check(prepares == 0 && releases == 0, "stale Retry or premature Enter accepted");
        attempt.unavailable();
        pending = true;
        preparationAction(attempt, control);
        pending = false;
        check(prepares == 0, "busy Retry accepted");
        resumed = false; preparationAction(attempt, control); resumed = true;
        control.focused = false; preparationAction(attempt, control); control.focused = true;
        control.enabled = false; preparationAction(attempt, control); control.enabled = true;
        control.attached = false; preparationAction(attempt, control); control.attached = true;
        control.shown = false; preparationAction(attempt, control); control.shown = true;
        home.finishing = true; preparationAction(attempt, control); home.finishing = false;
        check(prepares == 0, "inactive, covered or disabled Retry restarted a reader");
        preparationAction(attempt, control);
        check(prepares == 1 && releases == 0, "current owned Retry did not start");

        source.ready = true;
        attempt = new Preparation(source, () -> {}, () -> {});
        attempt.filesComplete();
        check(attempt.state() == Preparation.State.READY, "test failed to reach readiness");
        control.focused = false;
        preparationAction(attempt, control);
        check(releases == 0, "unfocused Enter dismissed M144");
        control.focused = true;
        source.ready = false;
        preparationAction(attempt, control);
        check(prepares == 2 && releases == 0, "obsolete Ready bypassed source recheck");
        source.ready = true;
        preparationAction(attempt, control);
        check(releases == 1, "verified current Enter did not return Home");
    }
    public static void main(String[] args) { new PreparationActionProbe().run(); }
}
"""


SURFACE_PROBE = """
import java.util.ArrayList;
import java.util.List;

final class GuideSurfaceProbe {
    static final class Color { static final int BLACK = 0xff000000; }
    static final int MATCH_PARENT = -1;
    static class View {
        Object getContext() { return this; }
    }
    static final class LinearLayout extends View { }
    static final class FrameLayout extends View {
        final List<View> children = new ArrayList<>();
        int background;
        FrameLayout(Object context) { }
        void setBackgroundColor(int color) { background = color; }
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
            FrameLayout content = (FrameLayout) owner.dialogSurface(root, true, entry);
            check(content.children.size() == 1, "one content surface");
            FrameLayout art = (FrameLayout) content.children.get(0);
            boolean guide = entry == GuidePresenter.Entry.GUIDE;
            check(art.background == (guide ? Color.BLACK : 0), "only Guide uses the black underlay");
            check((owner.sky != null) == guide && art.children.size() == (guide ? 2 : 1),
                    "isolated Classic sky not scoped to guide entry");
            check(art.children.get(art.children.size() - 1) == root,
                    "the navigation layer must remain above the scene");
        }
    }
}
"""


@unittest.skipUnless(shutil.which("java"), "Java compiler and runtime required")
class PreparationEntryTest(unittest.TestCase):
    def test_terminal_guide_handoff_waits_for_resumed_home(self):
        first_run = (JAVA / "FirstRun.java").read_text(encoding="utf-8")
        self.assertIn("if (a == home) pause();", first_run)
        self.assertIn("registerActivityLifecycleCallbacks(ownerLifecycle);", first_run)
        root = Path(__file__).resolve().parents[2]
        probe = (root / "tests/analysis/GuideHandoffProbe.java.in").read_text(encoding="utf-8")
        methods = []
        for method in ("private void commitBirthdayInput()", "public void saveState(Bundle out)", "public void resume()", "private void pause()", "public void dispose()",
                       "private void finish()", "private void handoffGuide()", "private void retryGuideSave()",
                       "private void retireGuideSaveRetry()", "private void retireColdPreparation()",
                       "public void retireHomeRoleReminder()"):
            start = first_run.index("    " + method)
            end = first_run.index("\n    }", start) + len("\n    }")
            methods.append(first_run[start:end])
        with tempfile.TemporaryDirectory() as temp:
            fixture = Path(temp) / "GuideHandoffProbe.java"
            fixture.write_text(probe.replace("// FIRST_RUN_METHODS", "\n".join(methods)),
                               encoding="utf-8")
            sources = ("GuidePresenter.java", "GuideClickGate.java", "Preparation.java")
            subprocess.run(COMPILER + ["-d", temp, *(str(JAVA / name) for name in sources),
                                       str(fixture)], check=True)
            result = subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.GuideHandoffProbe"],
                                    capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertIn("first-run foreground handoff controls passed", result.stdout)

    def test_cold_entry_and_existing_panel_before_delayed_progress(self):
        first_run = (JAVA / "FirstRun.java").read_text(encoding="utf-8")
        start = first_run.index("    private void prepare() {")
        end = first_run.index("\n    }", start) + len("\n    }")
        with tempfile.TemporaryDirectory() as temp:
            probe = Path(temp) / "PreparationEntryProbe.java"
            probe.write_text(HARNESS.replace("$METHOD", first_run[start:end]), encoding="utf-8")
            sources = ("Preparation.java", "GuideClickGate.java", "GuidePresenter.java")
            subprocess.run(COMPILER + ["-d", temp, *(str(JAVA / name) for name in sources),
                            str(probe)], check=True)
            subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.PreparationEntryProbe"],
                           check=True)

    def test_single_presentation_across_progress_and_retries(self):
        first_run = (JAVA / "FirstRun.java").read_text(encoding="utf-8")
        start = first_run.index("    private void showPreparation(")
        end = first_run.index("    // M144 Qz/ZQ bind one pager.", start)
        bind = first_run.index("        void checking()")
        stop = first_run.index("        private Button action(", bind)
        source = PANEL_PROBE.replace("$SHOW", first_run[start:end]).replace("$BINDING", first_run[bind:stop])
        with tempfile.TemporaryDirectory() as temp:
            probe = Path(temp) / "PreparationPanelProbe.java"
            probe.write_text(source, encoding="utf-8")
            subprocess.run(COMPILER + ["-d", temp, JAVA / "Preparation.java", JAVA / "GuidePresenter.java", probe],
                           check=True)
            subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.PreparationPanelProbe"], check=True)

    def test_retired_or_unverified_completion_never_enters_home(self):
        first_run = (JAVA / "FirstRun.java").read_text(encoding="utf-8")
        start = first_run.index("    private void preparationAction(")
        end = first_run.index("\n    }", start) + len("\n    }")
        guard = first_run.index("    private boolean ownsGuideControl(")
        guard_end = first_run.index("\n    }", guard) + len("\n    }")
        retire = first_run.index("    private void retireColdPreparation(")
        retire_end = first_run.index("\n    }", retire) + len("\n    }")
        with tempfile.TemporaryDirectory() as temp:
            probe = Path(temp) / "PreparationActionProbe.java"
            probe.write_text(ACTION_PROBE.replace("$ACTION", "\n".join((
                first_run[start:end], first_run[guard:guard_end], first_run[retire:retire_end],
            ))), encoding="utf-8")
            sources = ("Preparation.java", "GuidePresenter.java")
            subprocess.run(COMPILER + ["-d", temp, *(str(JAVA / name) for name in sources),
                                       str(probe)], check=True)
            subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.PreparationActionProbe"],
                           check=True)

    def test_default_actions_hidden_until_owner_binds(self):
        layout = ET.parse(JAVA.parents[3] / "res/layout/preparation_panel.xml")
        android = "{http://schemas.android.com/apk/res/android}"
        by_id = {node.get(android + "id"): node for node in layout.iter()}
        for name in ("checking", "enter", "retry", "notice", "progress"):
            self.assertEqual(by_id["@+id/preparation_" + name].get(android + "visibility"), "gone")
        self.assertEqual(by_id["@+id/preparation_bar"].get(android + "max"), "100")

    def test_ordinary_content_root_and_classic_layer_order(self):
        first_run = (JAVA / "FirstRun.java").read_text(encoding="utf-8")
        self.assertIn("root.addView(dialogSurface(pager, original, entry),", first_run)
        start = first_run.index("    private View dialogSurface(")
        end = first_run.index("\n    }", start) + len("\n    }")
        with tempfile.TemporaryDirectory() as temp:
            probe = Path(temp) / "GuideSurfaceProbe.java"
            probe.write_text(SURFACE_PROBE.replace("$SURFACE", first_run[start:end]), encoding="utf-8")
            result = subprocess.run(["java", str(probe)], capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stderr)
