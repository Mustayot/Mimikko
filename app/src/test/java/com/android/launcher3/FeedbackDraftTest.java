package com.android.launcher3;

import android.content.SharedPreferences;
import org.junit.Test;

import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.Map;

import static org.junit.Assert.*;

public final class FeedbackDraftTest {
    private final Map<String, Object> memory = new HashMap<>(), disk = new HashMap<>();
    private int failures, writes;

    private SharedPreferences prefs() {
        return (SharedPreferences) Proxy.newProxyInstance(getClass().getClassLoader(),
                new Class<?>[]{SharedPreferences.class}, (prefs, method, args) -> {
                    if (method.getName().equals("getAll")) return new HashMap<>(memory);
                    if (!method.getName().equals("edit")) throw new AssertionError(method);
                    Map<String, Object> changes = new HashMap<>();
                    return Proxy.newProxyInstance(getClass().getClassLoader(),
                            new Class<?>[]{SharedPreferences.Editor.class}, (ed, op, values) -> {
                                switch (op.getName()) {
                                    case "putString":
                                    case "putLong":
                                    case "remove":
                                        changes.put((String) values[0], values.length == 1 ? null : values[1]);
                                        return ed;
                                    case "commit":
                                        writes++;
                                        changes.forEach((key, value) -> {
                                            if (value == null) memory.remove(key);
                                            else memory.put(key, value);
                                        });
                                        if (failures > 0) { failures--; return false; }
                                        disk.clear();
                                        disk.putAll(memory);
                                        return true;
                                    default: throw new AssertionError(op);
                                }
                            });
                });
    }

    @Test public void counterCountsUtf16AndNeverSplitsValidSupplementaryPair() {
        String bmp = new String(new char[499]).replace('\0', 'A');
        String pair = new String(Character.toChars(0x1F436));
        assertEquals(499, FeedbackDraft.bounded(bmp + pair, 500).length());
        assertEquals(500, FeedbackDraft.bounded(bmp.substring(1) + pair, 500).length());
        assertEquals(0, FeedbackDraft.allowance(pair, 0, 2, 1));
        assertEquals(2, FeedbackDraft.allowance(pair, 0, 2, 2));
        assertEquals(1, FeedbackDraft.allowance("A" + pair, 0, 3, 2));
        assertEquals(3, FeedbackDraft.allowance("|" + pair, 1, 3, 2));
        assertEquals(1, FeedbackDraft.allowance("|" + pair, 1, 3, 1));
        assertEquals(FeedbackDraft.LIMIT, new FeedbackDraft(0, -1, bmp + "xyz").text.length());
    }

    @Test public void encodingPreservesTextDelimitersWhitespaceAndHiddenModule() {
        FeedbackDraft from = FeedbackDraft.from(new FeedbackDraft(2, 17, "|a\n中文 ").encode());
        assertEquals("|a\n中文 ", from.text);
        assertEquals(17, from.module);
        assertFalse(from.moduleVisible());
        assertTrue(new FeedbackDraft(1, from.module, from.text).moduleVisible());
        assertEquals(FeedbackDraft.BUG, FeedbackDraft.from("unknown").type);
        assertEquals(-1, FeedbackDraft.from("1|18|a").module);
        assertEquals("a", FeedbackDraft.from("1|-1|a").text);
    }

    @Test public void freshReadNeverWritesAndOnlyLocalDraftSurvivesColdReopen() {
        SharedPreferences prefs = prefs();
        FeedbackDraftStore.Visit opened = FeedbackDraftStore.read(prefs);
        assertNull(memory.get(FeedbackDraftStore.KEY));
        assertEquals(FeedbackDraftStore.Result.UNCHANGED, FeedbackDraftStore.commit(
                prefs, opened, FeedbackDraft.from(null)));
        assertEquals(0, writes);
        FeedbackDraft local = new FeedbackDraft(1, 7, "fixture");
        assertEquals(FeedbackDraftStore.Result.SAVED, FeedbackDraftStore.commit(prefs, opened, local));
        memory.clear();
        memory.putAll(disk);
        assertEquals(local.encode(), FeedbackDraftStore.read(prefs()).draft().encode());
        assertEquals(1, writes);
    }

    @Test public void discardAndStaleOwnerKeepExactOwnership() {
        SharedPreferences prefs = prefs();
        FeedbackDraftStore.Visit stale = FeedbackDraftStore.read(prefs);
        FeedbackDraftStore.Visit opened = FeedbackDraftStore.read(prefs);
        FeedbackDraft local = new FeedbackDraft(1, 7, "fixture");
        assertEquals(FeedbackDraftStore.Result.SAVED, FeedbackDraftStore.commit(prefs, opened, local));
        assertEquals(FeedbackDraftStore.Result.STALE, FeedbackDraftStore.commit(prefs, stale, null));
        assertEquals(FeedbackDraftStore.Result.STALE, FeedbackDraftStore.commit(
                prefs, stale, FeedbackDraft.from(null)));
        assertEquals(local.encode(), disk.get(FeedbackDraftStore.KEY));
        assertEquals(1, writes);
        assertEquals(FeedbackDraftStore.Result.SAVED, FeedbackDraftStore.commit(prefs, opened, null));
        assertFalse(disk.containsKey(FeedbackDraftStore.KEY));
        assertEquals(FeedbackDraftStore.Result.STALE, FeedbackDraftStore.commit(prefs, stale, local));
    }

    @Test public void sameTextAfterAnInterveningChangeDoesNotReauthorizeAnOldOwner() {
        SharedPreferences prefs = prefs();
        FeedbackDraftStore.Visit writer = FeedbackDraftStore.read(prefs);
        FeedbackDraft original = new FeedbackDraft(0, -1, "original");
        assertEquals(FeedbackDraftStore.Result.SAVED, FeedbackDraftStore.commit(prefs, writer, original));
        FeedbackDraftStore.Visit retired = FeedbackDraftStore.read(prefs);
        assertEquals(FeedbackDraftStore.Result.SAVED, FeedbackDraftStore.commit(
                prefs, writer, new FeedbackDraft(0, -1, "changed")));
        assertEquals(FeedbackDraftStore.Result.SAVED, FeedbackDraftStore.commit(prefs, writer, original));
        assertEquals(FeedbackDraftStore.Result.STALE, FeedbackDraftStore.commit(prefs, retired, null));
        assertEquals("original", FeedbackDraftStore.read(prefs).draft().text);
        assertEquals(3, writes);
    }

    @Test public void failedSaveRollsBackWithoutReportingSuccess() {
        SharedPreferences prefs = prefs();
        FeedbackDraftStore.Visit opened = FeedbackDraftStore.read(prefs);
        FeedbackDraft local = new FeedbackDraft(1, 7, "fixture");
        failures = 1;
        assertEquals(FeedbackDraftStore.Result.FAILED, FeedbackDraftStore.commit(prefs, opened, local));
        assertTrue(memory.isEmpty());
        assertTrue(disk.isEmpty());
        failures = 2;
        assertEquals(FeedbackDraftStore.Result.UNCERTAIN, FeedbackDraftStore.commit(prefs, opened, local));
        assertTrue(memory.isEmpty());
        assertTrue(disk.isEmpty());
    }
}
