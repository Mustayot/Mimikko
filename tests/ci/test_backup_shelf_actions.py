"""Run M159 managed-record row listeners against disposable filesystem and UI doubles."""

import importlib.util
import os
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
            public boolean unavailable, destroyed;
            public AlertDialog dialog;
            public Activity(File root) { this.root = root; }
            public File getFilesDir() { return root; }
            public File getCacheDir() { return new File(root, "cache"); }
            public void startActivity(android.content.Intent intent) {
                if (unavailable) throw new SecurityException("Synthetic chooser unavailable");
                last = intent;
                launches++;
            }
            public boolean isFinishing() { return false; }
            public boolean isDestroyed() { return destroyed; }
            public void runOnUiThread(Runnable r) { ui.add(r); }
            public void deliver() throws InterruptedException {
                Runnable r = ui.poll(5, TimeUnit.SECONDS);
                if (r == null) throw new AssertionError("expected UI callback not delivered");
                r.run();
            }
            public CharSequence getText(int id) { return String.valueOf(id); }
            public String getString(int id, Object... format) { return id + " " + format[0]; }
        }""",
    "AlertDialog.java": """package android.app;
        import android.content.DialogInterface;
        public class AlertDialog implements DialogInterface {
            public CharSequence[] items;
            public String message;
            private OnClickListener choice, cancel, confirm;
            public void dismiss() { }
            public void choose(int i) { choice.onClick(this, i); }
            public void cancel() { if (cancel != null) cancel.onClick(this, -2); }
            public void confirm() { confirm.onClick(this, -1); }
            public static final class Builder {
                private final Activity activity;
                private final AlertDialog dialog = new AlertDialog();
                public Builder(Activity a) { activity = a; }
                public Builder setTitle(int id) { return this; }
                public Builder setTitle(CharSequence name) { return this; }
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
                public AlertDialog show() { activity.dialog = dialog; return dialog; }
            }
        }""",
    "Button.java": """package android.widget;
        import android.app.Activity;
        public class Button {
            public interface Tap { void run(Button v); }
            public interface Hold { boolean run(Button v); }
            private Tap click;
            private Hold hold;
            public CharSequence text;
            public Button(Activity a) { }
            public void setText(CharSequence text) { this.text = text; }
            public void setAllCaps(boolean allCaps) { }
            public void setOnClickListener(Tap l) { click = l; }
            public void setOnLongClickListener(Hold l) { hold = l; }
            public void click() { click.run(this); }
            public boolean longClick() { return hold != null && hold.run(this); }
        }""",
    "LinearLayout.java": """package android.widget;
        import android.app.Activity;
        import java.util.ArrayList;
        public class LinearLayout {
            public static final int VERTICAL = 1;
            public final ArrayList<Object> children = new ArrayList<>();
            public LinearLayout(Activity a) { }
            public void setOrientation(int mode) { }
            public void addView(Object child) { children.add(child); }
            public void removeAllViews() { children.clear(); }
        }""",
    "TextView.java": """package android.widget;
        import android.app.Activity;
        public class TextView {
            public TextView(Activity a) { }
            public void setText(int resource) { }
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
        public class R { public static class string { public static final int cancel = 0; } }""",
}


class BackupShelfActions(unittest.TestCase):
    def test_record_list_actions(self):
        java = shutil.which("java")
        if not java and os.environ.get("GITHUB_ACTIONS") != "true":
            self.skipTest("Backup shelf probe NOT_RUN: install a JDK 17+")
        keys = ["snapshot_device_" + s for s in ("list", "loading", "empty", "failed", "restore",
                                                 "delete", "delete_confirm", "action_failed", "share",
                                                 "share_confirm", "share_failed")]
        # Link the production resource identifiers; this does not exercise Android resources.
        resource = "package com.android.launcher3; final class R { static final class string {"
        keys += ["snapshot_home", "snapshot_settings", "snapshot_wallpaper"]
        resource += "".join(f"static final int {key} = {i};" for i, key in enumerate(keys, 1))
        resource += "}}"
        inputs = {**DOUBLES,
                  **{name: (APP / name).read_text(encoding="utf-8")
                     for name in ("BackupShelfView.java", "LocalBackupShelf.java",
                                  "LocalBackupRequest.java", "DesktopSnapshot.java",
                                  "BackupShare.java", "BackupShareProvider.java")},
                  "BackupShelfActionsProbe.java": (ROOT / "tests/analysis/BackupShelfActionsProbe.java.in"
                                                   ).read_text(encoding="utf-8")}
        # Package-private launcher R uses a distinct auxiliary filename from android.R.
        inputs["LauncherR.java"] = resource
        with tempfile.TemporaryDirectory(prefix="backup-actions-") as tmp:
            directory = Path(tmp) / "classes"
            compiled = recovery.compile_probe(java, directory, inputs)
            self.assertEqual(compiled.returncode, 0, compiled.stderr.decode())
            result = subprocess.run([java, "-cp", ".", "com.android.launcher3.BackupShelfActionsProbe"],
                                    cwd=directory, capture_output=True, timeout=25)
        self.assertEqual(result.returncode, 0, result.stderr.decode())
        self.assertEqual(result.stdout.strip(),
                         b"managed backup: restore, delete, share and cache controls passed")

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
