package org.mimikko.launcher;

import android.content.SharedPreferences;

import org.junit.Test;

import java.lang.reflect.Proxy;
import java.util.GregorianCalendar;
import java.util.LinkedHashMap;
import java.util.Map;

import static org.junit.Assert.*;
import static org.mimikko.launcher.GuidePresenter.Entry.*;

public final class GuideProfileTest {
    private final Map<String, Object> saved = new LinkedHashMap<>();

    @Test public void reopenBeforeAndAfterOneProfileBatchWithoutImplyingPackageSuccess() {
        GuideProfile profile = reopen();
        GuidePresenter guide = new GuidePresenter(new GregorianCalendar(2024, 1, 29), "Mimikko");
        for (int i = 0; i < 5; i++) guide.next("Fox", false, 0);
        guide.select(false);
        guide.next("", false, 0);
        guide.next("", false, 0);
        assertFalse(guide.finish(4999, profile));
        assertEquals(GUIDE, reopen().entry(() -> false));
        assertTrue(saved.isEmpty());
        assertTrue(guide.finish(5000, profile));
        assertEquals("[key_launcher_name, key_career, key_birthday, key_inited]", saved.keySet().toString());
        assertEquals("Fox", saved.get("key_launcher_name"));
        assertEquals("STUDENT", saved.get("key_career"));
        assertEquals("2024年02月29日", saved.get("key_birthday"));
        assertEquals(PREPARE, reopen().entry(() -> false));
        assertEquals(PREPARE, reopen().entry(() -> true));
        saved.put("key_servant_pkg_version", 6);
        assertEquals(PREPARE, reopen().entry(() -> false));
        assertEquals(HOME, reopen().entry(() -> true));
        saved.put("key_servant_pkg_version", "6");
        assertEquals(PREPARE, reopen().entry(() -> true));
        saved.put("key_inited", "true");
        assertEquals(GUIDE, reopen().entry(() -> true));
    }

    @Test public void rejectedNameRetriesKeepTheLastAcceptedNameAndDoNotWrite() {
        GuideProfile profile = reopen();
        GuidePresenter guide = new GuidePresenter(new GregorianCalendar(2024, 1, 29), "initial");
        for (int i = 0; i < 4; i++) guide.next("", false, 0);
        assertEquals(GuidePresenter.Action.SHOW, guide.next(" Fox ", false, 0));
        assertTrue(guide.back());
        for (String rejected : new String[]{"", "        X"}) {
            // In the second case the field clips X before trim.
            assertEquals(GuidePresenter.Action.EMPTY_NAME, guide.next(rejected, false, 1));
            assertEquals(GuidePresenter.Page.NAME, guide.page());
            assertEquals("Fox", guide.name());
            assertFalse(guide.finish(6000, profile));
            assertTrue(saved.isEmpty());
        }

        assertEquals(GuidePresenter.Action.SHOW, guide.next(" Lynx ", false, 6001));
        assertEquals(GuidePresenter.Page.DEFAULT, guide.page());
        assertEquals("Lynx", guide.name());
        assertFalse(guide.pickerPending());
        assertTrue(saved.isEmpty());
        guide.select(false);
        guide.next("", false, 6002);
        guide.next("", false, 6003);
        assertTrue(guide.finish(11003, profile));
        assertEquals("Lynx", saved.get("key_launcher_name"));
        assertFalse(saved.containsKey("key_servant_pkg_version"));
    }

    @Test public void loadedVersionIsSeparateFromGuideCommitAndRequiresFreshVerification() {
        saved.put("key_servant_pkg_version", 6);
        assertEquals(GUIDE, reopen().entry(() -> true));
        reopen().save("Fox", GuidePresenter.Career.STUDENT, "2024年02月29日");
        assertEquals(HOME, reopen().entry(() -> true));
        assertEquals(PREPARE, reopen().entry(Preparation.MISSING::verified));

        saved.remove("key_servant_pkg_version");
        Preparation.Source fixture = new Preparation.Source() {
            @Override public boolean verified() { return true; }
            @Override public void prepare(Preparation attempt) { attempt.filesComplete(); }
            @Override public void load(Preparation attempt) { attempt.loaded(); }
        };
        Preparation attempt = new Preparation(fixture, reopen()::recordPackage, () ->
                assertEquals(HOME, reopen().entry(fixture::verified)));
        fixture.prepare(attempt);
        assertEquals(Preparation.State.READY, attempt.state());
        assertEquals(6, saved.get("key_servant_pkg_version"));
        assertEquals(PREPARE, reopen().entry(Preparation.MISSING::verified));
    }

    // A fresh adapter sees acknowledged edits. Not an Android filesystem durability test.
    private GuideProfile reopen() {
        ClassLoader loader = getClass().getClassLoader();
        return new GuideProfile((SharedPreferences) Proxy.newProxyInstance(loader,
                new Class<?>[]{SharedPreferences.class}, (prefs, method, args) -> {
                    if ("getBoolean".equals(method.getName()) || "getInt".equals(method.getName())) {
                        return saved.getOrDefault(args[0], args[1]);
                    }
                    if ("getAll".equals(method.getName())) return new LinkedHashMap<>(saved);
                    if (!"edit".equals(method.getName())) throw new AssertionError(method);
                    Map<String, Object> pending = new LinkedHashMap<>();
                    return Proxy.newProxyInstance(loader, new Class<?>[]{SharedPreferences.Editor.class},
                            (editor, edit, values) -> {
                                if (edit.getName().startsWith("put")) {
                                    pending.put((String) values[0], values[1]);
                                    return editor;
                                }
                                if ("commit".equals(edit.getName())) {
                                    saved.putAll(pending);
                                    return true;
                                }
                                if (!"apply".equals(edit.getName())) throw new AssertionError(edit);
                                saved.putAll(pending);
                                return null;
                            });
                }));
    }
}
