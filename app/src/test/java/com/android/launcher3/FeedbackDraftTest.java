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
                    String[] data = new String[1];
                    return Proxy.newProxyInstance(getClass().getClassLoader(),
                            new Class<?>[]{SharedPreferences.Editor.class}, (ed, op, values) -> {
                                switch (op.getName()) {
                                    case "putString":
                                    case "remove":
                                        assertEquals(FeedbackDraftStore.KEY, values[0]);
                                        data[0] = values.length == 1 ? null : (String) values[1];
                                        return ed;
                                    case "commit":
                                        writes++;
                                        if (data[0] == null) memory.remove(FeedbackDraftStore.KEY);
                                        else memory.put(FeedbackDraftStore.KEY, data[0]);
                                        if (failures > 0) { failures--; return false; }
                                        disk.putAll(memory);
                                        if (data[0] == null) disk.remove(FeedbackDraftStore.KEY);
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
        assertNull(FeedbackDraftStore.read(prefs));
        assertEquals(FeedbackDraftStore.Result.UNCHANGED, FeedbackDraftStore.commit(
                prefs, null, FeedbackDraft.from(null)));
        assertEquals(0, writes);
        FeedbackDraft local = new FeedbackDraft(1, 7, "fixture");
        assertEquals(FeedbackDraftStore.Result.SAVED, FeedbackDraftStore.commit(prefs, null, local));
        memory.clear();
        memory.putAll(disk);
        assertEquals(local.encode(), FeedbackDraftStore.read(prefs()));
        assertEquals(1, writes);
    }

    @Test public void discardAndStaleOwnerKeepExactOwnership() {
        SharedPreferences prefs = prefs();
        FeedbackDraft local = new FeedbackDraft(1, 7, "fixture");
        assertEquals(FeedbackDraftStore.Result.SAVED, FeedbackDraftStore.commit(prefs, null, local));
        assertEquals(FeedbackDraftStore.Result.STALE, FeedbackDraftStore.commit(prefs, null, null));
        assertEquals(FeedbackDraftStore.Result.STALE, FeedbackDraftStore.commit(prefs, null, FeedbackDraft.from(null)));
        assertEquals(local.encode(), disk.get(FeedbackDraftStore.KEY));
        assertEquals(1, writes);
        assertEquals(FeedbackDraftStore.Result.SAVED, FeedbackDraftStore.commit(prefs, local.encode(), null));
        assertTrue(disk.isEmpty());
    }

    @Test public void failedSaveRollsBackWithoutReportingSuccess() {
        SharedPreferences prefs = prefs();
        FeedbackDraft local = new FeedbackDraft(1, 7, "fixture");
        failures = 1;
        assertEquals(FeedbackDraftStore.Result.FAILED, FeedbackDraftStore.commit(prefs, null, local));
        assertNull(FeedbackDraftStore.read(prefs));
        assertTrue(disk.isEmpty());
        failures = 2;
        assertEquals(FeedbackDraftStore.Result.UNCERTAIN, FeedbackDraftStore.commit(prefs, null, local));
        assertNull(FeedbackDraftStore.read(prefs));
        assertTrue(disk.isEmpty());
    }
}
