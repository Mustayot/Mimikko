"""M161 native form with recording Android views, exact Planner gates and real private files."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
APP = ROOT / "app/src/main/java/com/android/launcher3"
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"

PEERS = {
    "Context.java": """package android.content;
        import java.io.*;
        public class Context {
            public File getFilesDir(){throw new AssertionError();}
            public File getNoBackupFilesDir(){throw new AssertionError();}
            public ContentResolver getContentResolver(){throw new AssertionError("private Notes cannot access a document");}
        }""",
    "ContentResolver.java": """package android.content; import java.io.*; import android.net.Uri;
        public class ContentResolver {
            public OutputStream openOutputStream(Uri uri,String mode){throw new AssertionError("unexpected provider");}
            public InputStream openInputStream(Uri uri){throw new AssertionError("unexpected provider");}
        }""",
    "Uri.java": """package android.net; public final class Uri {}""",
    "Intent.java": """package android.content;
        public class Intent {
            public static final String ACTION_CREATE_DOCUMENT="create",CATEGORY_OPENABLE="open",
                EXTRA_LOCAL_ONLY="local",EXTRA_TITLE="title";
            public Intent(String action){}
            public Intent addCategory(String ignored){return this;}
            public Intent setType(String ignored){return this;}
            public Intent putExtra(String key,Object value){return this;}
            public android.net.Uri getData(){return null;}
        }""",
    "Bundle.java": """package android.os;
        public final class Bundle {
            private final java.util.Map<String,Object> values=new java.util.HashMap<>();
            public int getInt(String key){return getInt(key,0);}
            public int getInt(String key,int fallback){return (Integer)values.getOrDefault(key,fallback);}
            public String getString(String key){return getString(key,null);}
            public String getString(String key,String fallback){return (String)values.getOrDefault(key,fallback);}
            public boolean getBoolean(String key){return (Boolean)values.getOrDefault(key,false);}
            public void putInt(String key,int value){values.put(key,value);}
            public void putString(String key,String value){values.put(key,value);}
            public void putBoolean(String key,boolean value){values.put(key,value);}
        }""",
    "Looper.java": """package android.os;
        public final class Looper {
            public static final Looper MODEL=new Looper(), MAIN=new Looper();
            public final java.util.Queue<Runnable> tasks=new java.util.concurrent.ConcurrentLinkedQueue<>();
            public static Looper getMainLooper(){return MAIN;}
        }""",
    "Handler.java": """package android.os;
        public final class Handler {
            private final Looper looper;
            public Handler(Looper looper){this.looper=looper;}
            public boolean post(Runnable action){return looper.tasks.add(action);}
        }""",
    "InputFilter.java": """package android.text;
        public interface InputFilter { class LengthFilter implements InputFilter {public LengthFilter(int n){}} }""",
    "Activity.java": """package android.app;
        import android.content.*; import android.view.*; import java.io.*;
        public class Activity extends Context {
            public static final int RESULT_OK=-1;
            public final java.util.concurrent.BlockingQueue<Runnable> ui=new java.util.concurrent.LinkedBlockingQueue<>();
            public View root;
            public boolean focus=true, finished, destroyed;
            public int launches;
            private final File files, noBackup;
            private final Window window=new Window(this);
            public Activity(File root){
                files=new File(root,"files"); files.mkdirs();
                noBackup=new File(root,"no-backup");noBackup.mkdirs();
            }
            public Activity getResources(){return this;}
            public DisplayMetrics getDisplayMetrics(){return new DisplayMetrics();}
            public static class DisplayMetrics { public float density=1; }
            public void setContentView(View view){root=view;}
            public String getString(int id,Object... args){return id+":"+java.util.Arrays.toString(args);}
            public Context getApplicationContext(){return this;}
            public File getFilesDir(){return files;}
            public File getNoBackupFilesDir(){return noBackup;}
            public boolean isFinishing(){return finished;}
            public boolean isDestroyed(){return destroyed;}
            public boolean hasWindowFocus(){return focus;}
            public Window getWindow(){return window;}
            public void finish(){finished=true;}
            public void startActivityForResult(Intent intent,int code){launches++;}
            public void runOnUiThread(Runnable action){ui.add(action);}
            public void deliver() throws Exception {
                Runnable action=ui.poll(10,java.util.concurrent.TimeUnit.SECONDS);
                if(action==null)throw new AssertionError("Expected preparation/save callback");
                action.run();
            }
        }""",
    "WindowManager.java": """package android.view;
        public interface WindowManager { class LayoutParams {public static final int FLAG_SECURE=8192;public int flags;} }""",
    "Window.java": """package android.view; import android.app.Activity;
        public final class Window {
            final Activity owner; private final WindowManager.LayoutParams attrs=new WindowManager.LayoutParams();
            public Window(Activity owner){this.owner=owner;}
            public WindowManager.LayoutParams getAttributes(){return attrs;}
            public void addFlags(int flags){attrs.flags|=flags;}
            public void clearFlags(int flags){attrs.flags&=~flags;}
            public View getDecorView(){return owner.root;}
        }""",
    "View.java": """package android.view; import android.app.Activity;
        public class View {
            public static final int VISIBLE=0,GONE=8,ACCESSIBILITY_LIVE_REGION_POLITE=1;
            public final Activity activity;
            public View parent;
            public int visibility=VISIBLE,id;
            public boolean enabled=true;
            public OnClickListener listener;
            public View(Activity a){activity=a;}
            public interface OnClickListener {void onClick(View v);}
            public interface OnAttachStateChangeListener {void onViewAttachedToWindow(View v);void onViewDetachedFromWindow(View v);}
            public void setOnClickListener(OnClickListener value){listener=value;}
            public void addOnAttachStateChangeListener(OnAttachStateChangeListener value){}
            public void setEnabled(boolean value){enabled=value;}
            public void setVisibility(int value){visibility=value;}
            public void setId(int value){id=value;}
            public void setAccessibilityLiveRegion(int value){}
            public void setFitsSystemWindows(boolean value){}
            public boolean hasWindowFocus(){return activity.focus;}
            public boolean isAttachedToWindow(){return activity.root!=null && getRootView()==activity.root;}
            public boolean isShown(){return visibility==VISIBLE && (parent==null||parent.isShown());}
            public int getWindowVisibility(){return VISIBLE;}
            public View getRootView(){return parent==null?this:parent.getRootView();}
            public int getTop(){return 0;}
            public boolean post(Runnable run){run.run();return true;}
            public boolean requestFocus(){return true;}
            public void click(){if(enabled&&isShown()&&listener!=null)listener.onClick(this);}
        }""",
    "TextView.java": """package android.widget; import android.app.Activity; import android.view.View;
        public class TextView extends View {
            public String label="";
            public TextView(Activity a){super(a);}
            public void setText(int value){label=String.valueOf(value);}
            public void setText(CharSequence value){label=value.toString();}
            public CharSequence getText(){return label;}
            public void setTextSize(float ignored){}
            public void setLabelFor(int ignored){}
        }""",
    "Button.java": """package android.widget; public class Button extends TextView {
        public Button(android.app.Activity a){super(a);}
    }""",
    "CheckBox.java": """package android.widget; public class CheckBox extends Button {
        public interface Changed {void changed(CheckBox box,boolean value);}
        public boolean checked; private Changed changed;
        public CheckBox(android.app.Activity a){super(a);}
        public boolean isChecked(){return checked;}
        public void setChecked(boolean value){checked=value;if(changed!=null)changed.changed(this,value);}
        public void setOnCheckedChangeListener(Changed value){changed=value;}
        @Override public void click(){if(enabled&&isShown())setChecked(!checked);}
    }""",
    "EditText.java": """package android.widget; public class EditText extends TextView {
        public EditText(android.app.Activity a){super(a);}
        public void setSaveEnabled(boolean value){}
        public void setSingleLine(boolean value){}
        public void setFilters(android.text.InputFilter[] filters){}
        public void setSelection(int value){}
        public int length(){return label.length();}
        public void setError(CharSequence value){}
    }""",
    "LinearLayout.java": """package android.widget; import android.view.View;
        public class LinearLayout extends View {
            public static final int VERTICAL=1;
            public final java.util.List<View> children=new java.util.ArrayList<>();
            public LinearLayout(android.app.Activity a){super(a);}
            public void setOrientation(int value){}
            public void setPadding(int a,int b,int c,int d){}
            public void addView(View v){children.add(v);v.parent=this;}
        }""",
    "ScrollView.java": """package android.widget; import android.view.View;
        public class ScrollView extends View {
            public View child;
            public ScrollView(android.app.Activity a){super(a);}
            public void addView(View value){child=value;value.parent=this;}
            public void smoothScrollTo(int x,int y){}
            protected void onWindowVisibilityChanged(int visibility){}
        }""",
    "Toast.java": """package android.widget; import android.content.Context;
        public class Toast {
            public static final int LENGTH_LONG=1;
            public static Toast makeText(Context c,int id,int duration){return new Toast();}
            public void show(){}
        }""",
    "LauncherSettingsMenu.java": """package com.android.launcher3;
        final class LauncherSettingsMenu {static void markHeading(android.widget.TextView ignored){} }""",
    "LauncherModel.java": """package com.android.launcher3;
        final class LauncherModel {static android.os.Looper getWorkerLooper(){return android.os.Looper.MODEL;} }""",
    "DesktopTools.java": """package com.android.launcher3;
        final class DesktopTools {static boolean external(android.net.Uri uri){throw new AssertionError("private route");}}""",
    "DesktopStore.java": """package com.android.launcher3;
        final class DesktopStore {
            static int scans; DesktopSnapshot local;
            DesktopStore(android.content.Context ignored){}
            DesktopStore scan(int scope)throws java.io.IOException {
                scans++; local=new DesktopSnapshot(165,true).select(scope);return this;
            }
        }""",
    "DesktopWallpaperBackup.java": """package com.android.launcher3;
        final class DesktopWallpaperBackup {
            static boolean fail; static int captures;
            static DesktopSnapshot capture(android.content.Context context)throws java.io.IOException {
                captures++; if(fail)throw new java.io.IOException("synthetic");
                return DesktopSnapshot.wallpaper(new byte[]{-1,-40,12,-1,-39});
            }
        }""",
}


class ManagedNotesCreationTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_exact_form_masks_review_cancel_and_private_save(self):
        form = (APP / "NewBackupForm.java").read_text(encoding="utf-8")
        resources = sorted(set(re.findall(r"(?<!android\.)R\.string\.(\w+)", form)))
        exact = (PLANNER / "Planner.java").read_text(encoding="utf-8")
        methods = exact[exact.index("    static final class NotesExportBlocked"):
                        exact.index("    private static boolean noteKind")]
        with tempfile.TemporaryDirectory() as work:
            root = Path(work)
            peers = dict(PEERS)
            peers["android/R.java"] = "package android; public class R {public static class string {public static final int cancel=-1;}}"
            peers["R.java"] = ("package com.android.launcher3; final class R { static class string {"
                               + "".join(f"static final int {name}={i};" for i, name in enumerate(resources, 1))
                               + "} static class id { static final int snapshot_new_name=1; }}")
            fixtures = []
            for name in ("ManagedNotesOwnerProbe", "ManagedNotesFixture", "ManagedNotesShelfSetup",
                         "ManagedNotesCreationProbe"):
                peers[name + ".java"] = (ROOT / "tests/analysis" / (name + ".java.in")).read_text(
                    encoding="utf-8").replace("$PLANNER_METHODS", methods)
            for name, source in peers.items():
                path = root / name
                path.parent.mkdir(parents=True, exist_ok=True)
                path.write_text(source, encoding="utf-8")
                fixtures.append(path)
            subprocess.run(
                ["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", work,
                 *(APP / (name + ".java") for name in (
                     "NewBackupForm", "ManagedBackupCreate", "ManagedBackupCopy", "ManagedBackupShelf",
                     "LocalBackupRequest", "LocalBackupShelf", "WallpaperImageFormat", "DesktopSnapshot")),
                 *(PLANNER / (name + ".java") for name in (
                     "ManagedNotesBackup", "ManagedNotesArchive", "NotebookBackupFiles",
                     "NotebookLockIndex", "NotebookArchive", "Notebook", "FolderIndex",
                     "NoteDocument", "TodoDocument", "Reminder", "Roster", "Recurrence")),
                 *fixtures], check=True)
            subprocess.run(["java", "-cp", work, "com.android.launcher3.ManagedNotesCreationProbe", work],
                           check=True, timeout=50)
