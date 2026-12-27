"""Exact local PIN and lock-scope probes; only synthetic credentials and titles."""
from pathlib import Path
import re
import shutil
import sqlite3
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
                        check(!folder.equals(note) && !state.configured() && state.lockRevision() == 0);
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
                        long previous = state.lockRevision();
                        state.unlock(folder); state.lock(folder,null);
                        check(state.lockRevision() == previous + 1);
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

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_notes_document_export_keeps_window_and_picker_ownership(self):
        route = ROOT / "tests/analysis/run-notebook-document-output-probe.py"
        result = subprocess.run(["python3", "-B", route], cwd=ROOT,
                                capture_output=True, text=True, timeout=40)
        self.assertEqual(result.returncode, 0, result.stdout + result.stderr)
        self.assertRegex(result.stdout, r"M161 native Notes document output: [1-9][0-9]+ controls")

    @unittest.skipUnless(shutil.which("java"), "JDK required")
    def test_search_never_matches_protected_text_and_export_revalidates_exact_review(self):
        planner = (PLANNER / "Planner.java").read_text()
        extract = lambda first, last: planner[planner.index(first):planner.index(last)]
        probe_source = (ROOT / "tests/analysis/NotebookProtectionBoundariesProbe.java.in").read_text()
        output = (PLANNER / "NotebookBackupOutput.java").read_text()
        admission, = re.findall(r"(?m)^    (interface Admission \{[^\n]+\})$", output)
        probe_source = probe_source.replace("$OUTPUT_ADMISSION", admission)
        probe_source = probe_source.replace("$EXPORT", extract("    static final class NotesExportBlocked",
                                                                "    synchronized NotebookBackupStore.Offer"))
        probe_source = probe_source.replace("$FILTER", extract("    private static String notebookSearchFilter",
                                                                "    synchronized NoteDocument readNote"))
        with tempfile.TemporaryDirectory() as temp:
            probe = Path(temp) / "NotebookProtectionBoundariesProbe.java"
            probe.write_text(probe_source, encoding="utf-8")
            others = ("NotebookLockIndex", "NotebookBackupFiles", "NotebookArchive", "NoteDocument",
                      "TodoDocument", "Notebook", "FolderIndex", "Reminder", "Roster", "Recurrence")
            subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-d", temp,
                            probe, *[PLANNER / (name + ".java") for name in others]], check=True, timeout=30)
            result = subprocess.run(["java", "-cp", temp,
                "org.mimikko.launcher.planner.NotebookProtectionBoundariesProbe", temp],
                check=True, capture_output=True, text=True, timeout=30)
        locked, unlocked = result.stdout.splitlines()
        with sqlite3.connect(":memory:") as database:
            database.execute("CREATE TABLE entries (id INTEGER, kind TEXT, body TEXT)")
            all_note_text = [f"synthetic {index}" for index in range(1, 6)]
            database.executemany("INSERT INTO entries VALUES (?,?,?)", [
                (1, "NOTE", all_note_text[0]), (2, "TODO", all_note_text[1]),
                (3, "NOTE", all_note_text[2]), (4, "TODO", all_note_text[3]),
                (5, "TODO", all_note_text[4]), (6, "ROSTER", "outside Notebook")])
            matched = []
            def mark(pattern, title):
                matched.append(title)
                return pattern == "%%" or pattern == title
            database.create_function("like", 2, mark)
            self.assertEqual(database.execute("SELECT id FROM entries WHERE " + locked, ("%%",)).fetchall(), [(5,)])
            self.assertEqual(matched, [all_note_text[-1]])
            matched.clear()
            self.assertEqual(database.execute("SELECT id FROM entries WHERE " + locked,
                                               (all_note_text[0],)).fetchall(), [])
            self.assertEqual(matched, [all_note_text[-1]])
            matched.clear()
            self.assertEqual(database.execute("SELECT id FROM entries WHERE " + unlocked, ("%%",)).fetchall(),
                             [(i,) for i in range(1, 6)])
            self.assertEqual(matched, all_note_text)

    def test_planner_and_pause_boundaries_are_explicit(self):
        planner = (PLANNER / "Planner.java").read_text()
        for name in ("readNote", "readTodo", "saveNote", "saveTodo"):
            signature = rf"synchronized \w+ {name}\([^)]*NotebookLockIndex\.Visit visit\) \{{"
            match = re.search(signature, planner)
            self.assertIsNotNone(match, name)
            body = planner[match.end():].split("\n    }", 1)[0]
            self.assertIn("requireNotebookFile", body)
        self.assertIn("synchronized NotesExport notesBackupSnapshot()", planner)
        self.assertIn("synchronized NotebookBackupFiles.Saved commitNotesBackup(", planner)
        self.assertIn("if (noteProtection.index().hasAny()) throw new NotesExportBlocked()", planner)
        self.assertIn("offer.lockRevision != exportLockRevision()", planner)
        self.assertIn("files.save(offer.archive.encode(), owner)", planner)
        flow = (PLANNER / "NotebookBackupFlow.java").read_text()
        self.assertIn("ticket -> planner.commitNotesBackup(offer, files, ticket::publish)", flow)
        self.assertIn("synchronized void publish(NotebookBackupFiles.Publish mutation)", flow)
        self.assertIn("synchronized void retire()", flow)
        self.assertIn("consumeNotebookProof(expected)", planner)
        self.assertIn("notebookSearchFilter(db, all, locks)", planner)
        self.assertIn("CASE WHEN id IN (", planner)
        self.assertIn('DatabaseUtils.queryNumEntries(db, "entries")', planner)
        self.assertNotIn("entries().size() >= 128", planner)
        self.assertIn("notebook.pauseProtection();", (PLANNER / "PlannerActivity.java").read_text())
        view = (PLANNER / "NotebookView.java").read_text()
        self.assertIn("entry.locked ? activity.getString(R.string.book_locked)", view)
        self.assertIn("visit.reset();", view)
