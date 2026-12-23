package org.mimikko.launcher;

import static org.junit.Assert.*;

import android.content.SharedPreferences;
import java.lang.reflect.Proxy;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import org.junit.Test;

public final class LauncherInfoTest {
    private static final int YEAR = 2025;
    private final Map<String, Object> memory = new HashMap<>();
    private final Map<String, Object> disk = new HashMap<>();
    private int commits;
    private int failures;
    private final SharedPreferences prefs = (SharedPreferences) Proxy.newProxyInstance(
            getClass().getClassLoader(), new Class<?>[]{SharedPreferences.class}, (p, method, args) -> {
                if (method.getName().equals("getAll")) return new HashMap<>(memory);
                if (method.getName().equals("edit")) return editor();
                throw new AssertionError(method);
            });

    // Mirror commit's important failure case: memory can change before disk succeeds.
    private SharedPreferences.Editor editor() {
        Map<String, Object> changes = new HashMap<>();
        return (SharedPreferences.Editor) Proxy.newProxyInstance(getClass().getClassLoader(),
                new Class<?>[]{SharedPreferences.Editor.class}, (p, method, args) -> {
                    if (method.getName().equals("putString") || method.getName().equals("putInt")) {
                        changes.put((String) args[0], args[1]);
                        return p;
                    }
                    if (method.getName().equals("remove")) {
                        changes.put((String) args[0], null);
                        return p;
                    }
                    if (!method.getName().equals("commit")) throw new AssertionError(method);
                    for (String key : changes.keySet()) {
                        assertTrue(key.equals("key_launcher_name") || key.equals("key_career")
                                || key.equals("key_birthday") || key.equals(LauncherInfo.REGION)
                                || key.equals(LauncherInfo.GENDER) || key.equals(LauncherInfo.INTRODUCTION));
                    }
                    assertTrue(changes.containsKey("key_launcher_name"));
                    assertTrue(changes.containsKey("key_career"));
                    assertTrue(changes.containsKey("key_birthday"));
                    for (Map.Entry<String, Object> change : changes.entrySet()) {
                        if (change.getValue() == null) memory.remove(change.getKey());
                        else memory.put(change.getKey(), change.getValue());
                    }
                    commits++;
                    if (failures > 0) { failures--; return false; }
                    disk.clear();
                    disk.putAll(memory);
                    return true;
                });
    }

    private LauncherInfo seed() {
        memory.put("key_inited", true);
        memory.put("key_launcher_name", "Demo");
        memory.put("key_career", "STUDENT");
        memory.put("key_birthday", "2000年02月29日");
        memory.put("key_servant_pkg_version", 99);
        memory.put("key_local_id", "unrelated");
        disk.putAll(memory);
        return LauncherInfo.read(prefs, YEAR);
    }

    @Test public void requiresInitializedValidGuideFieldsAndNeverRepairsOnRead() {
        assertNull(LauncherInfo.read(prefs, YEAR));
        for (Object value : new Object[] {false, "true", null}) {
            seed();
            memory.put("key_inited", value);
            assertNull(LauncherInfo.read(prefs, YEAR));
        }
        for (Object date : new Object[] {"1900年02月29日", "2024年04月31日", "2024-02-29",
                "2026年01月01日", "1899年12月31日", 1234, null}) {
            seed();
            memory.put("key_birthday", date);
            assertNull(LauncherInfo.read(prefs, YEAR));
        }
        seed();
        memory.put("key_career", "OFFICE_WORKER");
        assertNull(LauncherInfo.read(prefs, YEAR));
        assertEquals(0, commits);
    }

    @Test public void discardAndCleanBackNeverWrite() {
        LauncherInfo original = seed();
        assertFalse(original.changed(" Demo ", original.career, original.date));
        assertTrue(original.changed("", original.career, original.date));
        assertTrue(original.changed("Demo", GuidePresenter.Career.SOHO, original.date));
        assertTrue(original.changed("Demo", original.career, LocalDate.of(2001, 1, 1)));
        assertEquals(LauncherInfo.Result.UNCHANGED, original.save(prefs,
                " Demo ", original.career, original.date, YEAR));
        assertEquals(0, commits);
        assertEquals(disk, memory);
    }

    @Test public void legacyPaddingIsNotAnEditAndSurvivesFailureOrUnrelatedSave() {
        seed();
        disk.put("key_launcher_name", " Demo ");
        memory.putAll(disk);
        LauncherInfo original = LauncherInfo.read(prefs, YEAR);
        assertEquals("Demo", original.name);
        assertFalse(original.changed(original.name, original.career, original.date));
        assertEquals(LauncherInfo.Result.UNCHANGED, original.save(prefs,
                " Demo ", original.career, original.date, YEAR));
        assertEquals(0, commits);
        failures = 1;
        assertEquals(LauncherInfo.Result.FAILED, original.save(prefs,
                "New", original.career, original.date, YEAR));
        assertEquals(" Demo ", memory.get("key_launcher_name"));
        assertEquals(" Demo ", disk.get("key_launcher_name"));
        assertEquals(LauncherInfo.Result.SAVED, original.save(prefs,
                "Demo", GuidePresenter.Career.OFFICE, original.date, YEAR));
        assertEquals(" Demo ", disk.get("key_launcher_name"));
        assertEquals("OFFICE", disk.get("key_career"));
    }

    @Test public void concurrentPaddingOnlyChangesAreNeverOverwritten() {
        LauncherInfo original = seed();
        memory.put("key_launcher_name", " Demo ");
        assertEquals(LauncherInfo.Result.STALE, original.save(prefs,
                "New", original.career, original.date, YEAR));
        LauncherInfo padded = LauncherInfo.read(prefs, YEAR);
        memory.put("key_launcher_name", "Demo");
        assertEquals(LauncherInfo.Result.STALE, padded.save(prefs,
                "New", padded.career, padded.date, YEAR));
        assertEquals(0, commits);
    }

    @Test public void profileNameIsNotTheGuideFieldOrAccountId() {
        LauncherInfo original = seed();
        LocalDate date = LocalDate.of(1994, 12, 31);
        assertEquals(LauncherInfo.Result.SAVED, original.save(prefs,
                " 12345678🌙 ", GuidePresenter.Career.OFFICE, date, YEAR));
        assertEquals(1, commits);
        memory.clear();
        memory.putAll(disk);
        LauncherInfo reopened = LauncherInfo.read(prefs, YEAR);
        assertEquals("12345678🌙", reopened.name);
        assertEquals(GuidePresenter.Career.OFFICE, reopened.career);
        assertEquals(date, reopened.date);
        assertEquals("1994年12月31日", disk.get("key_birthday"));
        assertEquals("unrelated", disk.get("key_local_id"));
        assertEquals(99, disk.get("key_servant_pkg_version"));
        assertEquals(true, disk.get("key_inited"));
    }

    @Test public void pickerLabelIsSeparateFromTheStoredCivilDay() {
        LauncherInfo original = seed();
        LauncherInfo.Birthday first = new LauncherInfo.Birthday(original.date, "2000年02月29日");
        assertSame(first, first.confirm(null, Locale.CHINA));
        assertSame(first, first.confirm(original.date, Locale.CHINA));
        LauncherInfo.Birthday chosen = first.confirm(LocalDate.of(1994, 12, 31), Locale.CHINA);
        assertEquals("1994-12-31", chosen.label);
        assertEquals("2000年02月29日", first.label);
        assertEquals(0, commits);
        LauncherInfo.Birthday restored = chosen.confirm(original.date, Locale.CHINA);
        assertEquals("2000-02-29", restored.label);
        assertFalse(original.changed(original.name, original.career, restored.date));
        assertEquals(LauncherInfo.Result.SAVED, original.save(prefs,
                original.name, original.career, chosen.date, YEAR));
        assertEquals("1994年12月31日", disk.get("key_birthday"));
    }

    @Test public void rejectsInvalidEditsAndStaleSnapshots() {
        LauncherInfo original = seed();
        assertEquals(LauncherInfo.Result.INVALID,
                original.save(prefs, "   ", original.career, original.date, YEAR));
        assertEquals(LauncherInfo.Result.INVALID,
                original.save(prefs, "A", original.career, LocalDate.of(2026, 1, 1), YEAR));
        memory.put("key_launcher_name", "Changed");
        assertEquals(LauncherInfo.Result.STALE,
                original.save(prefs, "B", original.career, original.date, YEAR));
        assertEquals("Changed", memory.get("key_launcher_name"));
        assertEquals(0, commits);
    }

    @Test public void failedSaveRestoresMemoryAndAllowsAnExplicitRetry() {
        LauncherInfo original = seed();
        failures = 1;
        assertEquals(LauncherInfo.Result.FAILED,
                original.save(prefs, "New", GuidePresenter.Career.SOHO, original.date, YEAR));
        assertEquals(2, commits);
        assertEquals(disk, memory);
        assertEquals("Demo", disk.get("key_launcher_name"));
        assertEquals("STUDENT", disk.get("key_career"));
        assertEquals(LauncherInfo.Result.SAVED,
                original.save(prefs, "New", GuidePresenter.Career.SOHO, original.date, YEAR));
        assertEquals("New", disk.get("key_launcher_name"));
    }

    @Test public void doubleFailureDoesNotClaimDurability() {
        LauncherInfo original = seed();
        failures = 2;
        assertEquals(LauncherInfo.Result.UNCERTAIN,
                original.save(prefs, "New", original.career, original.date, YEAR));
        assertEquals(2, commits);
        assertEquals("Demo", memory.get("key_launcher_name"));
    }
    @Test public void restoredDraftNeverWritesAndRejectsAChangedSnapshot() {
        LauncherInfo original = seed();
        LocalDate date = LocalDate.of(2024, 2, 29);
        String rev = original.revision();
        LauncherInfo.Draft draft = original.restoreDraft(rev, "", 2, date.toEpochDay(), YEAR);
        assertNotNull(draft);
        assertEquals("", draft.name);
        assertEquals(GuidePresenter.Career.SOHO, draft.career);
        assertEquals(date, draft.date);
        assertNull(original.restoreDraft(rev, "name", -1, date.toEpochDay(), YEAR));
        assertNull(original.restoreDraft(rev, "name", 2, Long.MAX_VALUE, YEAR));
        assertNull(original.restoreDraft(rev, "name", 2, LocalDate.of(2026, 1, 1).toEpochDay(), YEAR));
        memory.put("key_launcher_name", " Demo ");
        LauncherInfo current = LauncherInfo.read(prefs, YEAR);
        assertNull(current.restoreDraft(rev, "name", 2, date.toEpochDay(), YEAR));
        assertEquals(0, commits);
    }


    @Test public void optionalLocalChoicesRequireExplicitValuesAndDoNotTouchOtherFields() {
        LauncherInfo before = seed();
        assertEquals(0, before.gender());
        assertNull(before.region);
        assertEquals(LauncherInfo.Result.UNCHANGED, before.save(prefs, before.name, before.career,
                before.date, null, 0, YEAR));
        assertFalse(memory.containsKey(LauncherInfo.GENDER));
        assertFalse(memory.containsKey(LauncherInfo.REGION));

        memory.put(LauncherInfo.GENDER, 11);
        before = LauncherInfo.read(prefs, YEAR);
        assertEquals(0, before.gender());
        assertEquals(LauncherInfo.Result.SAVED, before.save(prefs, "Edited", before.career,
                before.date, "西安", 0, YEAR));
        assertEquals(11, disk.get(LauncherInfo.GENDER));
        assertEquals("西安", disk.get(LauncherInfo.REGION));
        assertEquals(99, disk.get("key_servant_pkg_version"));
        assertEquals("unrelated", disk.get("key_local_id"));
        before = LauncherInfo.read(prefs, YEAR);
        assertEquals(LauncherInfo.Result.SAVED, before.save(prefs, before.name, before.career,
                before.date, null, 2, YEAR));
        assertEquals(2, LauncherInfo.read(prefs, YEAR).gender());
        assertEquals("西安", LauncherInfo.read(prefs, YEAR).region);
    }

    @Test public void optionalFieldRollbackPreservesMissingAndOpaqueValues() {
        seed();
        memory.put(LauncherInfo.GENDER, 8);
        disk.putAll(memory);
        LauncherInfo before = LauncherInfo.read(prefs, YEAR);
        failures = 1;
        assertEquals(LauncherInfo.Result.FAILED, before.save(prefs, before.name, before.career,
                before.date, "杭州", 1, YEAR));
        assertEquals(2, commits);
        assertFalse(memory.containsKey(LauncherInfo.REGION));
        assertFalse(disk.containsKey(LauncherInfo.REGION));
        assertEquals(8, memory.get(LauncherInfo.GENDER));
        assertEquals(8, disk.get(LauncherInfo.GENDER));
    }

    @Test public void introductionSavesWithOtherFieldsAndFailedClearRestoresBothStores() {
        LauncherInfo before = seed();
        assertEquals(LauncherInfo.Result.SAVED, before.save(prefs, "New", before.career, before.date,
                null, 0, "  North\nSouth  ", YEAR));
        assertEquals(1, commits);
        assertEquals("North\nSouth", disk.get(LauncherInfo.INTRODUCTION));
        LauncherInfo saved = LauncherInfo.read(prefs, YEAR);
        failures = 1;
        assertEquals(LauncherInfo.Result.FAILED, saved.save(prefs, "Other", saved.career, saved.date,
                null, 0, "", YEAR));
        assertEquals("New", memory.get("key_launcher_name"));
        assertEquals("North\nSouth", memory.get(LauncherInfo.INTRODUCTION));
        assertEquals(disk, memory);
        assertEquals(LauncherInfo.Result.STALE, before.save(prefs, "Old", before.career, before.date,
                null, 0, "old visit", YEAR));
    }

    @Test public void introductionStorageDoesNotAcceptInvalidXmlOrOverlengthDrafts() {
        LauncherInfo before = seed();
        for (String invalid : new String[]{"A" + (char) 0, String.valueOf((char) 0xdfff),
                new String(new char[256]).replace((char) 0, 'a')}) {
            assertEquals(LauncherInfo.Result.INVALID, before.save(prefs, before.name, before.career,
                    before.date, null, 0, invalid, YEAR));
            assertNull(before.restoreDraft(before.revision(), before.name, before.career.ordinal(),
                    before.date.toEpochDay(), null, 0, invalid, YEAR));
        }
        assertEquals(0, commits);
        assertFalse(memory.containsKey(LauncherInfo.INTRODUCTION));
    }

    @Test public void optionalIdentityChangeRejectsAnOlderDraftEvenIfOtherFieldsMatch() {
        for (String field : new String[] {LauncherInfo.REGION, LauncherInfo.GENDER}) {
            memory.clear();
            LauncherInfo before = seed();
            memory.put(field, field.equals(LauncherInfo.REGION) ? "天津" : 1);
            LauncherInfo later = LauncherInfo.read(prefs, YEAR);
            assertNull(later.restoreDraft(before.revision(), "Temp", 0, before.date.toEpochDay(),
                    "西安", 2, YEAR));
            assertEquals(LauncherInfo.Result.STALE, before.save(prefs, "Temp", before.career,
                    before.date, "西安", 2, YEAR));
            assertEquals(0, commits);
        }
    }
}
