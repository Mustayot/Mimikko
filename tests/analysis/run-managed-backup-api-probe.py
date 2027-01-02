#!/usr/bin/env python3
"""Compile actual changed Android backup views/owners and exact M160 Activity methods with an SDK jar."""
import argparse
from pathlib import Path
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"
parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--android-jar", type=Path, required=True)
args = parser.parse_args()
sdk = args.android_jar.resolve(strict=True)

desktop_names = ("NewBackupForm", "BackupShelfView", "DesktopRestoreRead", "DesktopRestorePanel",
                 "DesktopRestoreSession", "WallpaperImageFormat", "DesktopSnapshot", "ClassicGridProfile", "ManagedBackupCopy", "ManagedBackupShelf",
                 "ManagedBackupCreate", "LocalBackupRequest", "LocalBackupShelf", "BackupShare")
planner_names = ("ManagedNotesBackup", "ManagedNotesArchive", "NotebookBackupFiles", "NotebookLockIndex",
                 "NotebookArchive", "Notebook", "FolderIndex", "NoteDocument", "TodoDocument", "Reminder",
                 "Roster", "Recurrence")
activity = (APP / "DesktopTools.java").read_text(encoding="utf-8")
extract = lambda first, last: activity[activity.index(first):activity.index(last)]
# All M160 inspection, preview, apply and retirement methods, not unrelated settings surfaces.
activity_methods = (extract("    private void openDeviceBackup(", "    private void readDockIcons(")
                    + extract("    private void revokeWallpaperRestore()", "    private void applyBackground()")
                    + extract("    static boolean external(Uri uri)", "    private interface Task"))
open_document = activity[activity.index("        inspectBackup(null, null, false"):
                         activity.index("    private void openDeviceBackup(")].rsplit("    }", 1)[0]
planner = (PLANNER / "Planner.java").read_text(encoding="utf-8")
planner_methods = planner[planner.index("    static final class NotesExportBlocked"):
                          planner.index("    private static boolean noteKind")]
planner_peer = (ROOT / "tests/analysis/ManagedNotesOwnerProbe.java.in").read_text(encoding="utf-8")
planner_peer = planner_peer[:planner_peer.index("final class ManagedNotesOwnerProbe")].replace(
    "$PLANNER_METHODS", planner_methods)
peers = {
    "DesktopTools.java": """package com.android.launcher3;
        import static com.android.launcher3.DesktopSnapshot.*;
        import android.app.Activity;
        import android.content.Context;
        import android.graphics.drawable.ColorDrawable;
        import android.net.Uri;
        import android.os.Handler;
        import android.view.View;
        import android.view.WindowManager;
        import android.widget.*;
        import org.mimikko.launcher.planner.ManagedNotesArchive;
        import org.mimikko.launcher.planner.ManagedNotesBackup;
        import java.io.IOException;
        import java.util.concurrent.ForkJoinPool;
        import java.util.concurrent.atomic.AtomicBoolean;
        public final class DesktopTools extends Activity {
            static final int[] SNAPSHOT_SETTING_LABELS={1,2,3,4,5,6,7,8};
            LinearLayout backupList,body;
            BackupShelfView backupShelf;
            DesktopRestorePanel restorePanel;
            FrameLayout settingsViewport;
            ScrollView settingsScroll;
            int backupScroll,pending;
            boolean working,foreground,restoreNotesSecure,restorePrivateNotes;
            long wallpaperFocusEpoch;
            AtomicBoolean wallpaperRestoreLease;
            NewBackupForm newBackup;
            void applyBackground(){}
            void openDocument(Uri uri){
    """ + open_document + "\n    }\n" + activity_methods + """
            void formLifecycleEdges(boolean focused) {
                if(newBackup!=null){newBackup.start();newBackup.resume();newBackup.focusChanged(focused);
                    newBackup.backNotes();newBackup.pause();newBackup.stop();newBackup.close();}
            }
        }""",
    "Planner.java": planner_peer,
    "LauncherSettingsMenu.java": """package com.android.launcher3;
        final class LauncherSettingsMenu {static void markHeading(android.widget.TextView ignored){} }""",
    "WorkspaceScrollSettings.java": """package com.android.launcher3;
        final class WorkspaceScrollSettings {static int effectLabel(int effect){return 1;} }""",
    "DesktopStore.java": """package com.android.launcher3; import android.content.Context;
        final class DesktopStore {
            enum RestoreChange{NO_CHANGE,REBIND,REINFLATE}
            static final class Preview {
                final java.util.Map<String,Long> matches=new java.util.HashMap<>();
                int count(DesktopSnapshot snapshot){return 0;}
            }
            static final class Scan {DesktopSnapshot local;}
            DesktopStore(Context app){}
            Scan scan(int scope)throws java.io.IOException{return null;}
            Preview previewRestore(DesktopSnapshot copy)throws java.io.IOException{return null;}
            RestoreChange apply(DesktopSnapshot copy,Preview prior)throws java.io.IOException{return null;}
        }""",
    "WallpaperSlotStore.java": """package com.android.launcher3;
        final class WallpaperSlotStore {
            interface MutationFence{void check()throws java.io.IOException;}
            static final class Interrupted extends java.io.IOException{}
        }""",
    "DesktopWallpaperBackup.java": """package com.android.launcher3;import android.content.Context;
        final class DesktopWallpaperBackup {
            static DesktopSnapshot capture(Context app)throws java.io.IOException{return null;}
            static int review(Context app,DesktopSnapshot wanted)throws java.io.IOException{return 0;}
            static void apply(Context app,DesktopSnapshot wanted,int id,WallpaperSlotStore.MutationFence fence)
                    throws java.io.IOException{}
        }""",
    "DesktopGridChange.java": """package com.android.launcher3;
        final class DesktopGridChange {
            boolean canReviewRestore(DesktopSnapshot d,DesktopStore.Preview p){return true;}
            void restore(DesktopSnapshot d,DesktopStore.Preview p,java.util.function.Consumer<DesktopStore.RestoreChange> done){}
        }""",
    "LauncherModel.java": """package com.android.launcher3;
        final class LauncherModel {
            static android.os.Looper getWorkerLooper(){return null;}
            void reloadAfterDesktopRestore(boolean sizingChanged){}
        }""",
    "LauncherAppState.java": """package com.android.launcher3;
        final class LauncherAppState {
            static LauncherAppState getInstance(android.content.Context app){return null;}
            LauncherModel getModel(){return null;}
            DesktopGridChange desktopGridChange(){return null;}
        }""",
    "BackupShareProvider.java": """package com.android.launcher3;
        final class BackupShareProvider {
            static android.content.Intent chooser(android.app.Activity activity,BackupShare.Copy copy){return null;}
        }""",
    "LauncherProvider.java": """package com.android.launcher3;
        final class LauncherProvider {static final String AUTHORITY="synthetic.launcher";}""",
    "CameraProvider.java": """package com.android.launcher3;
        final class CameraProvider {static final String AUTHORITY="synthetic.camera";}""",
}
sources = [APP / (name + ".java") for name in desktop_names] + [PLANNER / (name + ".java") for name in planner_names]
used = "\n".join(path.read_text(encoding="utf-8") for path in sources) + peers["DesktopTools.java"]
r = "package com.android.launcher3; final class R {"
for kind in ("string", "id", "layout"):
    keys = sorted(set(re.findall(r"(?<!android\.)R\." + kind + r"\.(\w+)", used)))
    r += "static final class " + kind + "{" + "".join(
        f"static final int {key}={index};" for index, key in enumerate(keys, 1)) + "}"
peers["R.java"] = r + "}"
with tempfile.TemporaryDirectory(prefix="managed-backup-api-") as work:
    directory = Path(work)
    generated = []
    for name, body in peers.items():
        path = directory / name
        path.write_text(body, encoding="utf-8")
        generated.append(path)
    subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-source", "8", "-target", "8",
                    "-classpath", str(sdk), "-d", work, *sources, *generated], check=True)
print("Managed backup native view, owner, and exact M160 Activity Android SDK compile passed (scoped peers)")
