
"""M160 connected panel, real snapshot narrowing, and exact owners (no device)."""
import importlib.util
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest
from xml.etree import ElementTree

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"
SPEC = importlib.util.spec_from_file_location("java_recovery", ROOT / "tools/analysis/java-recovery.py")
recovery = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(recovery)

DOUBLES = {
    "Activity.java": """package android.app;
        public class Activity {
            public String getText(int label) { return String.valueOf(label); }
            public String getString(int label, Object... args) { return getText(label); }
            public boolean isFinishing() { return false; }
            public boolean isDestroyed() { return false; }
            public Activity getResources() { return this; }
            public Activity getDisplayMetrics() { return this; }
            public final float density = 1.0f;
        }""",
    "View.java": """package android.view;
        public class View {
            public interface Tap { void click(View v); }
            protected Tap tap;
            public boolean enabled = true;
            public static final int GONE = 8, VISIBLE = 0;
            public void setVisibility(int value) {}
            public void setLayoutParams(Object value) {}
            public static final int ACCESSIBILITY_LIVE_REGION_POLITE = 1;
            public boolean isAttachedToWindow() { return true; }
            public boolean isShown() { return true; }
            public boolean hasWindowFocus() { return true; }
            public void setAccessibilityLiveRegion(int value) {}
            public void setOnClickListener(Tap value) { tap = value; }
            public void setEnabled(boolean value) { enabled = value; }
            public void click() { if (enabled && tap != null) tap.click(this); }
            public void forceListener() { if (tap != null) tap.click(this); }
        }""",
    "TextView.java": """package android.widget;
        import android.app.Activity;
        import android.view.View;
        public class TextView extends View {
            private final Activity activity;
            public String text;
            public TextView(Activity activity) { this.activity = activity; }
            public void setText(int label) { setText(activity.getText(label)); }
            public void setText(CharSequence value) { text = value.toString(); }
        }""",
    "Button.java": """package android.widget;
        public class Button extends TextView {
            public Button(android.app.Activity activity) { super(activity); }
        }""",
    "CheckBox.java": """package android.widget;
        public class CheckBox extends Button {
            public interface Changed { void change(CheckBox v, boolean checked); }
            public boolean checked;
            private Changed changed;
            public CheckBox(android.app.Activity activity) { super(activity); }
            public void setChecked(boolean value) { checked = value; }
            public void setOnCheckedChangeListener(Changed value) { changed = value; }
            @Override public void click() {
                if (enabled && changed != null) changed.change(this, checked = !checked);
            }
        }""",
    "Gravity.java": """package android.view;
        public final class Gravity { public static final int TOP = 48, CENTER = 17, END = 8388613; }
    """,
    "ScrollView.java": """package android.widget;
        public class ScrollView extends android.view.View {
            public Object child;
            private int y;
            public ScrollView(android.app.Activity activity) {}
            public void setFillViewport(boolean value) {}
            public void addView(Object value) { child = value; }
            public int getScrollY() { return y; }
            public void scrollTo(int x, int y) { this.y = y; }
        }""",
    "LinearLayout.java": """package android.widget;
        import java.util.ArrayList;
        import java.util.List;
        public class LinearLayout extends android.view.View {
            public static final int VERTICAL = 1, HORIZONTAL = 0;
            public static final class LayoutParams {
                public static final int MATCH_PARENT = -1, WRAP_CONTENT = -2;
                public LayoutParams(int w, int h) {}
                public LayoutParams(int w, int h, float weight) {}
            }
            public final List<Object> children = new ArrayList<>();
            public int gravity;
            public LinearLayout(android.app.Activity activity) {}
            public void setOrientation(int value) {}
            public void setGravity(int value) { gravity = value; }
            public void setPadding(int a, int b, int c, int d) {}
            public void removeAllViews() { children.clear(); }
            public void addView(Object child) { children.add(child); }
            public void addView(Object child, LayoutParams p) { addView(child); }
            public int getChildCount() { return children.size(); }
            public android.view.View getChildAt(int index) { return (android.view.View) children.get(index); }
        }""",
    "ProgressBar.java": """package android.widget;
        public class ProgressBar {
            public ProgressBar(android.app.Activity activity) {}
            public void setIndeterminate(boolean value) {}
        }""",
    "R.java": """package android;
        public class R { public static class string { public static final int ok=-1, cancel=-2; } }
    """,
    "WorkspaceScrollSettings.java": "package com.android.launcher3; final class WorkspaceScrollSettings { static int effectLabel(int id) { return 600+id; } }",
    "DesktopTools.java": """package com.android.launcher3;
        final class DesktopTools { static final int[] SNAPSHOT_SETTING_LABELS = {50, 51}; }
    """,
    "DesktopStore.java": """package com.android.launcher3;
        import java.util.HashMap;
        import java.util.List;
        import java.util.Map;
        final class DesktopStore {
            static final class Preview {
                final Map<String, Long> matches = new HashMap<>();
                Preview(List<String> keys) { for (String key : keys) matches.put(key, 7L); }
                int count(DesktopSnapshot desired) {
                    int result = 0;
                    for (String key : desired.spots.keySet()) if (matches.containsKey(key)) result++;
                    return result;
                }
            }
        }""",
}


READ_DOUBLES = {
    "ContentResolver.java": """package android.content;
        public abstract class ContentResolver {
            public abstract android.content.res.AssetFileDescriptor openAssetFileDescriptor(
                    android.net.Uri uri, String mode, android.os.CancellationSignal signal)
                    throws java.io.IOException;
        }""",
    "AssetFileDescriptor.java": """package android.content.res;
        public abstract class AssetFileDescriptor implements java.io.Closeable {
            public abstract java.io.InputStream createInputStream() throws java.io.IOException;
        }""",
    "Uri.java": """package android.net; public class Uri { }""",
    "CancellationSignal.java": """package android.os;
        public class CancellationSignal {
            public interface OnCancelListener { void onCancel(); }
            private OnCancelListener callback;
            private boolean cancelled;
            public void setOnCancelListener(OnCancelListener action) {
                synchronized (this) {
                    if (!cancelled) { callback = action; return; }
                }
                action.onCancel();
            }
            public void cancel() {
                OnCancelListener action;
                synchronized (this) { cancelled = true; action = callback; }
                if (action != null) action.onCancel();
            }
        }""",
}


class DesktopRestoreTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_panel_ownership_and_real_snapshot_slices(self):
        java = shutil.which("java")
        sources = {name: (APP / name).read_text(encoding="utf-8")
                   for name in ("DesktopRestorePanel.java", "DesktopRestoreSession.java", "WallpaperImageFormat.java", "DesktopSnapshot.java", "ClassicGridProfile.java")}
        resources = sorted(set(re.findall(r"(?<!android\.)R\.string\.(\w+)", sources["DesktopRestorePanel.java"])))
        home = ROOT / "app/src/main/res"
        for key in resources:
            self.assertTrue(any(key == node.get("name")
                                for file in (home / "values").glob("*.xml")
                                for node in ElementTree.parse(file).getroot()),
                            f"missing real label {key}")
        launcher_r = "package com.android.launcher3; final class R { static final class string {"
        launcher_r += "".join(f"static final int {name} = {idx};" for idx, name in enumerate(resources, 1))
        launcher_r += "}}"
        probe = ROOT / "tests/analysis/DesktopRestorePanelProbe.java.in"
        sources.update(DOUBLES)
        sources.update(READ_DOUBLES)
        sources.update({name: (APP / name).read_text(encoding="utf-8")
                        for name in ("DesktopRestoreRead.java", "LocalBackupRequest.java")})
        sources["LauncherR.java"] = launcher_r
        sources["DesktopRestorePanelProbe.java"] = probe.read_text(encoding="utf-8")
        with tempfile.TemporaryDirectory(prefix="m160-restore-") as path:
            classes = Path(path) / "classes"
            compiled = recovery.compile_probe(java, classes, sources)
            self.assertEqual(compiled.returncode, 0, compiled.stderr.decode())
            result = subprocess.run([java, "-cp", ".", "com.android.launcher3.DesktopRestorePanelProbe"],
                                    cwd=classes, capture_output=True, timeout=25)
            self.assertEqual(result.returncode, 0, result.stderr.decode())
            self.assertIn("state, retained-choice and callback checks passed", result.stdout.decode())

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_cancel_queued_provider_open_and_blocking_stream(self):
        java = shutil.which("java")
        sources = {name: (APP / name).read_text(encoding="utf-8")
                   for name in ("DesktopRestoreRead.java", "WallpaperImageFormat.java", "DesktopSnapshot.java", "LocalBackupRequest.java")}
        sources.update(READ_DOUBLES)
        probe = ROOT / "tests/analysis/DesktopRestoreReadProbe.java.in"
        sources["DesktopRestoreReadProbe.java"] = probe.read_text(encoding="utf-8")
        with tempfile.TemporaryDirectory(prefix="m160-cancel-") as path:
            classes = Path(path) / "classes"
            compiled = recovery.compile_probe(java, classes, sources)
            self.assertEqual(compiled.returncode, 0, compiled.stderr.decode())
            result = subprocess.run([java, "-cp", ".", "com.android.launcher3.DesktopRestoreReadProbe"],
                                    cwd=classes, capture_output=True, timeout=25)
            self.assertEqual(result.returncode, 0, result.stderr.decode())
            self.assertIn("queued, provider-open and blocking-read cancellation controls passed",
                          result.stdout.decode())

    def test_host_revokes_the_owned_inspection_on_both_exit_paths(self):
        source = (APP / "DesktopTools.java").read_text(encoding="utf-8")
        for method in ("onDestroy()", "leaveRestore()"):
            body = source.split(method + " {", 1)[1].split("\n    }", 1)[0]
            self.assertIn("retireRestore();", body)
        retire = source.split("private void retireRestore() {", 1)[1].split("\n    }", 1)[0]
        self.assertLess(retire.index("restorePanel = null"), retire.index("panel.read.cancel()"))
        self.assertIn("panel.read.loadOnce(source)", source)
        self.assertIn("if (!ownsRestore(panel) || panel.read.isCancelled()) return;", source)
        interrupt = source.split("private void interruptNotesRestore() {", 1)[1].split("\n    }", 1)[0]
        self.assertIn("restorePrivateNotes && panel.state.step() == DesktopRestoreSession.Step.LOADING", interrupt)
        self.assertIn("panel.read.cancel();", interrupt)
        self.assertIn("panel.state.interruptNotes()", interrupt)
        self.assertNotIn("source.open()", source)

    def test_host_keeps_private_record_and_existing_model_transaction(self):
        source = (APP / "DesktopTools.java").read_text(encoding="utf-8")
        self.assertIn("new ManagedBackupShelf(getFilesDir(), getNoBackupFilesDir()).read(entry,", source)
        self.assertIn("read.snapshotRead(open, ManagedBackupCopy::read)", source)
        self.assertIn("read.snapshot(open)", source)
        self.assertIn("read.document(getContentResolver(), uri)", source)
        self.assertNotIn("new LocalBackupShelf(getFilesDir()).read(title)", source)
        self.assertIn("new DesktopStore(this).apply(plan.desktop, plan.prior())", source)
        self.assertIn("if (!ownsRestore(panel)) return;", source)
        self.assertIn("if (!panel.state.applied(plan, result)) return;", source)
        self.assertIn("confirmedEpoch != wallpaperFocusEpoch", source)
        opened = source.split("private void inspectBackup(", 1)[1].split("\n    }", 1)[0]
        closed = source.split("private void leaveRestore()", 1)[1].split("\n    }", 1)[0]
        self.assertLess(opened.index("backupScroll = settingsScroll.getScrollY()"),
                        opened.index("settingsScroll.setVisibility(View.GONE)"))
        self.assertIn("settingsViewport.addView(panel.content", opened)
        self.assertNotIn("body.addView(panel.content)", opened)
        self.assertLess(closed.index("settingsViewport.removeView(panel.content)"),
                        closed.index("settingsScroll.setVisibility(View.VISIBLE)"))
        self.assertIn("settingsScroll.scrollTo(0, oldScroll)", closed)
