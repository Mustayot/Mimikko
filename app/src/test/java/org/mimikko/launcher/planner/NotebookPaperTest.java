package org.mimikko.launcher.planner;

import android.content.SharedPreferences;
import org.junit.Test;

import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.Map;

import static org.junit.Assert.*;

public final class NotebookPaperTest {
    private final Map<String, Object> memory = new HashMap<>();
    private final Map<String, Object> disk = new HashMap<>();
    private int writes;
    private int failures;

    private SharedPreferences prefs() {
        return (SharedPreferences) Proxy.newProxyInstance(getClass().getClassLoader(),
                new Class<?>[]{SharedPreferences.class}, (proxy, method, args) -> {
                    if (method.getName().equals("getAll")) return new HashMap<>(memory);
                    if (!method.getName().equals("edit")) throw new AssertionError(method);
                    Object[] update = new Object[1];
                    return Proxy.newProxyInstance(getClass().getClassLoader(),
                            new Class<?>[]{SharedPreferences.Editor.class}, (edit, op, values) -> {
                                switch (op.getName()) {
                                    case "remove":
                                    case "putString":
                                        assertEquals(NotebookPaper.KEY, values[0]);
                                        update[0] = values.length == 1 ? null : values[1];
                                        return edit;
                                    case "commit":
                                        if (update[0] == null) memory.remove(NotebookPaper.KEY);
                                        else memory.put(NotebookPaper.KEY, update[0]);
                                        writes++;
                                        if (failures > 0) {
                                            failures--;
                                            return false;
                                        }
                                        disk.clear();
                                        disk.putAll(memory);
                                        return true;
                                    default: throw new AssertionError(op);
                                }
                            });
                });
    }

    @Test public void selectionAndDiscardNeverWriteAndDefaultStaysImplicit() {
        SharedPreferences prefs = prefs();
        assertEquals(NotebookPaper.DEFAULT, new NotebookPaper.Draft(prefs).selected());
        NotebookPaper.Draft canceled = new NotebookPaper.Draft(prefs);
        canceled.choose(NotebookPaper.BLUE);
        assertEquals(NotebookPaper.DEFAULT, new NotebookPaper.Draft(prefs).selected());
        assertEquals(NotebookPaper.Result.UNCHANGED, new NotebookPaper.Draft(prefs).confirm(prefs));
        assertEquals(0, writes);
    }

    @Test public void confirmPublishesToNewOwnerAndColdReopenOnlyOnce() {
        memory.put(Notebook.PREF, 1);
        SharedPreferences prefs = prefs();
        NotebookPaper.Draft checked = new NotebookPaper.Draft(prefs);
        checked.choose(NotebookPaper.PINK);
        assertEquals(NotebookPaper.Result.SAVED, checked.confirm(prefs));
        assertEquals(NotebookPaper.PINK, new NotebookPaper.Draft(prefs).selected());
        memory.clear();
        memory.putAll(disk);
        assertEquals(NotebookPaper.PINK, new NotebookPaper.Draft(prefs()).selected());
        assertEquals(1, memory.get(Notebook.PREF));
        assertEquals(1, writes);
    }

    @Test public void concurrentSheetCannotOverwriteCurrentChoice() {
        SharedPreferences prefs = prefs();
        NotebookPaper.Draft stale = new NotebookPaper.Draft(prefs);
        NotebookPaper.Draft winner = new NotebookPaper.Draft(prefs);
        winner.choose(NotebookPaper.BLUE);
        assertEquals(NotebookPaper.Result.SAVED, winner.confirm(prefs));
        stale.choose(NotebookPaper.PINK);
        assertEquals(NotebookPaper.Result.STALE, stale.confirm(prefs));
        assertEquals("10002", disk.get(NotebookPaper.KEY));
        assertEquals(1, writes);
    }

    @Test public void absentUnsupportedAndMalformedKeysAreNotRewrittenOnRead() {
        SharedPreferences prefs = prefs();
        for (Object raw : new Object[]{"10012", "member", 42, null}) {
            memory.put(NotebookPaper.KEY, raw);
            NotebookPaper.Draft sheet = new NotebookPaper.Draft(prefs);
            assertEquals(NotebookPaper.DEFAULT, sheet.selected());
            assertEquals(NotebookPaper.Result.UNCHANGED, sheet.confirm(prefs));
            assertEquals(raw, memory.get(NotebookPaper.KEY));
        }
        assertEquals(0, writes);
    }

    @Test public void commitFailureRollsBackAbsentOrExplicitPriorValue() {
        SharedPreferences prefs = prefs();
        for (Object old : new Object[]{null, "10002", "10012"}) {
            memory.clear();
            if (old != null) memory.put(NotebookPaper.KEY, old);
            NotebookPaper.Draft sheet = new NotebookPaper.Draft(prefs);
            sheet.choose(NotebookPaper.PINK);
            failures = 1;
            assertEquals(NotebookPaper.Result.FAILED, sheet.confirm(prefs));
            assertEquals(old, disk.get(NotebookPaper.KEY));
            assertEquals(old, memory.get(NotebookPaper.KEY));
        }
    }

    @Test public void failedRollbackIsNotAReportedSave() {
        SharedPreferences prefs = prefs();
        NotebookPaper.Draft sheet = new NotebookPaper.Draft(prefs);
        sheet.choose(NotebookPaper.BLUE);
        failures = 2;
        assertEquals(NotebookPaper.Result.UNCERTAIN, sheet.confirm(prefs));
        assertFalse(disk.containsKey(NotebookPaper.KEY));
        assertEquals(NotebookPaper.DEFAULT, new NotebookPaper.Draft(prefs).selected());
    }
}
