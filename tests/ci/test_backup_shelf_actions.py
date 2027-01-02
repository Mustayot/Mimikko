"""Run M159 managed-record row listeners against disposable filesystem and UI doubles."""

import importlib.util
import os
import re
from pathlib import Path
import shutil
import subprocess
import tempfile
import unittest
import xml.etree.ElementTree as ET


ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"
SPEC = importlib.util.spec_from_file_location("java_recovery", ROOT / "tools/analysis/java-recovery.py")
recovery = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(recovery)


DOUBLES = {
    "DialogInterface.java": """package android.content;
        public interface DialogInterface {
            interface OnClickListener { void onClick(DialogInterface dialog, int which); }
            interface OnDismissListener { void onDismiss(DialogInterface dialog); }
        }""",
    "Context.java": """package android.content;
        public class Context {
            public CharSequence getText(int id) { return String.valueOf(id); }
        }""",
    "Uri.java": """package android.net;
        public final class Uri {
            public final String authority;
            public final java.io.File file;
            public Uri(String authority, java.io.File file) { this.authority = authority; this.file = file; }
        }""",
    "Intent.java": """package android.content;
        public class Intent {
            public static final String ACTION_SEND = "android.intent.action.SEND";
            public static final String ACTION_CHOOSER = "android.intent.action.CHOOSER";
            public static final String EXTRA_STREAM = "android.intent.extra.STREAM";
            public static final int FLAG_GRANT_READ_URI_PERMISSION = 1;
            public final String action;
            public String mime;
            public int flags;
            public android.net.Uri stream;
            public ClipData clip;
            public Intent target;
            public Intent(String action) { this.action = action; }
            public Intent setType(String value) { mime = value; return this; }
            public Intent putExtra(String key, android.net.Uri value) {
                if (!EXTRA_STREAM.equals(key)) throw new AssertionError(key);
                stream = value; return this;
            }
            public Intent addFlags(int bits) { flags |= bits; return this; }
            public void setClipData(ClipData value) { clip = value; }
            public static Intent createChooser(Intent send, CharSequence title) {
                Intent chooser = new Intent(ACTION_CHOOSER);
                chooser.target = send;
                chooser.flags = send.flags;
                chooser.setClipData(send.clip);
                return chooser;
            }
        }""",
    "ClipData.java": """package android.content;
        public final class ClipData {
            public final android.net.Uri uri;
            private ClipData(android.net.Uri uri) { this.uri = uri; }
            public static ClipData newRawUri(CharSequence label, android.net.Uri uri) {
                return new ClipData(uri);
            }
        }""",
    "FileProvider.java": """package android.support.v4.content;
        public class FileProvider {
            public static android.net.Uri getUriForFile(android.content.Context context,
                    String authority, java.io.File file) {
                return new android.net.Uri(authority, file);
            }
        }""",
    "BuildConfig.java": """package com.android.launcher3;
        final class BuildConfig { static final String APPLICATION_ID = "org.mimikko.synthetic"; }""",
    "Activity.java": """package android.app;
        import java.io.File;
        import java.util.concurrent.LinkedBlockingQueue;
        import java.util.concurrent.TimeUnit;
        public class Activity extends android.content.Context {
            private final File root;
            private final LinkedBlockingQueue<Runnable> ui = new LinkedBlockingQueue<>();
            public android.content.Intent last;
            public int launches;
            public boolean unavailable, destroyed, focused = true;
            public java.util.function.IntFunction<android.view.View> inflate;
            public android.view.LayoutInflater getLayoutInflater() { return new android.view.LayoutInflater(this); }
            public AlertDialog dialog;
            public Activity(File root) { this.root = root; }
            public File getFilesDir() { return root; }
            public File getNoBackupFilesDir() {
                File path = new File(root, "no-backup"); path.mkdirs(); return path;
            }
            public File getCacheDir() { return new File(root, "cache"); }
            public void startActivity(android.content.Intent intent) {
                if (unavailable) throw new SecurityException("Synthetic chooser unavailable");
                last = intent;
                launches++;
            }
            public boolean isFinishing() { return false; }
            public boolean isDestroyed() { return destroyed; }
            public void runOnUiThread(Runnable r) { ui.add(r); }
            public Runnable takeCallback() throws InterruptedException {
                Runnable r = ui.poll(5, TimeUnit.SECONDS);
                if (r == null) throw new AssertionError("expected UI callback not delivered");
                return r;
            }
            public void deliver() throws InterruptedException { takeCallback().run(); }
            public CharSequence getText(int id) { return String.valueOf(id); }
            public String getString(int id, Object... format) { return id + " " + format[0]; }
        }""",
    "AlertDialog.java": """package android.app;
        import android.content.DialogInterface;
        import android.view.View;
        import android.view.Window;
        import android.widget.Button;
        public class AlertDialog implements DialogInterface {
            public static final int BUTTON_POSITIVE = -1, BUTTON_NEGATIVE = -2;
            public CharSequence[] items;
            public CharSequence title;
            public String message;
            private final Activity owner;
            public boolean showing, focused = true, outside = true, deferDismiss;
            private OnClickListener choice, cancel, confirm;
            private OnDismissListener onDismiss;
            private final Window window = new Window();
            public View content;
            private final Button yes, no;
            AlertDialog(Activity activity) {
                owner = activity;
                yes = new Button(activity); no = new Button(activity);
                yes.window = no.window = this;
            }
            public void dismiss() {
                if (!showing) return;
                showing = false;
                if (onDismiss != null) {
                    if (deferDismiss) owner.runOnUiThread(() -> onDismiss.onDismiss(this));
                    else onDismiss.onDismiss(this);
                }
            }
            public void setOnDismissListener(OnDismissListener listener) { onDismiss = listener; }
            public void setCanceledOnTouchOutside(boolean allowed) { outside = allowed; }
            public Window getWindow() { return window; }
            public boolean isShowing() { return showing; }
            public void setView(View view, int l, int t, int r, int b) { content = view; }
            public Button getButton(int which) { return which == BUTTON_NEGATIVE ? no : yes; }
            public void show() {
                showing = true;
                owner.dialog = this;
                if (content == null) return;
                content.reparentWindow(this);
                items = controls().stream().map(button -> button.text).toArray(CharSequence[]::new);
            }
            private java.util.List<Button> controls() {
                java.util.List<Button> controls = new java.util.ArrayList<>();
                for (View v : content.views.values()) {
                    if (v instanceof Button && v.isShown()) controls.add((Button) v);
                }
                return controls;
            }
            public void choose(int i) {
                if (content != null) controls().get(i).click();
                else { choice.onClick(this, i); dismiss(); }
            }
            public void cancel() {
                if (no.hasClick()) no.click();
                else { if (cancel != null) cancel.onClick(this, -2); dismiss(); }
            }
            public void cancelDeferred() {
                if (no.hasClick()) no.click();
                else owner.runOnUiThread(this::cancel);
            }
            public void confirm() {
                if (yes.hasClick()) yes.click();
                else { confirm.onClick(this, -1); dismiss(); }
            }
            public static final class Builder {
                private final AlertDialog dialog;
                public Builder(Activity a) { dialog = new AlertDialog(a); }
                public Builder setTitle(int id) { dialog.title = String.valueOf(id); return this; }
                public Builder setTitle(CharSequence name) { dialog.title = name; return this; }
                public Builder setMessage(String message) { dialog.message = message; return this; }
                public Builder setItems(CharSequence[] items, OnClickListener l) {
                    dialog.items = items; dialog.choice = l; return this;
                }
                public Builder setNegativeButton(int id, OnClickListener l) {
                    dialog.cancel = l; return this;
                }
                public Builder setPositiveButton(int id, OnClickListener l) {
                    dialog.confirm = l; return this;
                }
                public AlertDialog create() { return dialog; }
                public AlertDialog show() { dialog.show(); return dialog; }
            }
        }""",
    "View.java": """package android.view;
        import android.app.Activity;
        import android.app.AlertDialog;
        public class View {
            public static final int VISIBLE = 0, GONE = 8;
            public final java.util.Map<Integer, View> views = new java.util.LinkedHashMap<>();
            public interface OnClickListener { void onClick(View view); }
            public interface OnLongClickListener { boolean onLongClick(View view); }
            protected final Activity owner;
            public AlertDialog window;
            public Object parent;
            private OnClickListener click;
            private OnLongClickListener hold;
            private int visibility;
            private boolean enabled = true;
            public View(Activity a) { owner = a; }
            public void reparentWindow(AlertDialog dialog) {
                window = dialog;
                for (View v : views.values()) v.reparentWindow(dialog);
            }
            @SuppressWarnings("unchecked") public <T extends View> T findViewById(int id) {
                return (T) views.get(id);
            }
            public boolean isAttachedToWindow() { return parent != null || window != null; }
            public boolean isShown() { return visibility == VISIBLE; }
            public boolean isEnabled() { return enabled; }
            public void setEnabled(boolean value) { enabled = value; }
            public boolean hasWindowFocus() { return window == null ? owner.focused : window.focused; }
            public Object getParent() { return parent; }
            public void setVisibility(int mode) { visibility = mode; }
            public void setOnClickListener(OnClickListener l) { click = l; }
            public void setOnLongClickListener(OnLongClickListener l) { hold = l; }
            public boolean hasClick() { return click != null; }
            public Runnable queuedClick() {
                OnClickListener event = click;
                return () -> { if (event != null) event.onClick(this); };
            }
            public void click() { if (click != null) click.onClick(this); }
            public boolean longClick() { return hold != null && hold.onLongClick(this); }
        }""",
    "ViewGroup.java": """package android.view; public class ViewGroup extends View {
        public ViewGroup(android.app.Activity a) { super(a); }
        public static class LayoutParams { public static final int MATCH_PARENT = -1, WRAP_CONTENT = -2; }
    }""",
    "LayoutInflater.java": """package android.view;
        public class LayoutInflater {
            private final android.app.Activity owner;
            public LayoutInflater(android.app.Activity a) { owner = a; }
            public View inflate(int layout, ViewGroup parent) { return owner.inflate.apply(layout); }
        }""",
    "Window.java": """package android.view;
        public class Window {
            public int width, height, gravity;
            public void setBackgroundDrawableResource(int id) {}
            public void setGravity(int value) { gravity = value; }
            public void setLayout(int w, int h) { width = w; height = h; }
        }""",
    "Gravity.java": """package android.view; public class Gravity { public static final int BOTTOM = 80; }""",
    "Button.java": """package android.widget;
        import android.app.Activity;
        public class Button extends TextView {
            public Button(Activity a) { super(a); }
            public void setAllCaps(boolean allCaps) { }
        }""",
    "LinearLayout.java": """package android.widget;
        import android.app.Activity;
        import android.view.View;
        import android.view.ViewGroup;
        import java.util.ArrayList;
        public class LinearLayout extends ViewGroup {
            public static final int VERTICAL = 1;
            public final ArrayList<View> children = new ArrayList<>();
            public LinearLayout(Activity a) { super(a); }
            public void setOrientation(int mode) { }
            public void addView(View child) { addView(child, children.size()); }
            public void addView(View child, int at) {
                if (child.parent != null) throw new IllegalStateException("already attached");
                children.add(at, child); child.parent = this;
            }
            public int indexOfChild(View child) { return children.indexOf(child); }
            public void removeView(View child) {
                if (children.remove(child)) child.parent = null;
            }
            public void removeAllViews() {
                for (View child : children) child.parent = null;
                children.clear();
            }
        }""",
    "TextView.java": """package android.widget;
        import android.app.Activity;
        import android.view.View;
        public class TextView extends View {
            public CharSequence text = "";
            public TextView(Activity a) { super(a); }
            public CharSequence getText() { return text; }
            public void setText(int id) { setText(String.valueOf(id)); }
            public void setText(CharSequence label) { text = label; }
        }""",
    "Toast.java": """package android.widget;
        import android.app.Activity;
        public class Toast {
            public static final int LENGTH_SHORT = 0;
            public static int shown;
            public static Toast makeText(Activity a, int text, int length) { return new Toast(); }
            public void show() { shown++; }
        }""",
    "LauncherSettingsMenu.java": """package com.android.launcher3;
        import android.widget.TextView;
        final class LauncherSettingsMenu { static void markHeading(TextView ignored) { } }""",
    "R.java": """package android;
        public class R { public static class string { public static final int cancel = 0; }
            public static class color { public static final int transparent = 1; } }""",
}


class BackupShelfActions(unittest.TestCase):
    def test_record_list_actions(self):
        java = shutil.which("java")
        if not java and os.environ.get("GITHUB_ACTIONS") != "true":
            self.skipTest("Backup shelf probe NOT_RUN: install a JDK 17+")
        keys = ["snapshot_device_" + s for s in ("list", "loading", "empty", "failed", "restore",
                                                 "delete", "delete_confirm", "action_failed", "share",
                                                 "share_confirm", "share_failed", "invalid")]
        # Link the production resource identifiers; this does not exercise Android resources.
        resource = "package com.android.launcher3; final class R { static final class string {"
        keys += ["snapshot_home", "snapshot_settings", "snapshot_wallpaper", "snapshot_notes", "snapshot_device_delete_notes_confirm"]
        resource += "".join(f"static final int {key} = {i};" for i, key in enumerate(keys, 1))
        resource += "} static final class layout { static final int backup_shelf_actions = 1; }"
        resource += ("static final class id { static final int backup_shelf_action_title = 1,"
                     " backup_shelf_action_restore = 2, backup_shelf_action_divider = 3,"
                     " backup_shelf_action_share = 4, backup_shelf_action_delete = 5; }}")
        inputs = {**DOUBLES,
                  **{name: (APP / name).read_text(encoding="utf-8")
                     for name in ("BackupShelfView.java", "LocalBackupShelf.java",
                                  "LocalBackupRequest.java", "WallpaperImageFormat.java", "DesktopSnapshot.java",
                                  "BackupShare.java", "BackupShareProvider.java",
                                  "ManagedBackupShelf.java", "ManagedBackupCopy.java")},
                  "BackupShelfActionsProbe.java": (ROOT / "tests/analysis/BackupShelfActionsProbe.java.in"
                                                   ).read_text(encoding="utf-8")}
        # Exercise the real Activity-resume routing statement on the actual shelf.
        # Keep parent-compatible extraction so the same probe fails behaviorally
        # before the fix, rather than merely compiling a new method call.
        owner = (APP / "DesktopTools.java").read_text(encoding="utf-8")
        resumed = owner.split("@Override protected void onResume()", 1)[1].split(
            "@Override protected void onPause()", 1)[0]
        route = re.findall(r"if \(backupShelf != null && restorePanel == null\) backupShelf\.[a-zA-Z]+\(\);", resumed)
        self.assertEqual(len(route), 1)
        inputs["ShelfResumeOwner.java"] = (
            "package com.android.launcher3; final class ShelfResumeOwner {"
            "static void resume(BackupShelfView backupShelf, Object restorePanel) {"
            + route[0] + "} }")
        planner = ROOT / "app/src/main/java/org/mimikko/launcher/planner"
        for name in ("ManagedNotesArchive", "NotebookArchive", "Notebook", "FolderIndex",
                     "NoteDocument", "TodoDocument", "Reminder", "Roster", "Recurrence"):
            inputs[name + ".java"] = (planner / (name + ".java")).read_text(encoding="utf-8")
        inputs["ManagedNotesFixture.java"] = (ROOT / "tests/analysis/ManagedNotesFixture.java.in").read_text()
        # M159 only reads/reviews exact private records. The publication path is tested with
        # actual Planner gates elsewhere; the read-only UI harness must never fake a save.
        inputs["ManagedNotesBackup.java"] = """package org.mimikko.launcher.planner;
            public final class ManagedNotesBackup {
                public interface Publication {
                    void write(ManagedNotesArchive archive, Lease owner) throws java.io.IOException;
                }
                public static final class Capture {
                    public void publish(Publication operation) {
                        throw new AssertionError("M159 cannot publish Notes");
                    }
                }
                public static final class Lease {
                    public void check() { throw new AssertionError("M159 cannot claim Notes"); }
                    public void claim() { throw new AssertionError("M159 cannot claim Notes"); }
                }
            }"""
        # Package-private launcher R uses a distinct auxiliary filename from android.R.
        inputs["LauncherR.java"] = resource
        with tempfile.TemporaryDirectory(prefix="backup-actions-") as tmp:
            directory = Path(tmp) / "classes"
            compiled = recovery.compile_probe(java, directory, inputs)
            self.assertEqual(compiled.returncode, 0, compiled.stderr.decode())
            for case in ("covered-results", "covered-action", "covered-confirmation",
                         "queued-cancel", "queued-share-cancel", "late-dismiss", "delete-continuity", "same-shelf-resume", "private-notes", "full"):
                with self.subTest(case=case):
                    result = subprocess.run(
                        [java, "-cp", ".", "com.android.launcher3.BackupShelfActionsProbe", case],
                        cwd=directory, capture_output=True, timeout=25)
                    self.assertEqual(result.returncode, 0, result.stderr.decode())
                    if case == "full":
                        self.assertEqual(result.stdout.strip(),
                                         b"managed backup: restore, delete, share and cache controls passed")

    def test_donor_bottom_sheet_geometry_and_action_order(self):
        ns = "{http://schemas.android.com/apk/res/android}"
        original = ROOT / "archived/decoded/res"
        current = ROOT / "app/src/main/res"
        donor = ET.parse(original / "layout/cx.xml").getroot()
        layout = ET.parse(current / "layout/backup_shelf_actions.xml").getroot()
        self.assertEqual(layout.tag, "ScrollView")
        sheet = layout[0]
        self.assertEqual([view.tag for view in sheet], ["TextView", "Button", "View", "Button", "Button"])
        self.assertEqual([view.get(ns + "id").rsplit("_", 1)[-1] for view in sheet],
                         ["title", "restore", "divider", "share", "delete"])
        self.assertEqual([v.get(ns + "id").split("/")[-1] for v in donor],
                         ["title", "ac", "hh", "ad", "aa"])
        self.assertEqual(sheet.get(ns + "paddingTop"), donor.get(ns + "paddingTop").replace(".0dip", "dp"))
        for attr in ("textSize", "layout_marginBottom"):
            self.assertEqual(sheet[0].get(ns + attr),
                             donor[0].get(ns + attr).replace(".0dip", "dp").replace(".0sp", "sp"))
        self.assertEqual(sheet[2].get(ns + "layout_height"), "1dp")
        for i in (1, 3, 4):
            self.assertEqual(sheet[i].get(ns + "minHeight"),
                             donor[i].get(ns + "layout_height").replace(".0dip", "dp"))
            self.assertEqual(sheet[i].get(ns + "padding"), donor[i].get(ns + "padding").replace(".0dip", "dp"))
        zh = ET.parse(current / "values-zh-rCN/device_backups.xml")
        old_strings = ET.parse(original / "values/strings.xml")
        self.assertEqual(zh.findtext("string[@name='snapshot_device_invalid']"),
                         old_strings.findtext("string[@name='ek']"))

    def test_provider_root_is_only_the_private_share_cache(self):
        main = APP.parents[3]
        ns = "{http://schemas.android.com/apk/res/android}"
        manifest = ET.parse(main / "AndroidManifest.xml")
        providers = [node for node in manifest.findall("./application/provider")
                     if node.get(ns + "name") == "com.android.launcher3.BackupShareProvider"]
        self.assertEqual(len(providers), 1)
        provider = providers[0]
        self.assertEqual(provider.get(ns + "authorities"), "${applicationId}.backup_share")
        self.assertEqual(provider.get(ns + "exported"), "false")
        self.assertEqual(provider.get(ns + "grantUriPermissions"), "true")
        self.assertEqual([(node.tag, node.attrib) for node in provider], [
            ("meta-data", {ns + "name": "android.support.FILE_PROVIDER_PATHS",
                           ns + "resource": "@xml/backup_share_paths"})])
        roots = ET.parse(main / "res/xml/backup_share_paths.xml").getroot()
        self.assertEqual([(node.tag, node.attrib) for node in roots],
                         [("cache-path", {"name": "backup", "path": "backup-share/"})])
