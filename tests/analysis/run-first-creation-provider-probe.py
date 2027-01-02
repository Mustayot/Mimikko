"""Run the applied pinned LauncherProvider's first-creation callbacks on synthetic SQLite.

Pass the LauncherProvider.java after applying the exact product patch to the pinned input.
No device, actual provider, native framework or network operation is used by this probe.
"""
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

ROOT=Path(__file__).resolve().parents[2]
sys.path.insert(0,str(ROOT/"tests/ci"))
from test_first_use_desktop_store import bridge_files, PACKAGE, APP, APP_FILES


def method(text, signature):
    start=text.index(signature)
    cursor=text.index("{",start)
    depth=1
    end=cursor+1
    while depth:
        depth+=(text[end]=="{")-(text[end]=="}")
        end+=1
    return text[start:end]


if len(sys.argv) != 2:
    raise SystemExit("usage: run-first-creation-provider-probe.py <applied LauncherProvider.java>")
source=Path(sys.argv[1]).read_text(encoding="utf-8")
setup=source[source.index('// DB was not upgraded'):source.index('    @Override\n        public void onDowngrade')]
fallback=setup[setup.index('Log.w'):setup.index('    }')].strip()
assert fallback.endswith('createEmptyDB(db);')
provider=r'''package com.android.launcher3;

import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import com.android.launcher3.LauncherSettings.Favorites;
import com.android.launcher3.LauncherSettings.WorkspaceScreens;
import java.util.Collections;

public final class LauncherProvider {
    public static LauncherProvider provider;
    public static final String AUTHORITY="fixture", EMPTY_DATABASE_CREATED="created";
    static final boolean LOGD=false;
    static final String TAG="probe";
    DatabaseHelper mOpenHelper;
    private final Handler mListenerHandler=null;
    private final Context context=new Context();
    Context getContext() { return context; }

    __PROVIDER_METHODS__

    static final class DatabaseHelper {
        final Context mContext;
        final SQLiteDatabase db = new SQLiteDatabase();
        final ResetHandler mWidgetHostResetHandler = null;
        static final String DOWNGRADE_SCHEMA_FILE = "unused";
        long mMaxScreenId, mMaxItemId;
        boolean checkedSchema, mFirstCreationEligible;
        static SQLiteDatabase openingDb;
        DatabaseHelper(Context context, Handler ignored, String name) { mContext=context; }
        __PRODUCTION_CONSTRUCTOR__
        void initIds() {}
        boolean tableExists(String name) { return table(getWritableDatabase(),name); }
        SQLiteDatabase getWritableDatabase() {
            openingDb=db;
            if (!checkedSchema) {
                checkedSchema=true;
                if (!table(db, Favorites.TABLE_NAME)) {
                    db.beginTransaction();
                    try { onCreate(db); db.setTransactionSuccessful(); }
                    finally { db.endTransaction(); }
                }
            }
            return db;
        }
        static boolean table(SQLiteDatabase db,String name) {
            try (Cursor c=db.rawQuery("SELECT 1 FROM sqlite_master WHERE type='table' AND name=?",
                                      new String[]{name})) {
                return c.moveToNext();
            }
        }
        long getDefaultUserSerial() { return 19; }
        long generateNewScreenId() { return ++mMaxScreenId; }
        long generateNewItemId() { return ++mMaxItemId; }
        long initializeMaxItemId(SQLiteDatabase db) { return 1; }
        void addFavoritesTable(SQLiteDatabase db, boolean optional) {
            db.execSQL("CREATE TABLE favorites (_id INTEGER PRIMARY KEY, profileId INTEGER,"
                    +" container INTEGER, screen INTEGER, cellX INTEGER, cellY INTEGER,"
                    +" spanX INTEGER, spanY INTEGER, rank INTEGER, itemType INTEGER,"
                    +" intent TEXT, title TEXT, modified INTEGER)");
        }
        void addWorkspacesTable(SQLiteDatabase db, boolean optional) {
            db.execSQL("CREATE TABLE workspaceScreens (_id INTEGER PRIMARY KEY, screenRank INTEGER)");
        }
        WidgetHost newLauncherWidgetHost() { return new WidgetHost(); }
        __DATABASE_METHODS__
        void exerciseFailedUpgradeTail(SQLiteDatabase db) { __UPGRADE_TAIL__ }
    }
}
// Keep the optional path on its production-disabled setting. Its typed store is not under test.
final class CompanionTopologyActivation { static final boolean ENABLED=false; }
final class CompanionTopologyRuntime {
    static void afterWorkspacePrepared(Context context,LauncherProvider.DatabaseHelper helper,boolean fresh) {
        if (HomeDefaults.unavailable) throw new AssertionError("unavailable workspace published");
    }
}
final class Handler {}
final class LauncherFiles { static final String LAUNCHER_DB="fixture"; }
final class ResetHandler { void sendEmptyMessage(int what) {} }
final class ChangeListenerWrapper { static final int MSG_APP_WIDGET_HOST_RESET=1; }
final class WidgetHost { void deleteHost() { throw new AssertionError("Unexpected host call"); } }
final class Log {
    static void e(String a,String b) {}
    static void d(String a,String b) {}
    static void d(String a,String b,Exception c) {}
    static void w(String a,String b) {}
}
final class Trace {
    static void beginSection(String s) {}
    static void endSection() {}
}
final class UserHandle {}
final class ManagedProfileHeuristic {
    static void processAllUsers(java.util.List<?> x, Context c) {}
}
final class SQLiteTransaction implements AutoCloseable {
    final SQLiteDatabase db;
    SQLiteTransaction(SQLiteDatabase db) { this.db=db; db.beginTransaction(); }
    void commit() { db.setTransactionSuccessful(); }
    public void close() { db.endTransaction(); }
}
final class DbDowngradeHelper {
    static DbDowngradeHelper parse(java.io.File file) { throw new IllegalStateException("fixture"); }
    void onDowngrade(SQLiteDatabase db,int oldV,int nextV) {}
}
final class RestoreDbTask {
    static boolean pending, ok;
    static boolean isPending(Context c) { return pending; }
    static boolean performRestore(LauncherProvider.DatabaseHelper helper) {
        helper.getWritableDatabase();
        return ok;
    }
    static void setPending(Context c,boolean value) { pending=value; }
}
'''
provider=provider.replace("__PROVIDER_METHODS__","\n".join(method(source,x)
    for x in ("protected synchronized void createDbIfNotExists()", "private void clearFlagEmptyDbCreated()",
              "synchronized private boolean loadDefaultFavoritesIfNecessary()")).replace(
                  "synchronized private boolean loadDefaultFavoritesIfNecessary()", "synchronized boolean loadDefaultFavoritesIfNecessary()"))
provider=provider.replace("__PRODUCTION_CONSTRUCTOR__",method(source,
    "DatabaseHelper(Context context, Handler widgetHostResetHandler)"))
provider=provider.replace("__DATABASE_METHODS__","\n".join(method(source,x)
    for x in ("public void onCreate(SQLiteDatabase db)", "private void createWorkspaceTables(",
              "protected void onEmptyDbCreated()", "public void createEmptyDB(SQLiteDatabase db)",
              "public void onDowngrade(SQLiteDatabase db")))
provider=provider.replace("__UPGRADE_TAIL__",fallback)

driver=r'''package com.android.launcher3;
import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
final class NativeFirstCreationProbe {
    static SQLiteDatabase db;
    static final String MARKER="desktop_first_creation_v1";
    static boolean has(SQLiteDatabase db, String table) {
        return LauncherProvider.DatabaseHelper.table(db,table);
    }
    static void require(boolean b,String why) { if(!b)throw new AssertionError(why); }
    static void recordFlag(boolean value) {
        // onCreate may reach the flag while the native database transaction is still open.
        SQLiteDatabase writing=LauncherProvider.DatabaseHelper.openingDb;
        transitions.add((value ? "set:" : "clear:")+has(writing,MARKER));
    }
    static final java.util.List<String> transitions=new java.util.ArrayList<>();
    public static void main(String[] args) {
        String test=args[0];
        Context context=new Context();
        LauncherProvider p=new LauncherProvider();
        LauncherProvider.provider=p;
        if (test.equals("pending-new-file")) RestoreDbTask.pending=true;
        Context.databaseExisted=test.equals("preexisting-zero-version");
        if (test.equals("specialized-helper")) {
            p.mOpenHelper=new LauncherProvider.DatabaseHelper(context,null,"alternate");
        } else {
            p.createDbIfNotExists();
        }
        db=p.mOpenHelper.getWritableDatabase();
        if (test.equals("pending-new-file")) {
            require(transitions.equals(java.util.Arrays.asList("set:false","set:false")),
                    "pending-open flag order " + transitions);
        } else {
            String expectedFlag=(test.equals("preexisting-zero-version")
                    || test.equals("specialized-helper")) ? "set:false" : "set:true";
            require(transitions.equals(java.util.Arrays.asList(expectedFlag)),
                    "database creation flag order "+transitions);
        }
        switch(test) {
            case "downgrade": p.mOpenHelper.onDowngrade(db,28,27); break;
            case "upgrade": p.mOpenHelper.exerciseFailedUpgradeTail(db); break;
            case "explicit-recreate": p.mOpenHelper.createEmptyDB(db); break;
            case "restore-fall-back":
            case "restore-success":
                db.close();
                RestoreDbTask.pending=true;
                RestoreDbTask.ok=test.equals("restore-success");
                LauncherProvider.provider=p=new LauncherProvider();
                p.createDbIfNotExists();
                db=p.mOpenHelper.getWritableDatabase();
                require(!RestoreDbTask.pending,"pending restore not cleared");
                break;
        }
        boolean genuine=test.equals("fresh")||test.equals("fault-and-retry")||test.startsWith("catalog-");
        require(has(db,MARKER)==genuine,"wrong provenance after native "+test);
        int selected=DesktopGridStore.startupProfile(context);
        require(selected==(genuine?ClassicGridProfile.FIRST_USE:0),"wrong startup "+selected);
        LauncherAppState.profile=new InvariantDeviceProfile(selected);
        if(test.startsWith("catalog-")) {
            HomeDefaults.unavailable=true;
            require(!p.loadDefaultFavoritesIfNecessary(),"provider published an unavailable catalog");
            require(has(db,MARKER)&&Utilities.emptyFlag,"unavailable catalog consumed setup");
            require(transitions.equals(java.util.Arrays.asList("set:true")),
                    "unavailable catalog cleared the preference");
            if(test.equals("catalog-edited")) {
                db.execSQL("INSERT INTO workspaceScreens (_id,screenRank) VALUES (1000,0)");
            }
            db.close();
            HomeDefaults.unavailable=false;
            LauncherProvider.provider=p=new LauncherProvider();
            p.createDbIfNotExists();
            db=p.mOpenHelper.getWritableDatabase();
            require(DesktopGridStore.startupProfile(context)==(test.equals("catalog-edited")
                    ? 0 : ClassicGridProfile.FIRST_USE),"cold profile ignored current rows");
            LauncherAppState.profile=new InvariantDeviceProfile(DesktopGridStore.startupProfile(context));
        }
        if(test.equals("fault-and-retry")) {
            db.execSQL("CREATE TABLE desktop_grid_v1(id INTEGER PRIMARY KEY,profile INTEGER)");
            db.execSQL("CREATE TRIGGER deny_marker BEFORE INSERT ON desktop_grid_v1"
                    +" BEGIN SELECT RAISE(ABORT,'fixture'); END");
            require(!p.loadDefaultFavoritesIfNecessary(),"native provider reported failed seed ready");
            require(has(db,MARKER)&&Utilities.emptyFlag,"failed seed consumed marker or flag");
            db.close(); // New connection sees only committed state.
            LauncherProvider.provider=p=new LauncherProvider();
            p.createDbIfNotExists();
            db=p.mOpenHelper.getWritableDatabase();
            require(DesktopGridStore.startupProfile(context)==ClassicGridProfile.FIRST_USE,
                    "cold seed could not retry");
            db.execSQL("DROP TRIGGER deny_marker");
        }
        require(p.loadDefaultFavoritesIfNecessary(),"provider did not complete fixture workspace");
        if(test.equals("catalog-edited")) {
            require(HomeDefaults.calls==1,"recovery reseeded a manually established page");
            try(android.database.Cursor c=db.rawQuery("SELECT _id FROM workspaceScreens",new String[0])) {
                require(c.moveToNext()&&c.getLong(0)==1000&&!c.moveToNext(),"lost manual ordinary page");
            }
            try(android.database.Cursor c=db.rawQuery("SELECT _id FROM favorites",new String[0])) {
                require(!c.moveToNext(),"new favorites appeared after manual edit");
            }
        }
        require(!has(db,MARKER)&&!Utilities.emptyFlag,"success did not consume marker and flag");
        require(transitions.get(transitions.size()-1).equals("clear:false"),
                "flag clear preceded marker transaction");
        db.close();
        LauncherProvider.provider=p=new LauncherProvider();
        require(DesktopGridStore.startupProfile(context)==((genuine&&!test.equals("catalog-edited"))?2:0),"wrong cold successful ID");
        p.mOpenHelper.db.close();
        System.out.println(test+" PASS");
    }
}
'''
files=bridge_files()
files[PACKAGE+"LauncherProvider.java"]=provider
files[PACKAGE+"NativeFirstCreationProbe.java"]=driver
ctx="src/android/content/Context.java"
files[ctx]=files[ctx].replace("    public Resolver", r'''    public static boolean databaseExisted;
    public java.io.File getFileStreamPath(String p) { return new java.io.File(p); }
    public java.io.File getDatabasePath(String p) {
        return new java.io.File(p) {
            @Override public boolean exists() { return databaseExisted; }
        };
    }
    public Resolver''',1)
p=(ROOT/"tests/analysis/FirstUseDesktopStoreProbe.java.in").read_text()
p=p.replace("    static InvariantDeviceProfile profile;",
            "    static final boolean PROFILE_STARTUP=false;\n    static InvariantDeviceProfile profile;")
p=p.replace("    static boolean emptyFlag;",r'''    static boolean emptyFlag;
    boolean requested;
    Utilities edit() { return this; }
    Utilities putBoolean(String key,boolean value) { requested=value; return this; }
    Utilities remove(String key) { requested=false; return this; }
    boolean commit() {
        NativeFirstCreationProbe.recordFlag(requested);
        emptyFlag=requested;
        return true;
    }''')
files[PACKAGE+"ProfileOwnerDoubles.java"]=p[:p.index("final class FirstUseDesktopStoreProbe")] + p[p.index("// Resource, profile"):]
for n in APP_FILES: files[PACKAGE+n+".java"]=(APP/(n+".java")).read_text()
java=shutil.which("java")
with tempfile.TemporaryDirectory(prefix="first-creation-provider-") as work:
    root=Path(work)
    for name,content in files.items():
        path=root/name; path.parent.mkdir(parents=True,exist_ok=True); path.write_text(content)
    (root/"classes").mkdir()
    subprocess.run([java,"-m","jdk.compiler/com.sun.tools.javac.Main","-source","8","-target","8",
                   "-Xlint:-options","-d","classes",*map(str,(root/"src").rglob("*.java"))],
                   check=True,cwd=root)
    for case in ("fresh","preexisting-zero-version","specialized-helper","upgrade","downgrade",
                 "explicit-recreate","restore-fall-back","restore-success","pending-new-file",
                 "fault-and-retry","catalog-retry","catalog-edited"):
        subprocess.run([java,"-cp","classes","-Dtest.sqlite.python="+sys.executable,
                        "-Dtest.sqlite.bridge="+str(root/"bridge.py"),
                        "-Dtest.sqlite.path="+str(root/(case+".sqlite")),
                        "com.android.launcher3.NativeFirstCreationProbe",case],check=True,cwd=root)
