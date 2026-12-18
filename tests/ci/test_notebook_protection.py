"""Exact local PIN and lock-scope probes; only synthetic credentials and titles."""
from pathlib import Path
import re
import shutil
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[2]
PLANNER = ROOT / "app/src/main/java/org/mimikko/launcher/planner"


class NotebookProtectionTest(unittest.TestCase):
    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_pin_row_instance_and_folder_path_authorization(self):
        doubles = {
            "Context": '''package android.content;
                public class Context {
                    public static final int MODE_PRIVATE = 0;
                    private final SharedPreferences prefs = new SharedPreferences();
                    public SharedPreferences getSharedPreferences(String n, int m) { return prefs; }
                }''',
            "SharedPreferences": '''package android.content;
                public class SharedPreferences {
                    private final java.util.Map<String, Object> values = new java.util.HashMap<>();
                    public java.util.Map<String, ?> getAll() { return values; }
                    public boolean contains(String k) { return values.containsKey(k); }
                    public String getString(String k, String d) { return (String)values.getOrDefault(k,d); }
                    public int getInt(String k, int d) { return (Integer)values.getOrDefault(k,d); }
                    public long getLong(String k, long d) { return (Long)values.getOrDefault(k,d); }
                    public Editor edit() { return new Editor(); }
                    public class Editor {
                        java.util.Map<String, Object> staged = new java.util.HashMap<>();
                        public Editor putString(String k,String v) { staged.put(k,v); return this; }
                        public Editor putInt(String k,int v) { staged.put(k,v); return this; }
                        public Editor putLong(String k,long v) { staged.put(k,v); return this; }
                        public Editor remove(String k) { staged.put(k,null); return this; }
                        public boolean commit() {
                            staged.forEach((k,v) -> { if(v==null) values.remove(k); else values.put(k,v); });
                            return true;
                        }
                    }
                }''',
            "Base64": '''package android.util;
                public final class Base64 {
                    public static final int NO_WRAP=0;
                    public static byte[] decode(String s,int f) { return java.util.Base64.getDecoder().decode(s); }
                    public static String encodeToString(byte[] v,int f) { return java.util.Base64.getEncoder().encodeToString(v); }
                }''',
            "NotebookProtectionProbe": '''package org.mimikko.launcher.planner;
                import android.content.Context;
                import java.util.Arrays;
                public class NotebookProtectionProbe {
                    static void check(boolean yes) { if (!yes) throw new AssertionError(); }
                    public static void main(String[] args) {
                        Context context = new Context();
                        NotebookProtection state = new NotebookProtection(context);
                        String folder = NotebookLockIndex.folder(1), note = NotebookLockIndex.file(1);
                        check(!folder.equals(note) && !state.configured());
                        char[] pin = {'2','4','6','8'};
                        state.lock(folder,pin);
                        check(state.configured() && state.index().hasAny() && !state.index().contains(note));
                        check(!context.getSharedPreferences("",0).getAll().containsValue(new String(pin)));
                        check(!state.verify(new char[]{'0','0','0','0'}));
                        check(new NotebookProtection(context).verify(pin));
                        FolderIndex folders = new FolderIndex(Arrays.asList(
                            new FolderIndex.Folder(1,Notebook.MEMOS,1,"outer"),
                            new FolderIndex.Folder(2,1,1,"nested")));
                        NotebookLockIndex.Visit visit = new NotebookLockIndex.Visit();
                        check(!visit.admits(state.index().required(folders,note,2)));
                        visit.admit(state.index().required(folders,folder,Notebook.MEMOS));
                        check(visit.admits(state.index().required(folders,note,2)));
                        state.lock(note,null);
                        check(!visit.admits(state.index().required(folders,note,2)));
                        visit.admit(state.index().required(folders,note,2));
                        visit.retain(state.index().ancestors(folders,2));
                        check(!visit.admits(state.index().required(folders,note,2)));
                        state.unlock(folder); state.lock(folder,null);
                        check(!visit.admits(state.index().ancestors(folders,1)));
                        visit.close();
                        check(!visit.admits(state.index().ancestors(folders,2)));
                    }
                }''',
        }
        with tempfile.TemporaryDirectory() as temp:
            files = []
            for name, payload in doubles.items():
                f = Path(temp, name + ".java")
                f.write_text(payload, encoding="utf-8")
                files.append(f)
            for name in ("NotebookProtection", "NotebookLockIndex", "Notebook", "FolderIndex",
                         "Reminder", "Roster", "Recurrence"):
                files.append(PLANNER / (name + ".java"))
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", temp, *files],
                           check=True, timeout=30)
            subprocess.run(["java", "-cp", temp, "org.mimikko.launcher.planner.NotebookProtectionProbe"],
                           check=True, timeout=30)

    def test_planner_and_pause_boundaries_are_explicit(self):
        planner = (PLANNER / "Planner.java").read_text()
        for name in ("readNote", "readTodo", "saveNote", "saveTodo"):
            signature = rf"synchronized \w+ {name}\([^)]*NotebookLockIndex\.Visit visit\) \{{"
            match = re.search(signature, planner)
            self.assertIsNotNone(match, name)
            body = planner[match.end():].split("\n    }", 1)[0]
            self.assertIn("requireNotebookFile", body)
        self.assertIn("if (noteProtection.index().hasAny()) throw new java.io.IOException", planner)
        self.assertIn("consumeNotebookProof(expected)", planner)
        self.assertIn("notebookSearchFilter(db, all, locks)", planner)
        self.assertIn("CASE WHEN id IN (", planner)
        self.assertIn('DatabaseUtils.queryNumEntries(db, "entries")', planner)
        self.assertNotIn("entries().size() >= 128", planner)
        self.assertIn("notebook.pauseProtection();", (PLANNER / "PlannerActivity.java").read_text())
        view = (PLANNER / "NotebookView.java").read_text()
        self.assertIn("entry.locked ? activity.getString(R.string.book_locked)", view)
        self.assertIn("visit.reset();", view)
