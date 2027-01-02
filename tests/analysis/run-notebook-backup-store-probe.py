#!/usr/bin/env python3
"""Actual Notes copy transaction over SQLite using synthetic Android/Resolver-free inputs."""
from pathlib import Path
import argparse
import json
import os
import re
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
HERE = Path(__file__).resolve().parent
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"
ANDROID = {
    "android/content/Context.java": "package android.content; public final class Context {}",
    "android/content/ContentValues.java": """package android.content;
        public class ContentValues extends java.util.LinkedHashMap<String,Object> { }""",
    "android/database/Cursor.java": """package android.database;
        import java.sql.*;
        public final class Cursor implements AutoCloseable {
            private final PreparedStatement query;
            private final ResultSet rows;
            public Cursor(PreparedStatement query, ResultSet rows) { this.query=query; this.rows=rows; }
            public boolean moveToNext() { try { return rows.next(); } catch(SQLException e){throw bad(e);} }
            public boolean moveToFirst() { return moveToNext(); }
            public long getLong(int col) { try { return rows.getLong(col+1); } catch(SQLException e){throw bad(e);} }
            public int getInt(int col) { return (int)getLong(col); }
            public String getString(int col) { try {return rows.getString(col+1);}catch(SQLException e){throw bad(e);} }
            public boolean isNull(int col) { return getString(col)==null; }
            public void close() { try {rows.close(); query.close();} catch(SQLException e){throw bad(e);} }
            private static RuntimeException bad(SQLException e){ return new IllegalStateException(e); }
        }""",
    "android/database/DatabaseUtils.java": """package android.database;
        import android.database.sqlite.SQLiteDatabase;
        public final class DatabaseUtils {
            public static long queryNumEntries(SQLiteDatabase db,String table) {
                return longForQuery(db,"SELECT count(*) FROM "+table,null);
            }
            public static long longForQuery(SQLiteDatabase db,String sql,String[] args) {
                try(Cursor c=db.rawQuery(sql,args)) { if(!c.moveToNext())throw new IllegalStateException();return c.getLong(0); }
            }
        }""",
    "android/database/sqlite/SQLiteDatabase.java": """package android.database.sqlite;
        import android.database.Cursor;
        import android.content.ContentValues;
        import java.nio.file.Path;
        import java.sql.*;
        import java.util.*;
        public final class SQLiteDatabase implements AutoCloseable {
            private final Connection db;
            private boolean accepted;
            private SQLiteDatabase(Connection db){this.db=db;}
            public static SQLiteDatabase open(Path path)throws Exception {
                Class.forName("org.sqlite.JDBC");
                return new SQLiteDatabase(DriverManager.getConnection("jdbc:sqlite:"+path));
            }
            public int getVersion(){try(Cursor c=rawQuery("PRAGMA user_version",null)){c.moveToNext();return c.getInt(0);}}
            public void execSQL(String sql){try(Statement s=db.createStatement()){s.execute(sql);}catch(SQLException e){throw bad(e);}}
            public Cursor rawQuery(String sql,String[] args) {
                try {PreparedStatement ps=db.prepareStatement(sql);params(ps,args,0);return new Cursor(ps,ps.executeQuery());}
                catch(SQLException e){throw bad(e);}
            }
            public void beginTransaction(){beginTransactionNonExclusive();}
            public void beginTransactionNonExclusive(){try{accepted=false;db.setAutoCommit(false);}catch(SQLException e){throw bad(e);}}
            public void setTransactionSuccessful(){accepted=true;}
            public void endTransaction(){try{if(accepted)db.commit();else db.rollback();db.setAutoCommit(true);}catch(SQLException e){throw bad(e);}}
            public long insertOrThrow(String table,String unused,ContentValues values){
                String marks=String.join(",",Collections.nCopies(values.size(),"?"));
                write("INSERT INTO "+table+"("+String.join(",",values.keySet())+") VALUES("+marks+")",values,null);
                try(Cursor c=rawQuery("SELECT last_insert_rowid()",null)){c.moveToNext();return c.getLong(0);}
            }
            public int update(String table,ContentValues values,String where,String[] args){
                List<String> fields=new ArrayList<>();
                for(String key:values.keySet())fields.add(key+"=?");
                return write("UPDATE "+table+" SET "+String.join(",",fields)+" WHERE "+where,values,args);
            }
            public int delete(String table,String where,String[] args){return write("DELETE FROM "+table+" WHERE "+where,null,args);}
            private int write(String sql,ContentValues values,String[] args){
                try(PreparedStatement ps=db.prepareStatement(sql)){int i=0;
                    if(values!=null)for(Object v:values.values())ps.setObject(++i,v);
                    params(ps,args,i);return ps.executeUpdate();
                }catch(SQLException e){throw bad(e);}
            }
            private static void params(PreparedStatement ps,String[] args,int i)throws SQLException {
                if(args!=null)for(String value:args)ps.setString(++i,value);
            }
            @Override public void close(){try{db.close();}catch(SQLException e){throw bad(e);}}
            private static RuntimeException bad(SQLException e){return new IllegalStateException(e);}
        }""",
}

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("--sqlite-jdbc", type=Path, required=True)
parser.add_argument("--json", type=Path, required=True)
args = parser.parse_args()
dependencies = os.pathsep.join(str(path.resolve(strict=True)) for path in (args.sqlite_jdbc, args.json))
source = (PLANNER / "Planner.java").read_text(encoding="utf-8")
version = re.search(r'super\(context, "planner\.db", null, (\d+)\);', source).group(1)
schema = source.split('db.execSQL("CREATE TABLE entries ', 1)[1].split(');', 1)[0]
schema = "CREATE TABLE entries " + "".join(re.findall(r'"([^"]*)"', '"' + schema))
with tempfile.TemporaryDirectory(prefix="mimikko-notes-sqlite-") as work:
    directory = Path(work)
    stubs = []
    for name, content in ANDROID.items():
        path = directory / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(content, encoding="utf-8")
        stubs.append(path)
    probe = directory / "NotebookBackupStoreProbe.java"
    # Reuse the original store assertions, but give both probes the same exact production
    # Planner admission/dispatch methods. The Context, lock metadata and SQLite APIs are peers.
    old_probe = (HERE / "NotebookBackupStoreProbe.java.in").read_text()
    stub = "final class Planner {\n    static final class StaleEdit extends IllegalStateException { }\n}"
    if old_probe.count(stub) != 1:
        raise AssertionError("Original synthetic Planner peer changed")
    probe.write_text(old_probe.replace(stub, "")
                     .replace("$JOURNAL_VERSION", version)
                     .replace("$SCHEMA", json.dumps(schema)), encoding="utf-8")
    managed = directory / "ManagedNotesSqliteProbe.java"
    methods = source[source.index("    static final class NotesExportBlocked"):
                     source.index("    private static boolean noteKind")]
    managed.write_text((HERE / "ManagedNotesSqliteProbe.java.in").read_text()
                       .replace("$PLANNER_METHODS", methods)
                       .replace("$JOURNAL_VERSION", version)
                       .replace("$SCHEMA", json.dumps(schema)), encoding="utf-8")
    # The notebook and roster share the actual entries table. Exercise Custom row
    # authorship and generation ownership on separate, cold-opened SQLite files.
    def member(signature, unit=source):
        start = unit.index(signature)
        return unit[start:unit.index("\n    }", start) + 6]

    subset = ("    synchronized void saveWithTone(", "    synchronized List<Reminder> entries()", "    private static boolean noteKind(",
              "    synchronized void saveTask(", "    synchronized void skip(", "    synchronized void toggle(",
              "    private void write(", "    private long write(Reminder old, Reminder next, String document, int parent)",
              "    private long write(Reminder old, Reminder next, String document, int parent, AlarmTone tone)",
              "    private String[] key(", "    private boolean set(")
    subset += ("    static final class NoteChallenge", "    synchronized NoteChallenge noteChallenge(",
               "    private static boolean allowed(", "    private void requireNotebookParent(",
               "    private void requireNotebookFile(", "    synchronized boolean canOpenNotebookFolder(",
               "    synchronized NoteDocument readNote(Reminder item, NotebookLockIndex.Visit visit)",
               "    synchronized Reminder saveNote(Reminder old, NoteDocument doc, FolderIndex.Folder folder)",
               "    synchronized Reminder saveNote(Reminder old, NoteDocument doc, FolderIndex.Folder folder,")
    memo = directory / "MemoClearSqliteProbe.java"
    memo.write_text((HERE / "MemoClearSqliteProbe.java.in").read_text()
                    .replace("$EDITOR_SAVE", member("    private boolean save()", (PLANNER / "NoteEditor.java").read_text()))
                    .replace("$DESCRIPTION", member("    static String description(", (PLANNER / "NotebookRows.java").read_text()))
                    .replace("$SCHEMA", json.dumps(schema))
                    .replace("$JOURNAL_VERSION", version), encoding="utf-8")
    custom = directory / "CustomScheduleSqliteProbe.java"
    custom.write_text((HERE / "CustomScheduleSqliteProbe.java.in").read_text()
                      .replace("$METHODS", "\n".join(member(sig) for sig in subset)
                               .replace("System.currentTimeMillis()", "clock"))
                      .replace("$SCHEMA", json.dumps(schema)), encoding="utf-8")
    names = ("NotebookArchive", "NotebookBackupStore", "FolderStore", "FolderIndex",
             "NoteDocument", "TodoDocument", "TodoCodec", "Notebook", "Reminder", "Recurrence", "Roster",
             "ManagedNotesBackup", "ManagedNotesArchive", "NotebookBackupFiles", "NotebookLockIndex",
             "ScheduleDraft", "AlarmTone", "AlarmAction")
    subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-encoding", "UTF-8",
                    "-cp", dependencies, "-d", work, *[str(PLANNER / (name + ".java")) for name in names],
                    *map(str, [probe, managed, custom, memo, *stubs])], check=True)
    subprocess.run(["java", "-cp", work + os.pathsep + dependencies,
                    "org.mimikko.launcher.planner.NotebookBackupStoreProbe", str(directory / "synthetic.db")], check=True)
    subprocess.run(["java", "-cp", work + os.pathsep + dependencies,
                    "org.mimikko.launcher.planner.ManagedNotesSqliteProbe",
                    str(directory / "synthetic-managed.db")], check=True)
    subprocess.run(["java", "-cp", work + os.pathsep + dependencies,
                    "org.mimikko.launcher.planner.CustomScheduleSqliteProbe", str(directory)], check=True)
    subprocess.run(["java", "-cp", work + os.pathsep + dependencies,
                    "org.mimikko.launcher.planner.MemoClearSqliteProbe", str(directory / "memo-clear.db")], check=True)
