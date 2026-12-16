package org.mimikko.launcher.companion;

import static org.junit.Assert.*;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;

import org.junit.Test;

/** Invented metadata and opaque media markers only. No renderer or model bytes. */
public final class ClassicVariantTest {
    private static final String COLOR = "skins/outfit/color/";
    private static final String VOICE = "sounds/greeting.mimikko.ogg";
    private static final String BODY = "motions/tilt.mimikko.mtn";
    private static final String BUILTIN_PHYSICS = "assets/servants/servant_model.physics.json";
    private static final String BUILTIN_HITS = "assets/servants/servant_model.hitarea.json";
    private static final String LIP = "lipsync/greeting.mimikko.mtn";

    private final Map<String, Object> setting = fields(
            "model", "../outfit.moc", "physics", "../outfit.physics.json",
            "hit_areas", "../outfit.hitarea.json",
            "textures", Arrays.asList("textures/z.png", "textures/a.png", "textures/m.png"));
    private final Map<String, Object> action = fields(
            "servantId", "character", "language", "zh-CN", "level", 1, "salutation", "",
            "categoryId", "face", "durMsec", 400, "fadeInMsec", 80, "fadeOutMsec", 0,
            "soundPath", VOICE, "motionPath", BODY);
    private final Map<String, Object> pack = fields(
            "meta.json", fields("id", "character"),
            COLOR + "color.model.json", setting,
            "action_categories.json", Collections.singletonList(
                    fields("id", "face", "machineName", "tap_face", "priority", "4")),
            "actions.json", Arrays.asList(action, action));

    public ClassicVariantTest() {
        for (String key : Arrays.asList("skins/outfit/outfit.moc",
                "skins/outfit/outfit.physics.json", "skins/outfit/outfit.hitarea.json",
                COLOR + "textures/z.png", COLOR + "textures/a.png", COLOR + "textures/m.png",
                VOICE, BODY, LIP, "motions/greeting.mimikko.mtn", "lipsync/tilt.mimikko.mtn")) {
            pack.put(key, new Object());
        }
    }

    private static Map<String, Object> fields(Object... pairs) {
        Map<String, Object> result = new HashMap<>();
        for (int i = 0; i < pairs.length; i += 2) result.put((String) pairs[i], pairs[i + 1]);
        return result;
    }

    private ClassicVariant prepare() {
        return new ClassicVariant(pack, "outfit", "color");
    }

    @Test public void hitSelectsJoinedTracksWithoutSortingAtlasesOrGuessingMotion() {
        ClassicVariant variant = prepare();
        pack.clear();
        action.clear();
        assertEquals("skins/outfit/outfit.moc", variant.model);
        assertEquals("skins/outfit/outfit.physics.json", variant.physics);
        assertEquals("skins/outfit/outfit.hitarea.json", variant.hitAreas);
        assertEquals(Arrays.asList(COLOR + "textures/z.png", COLOR + "textures/a.png",
                COLOR + "textures/m.png"), variant.textures);
        ClassicHitAreas frame = new ClassicHitAreas(Collections.singletonList(
                ClassicHitAreas.Region.fromVertices(ClassicHitAreas.TAP, "tap_face",
                        100, 100, new float[] {1, 1, 40, 40})));
        ClassicActions actions = variant.actions("zh-CN", 1, "default", new Random() {
            @Override public int nextInt(int bound) {
                assertEquals(2, bound);
                return 1;
            }
        });
        Probe probe = new Probe();
        ClassicSession session = new ClassicSession(probe, probe, () -> {});
        session.resume();
        assertTrue(session.submitAction(1, actions, frame.actionAt(ClassicHitAreas.TAP, 2, 2),
                false, null, true));
        assertEquals(Arrays.asList(VOICE, LIP + ":0:0", BODY + ":80:2000"), probe.events);
        assertEquals(410L, probe.delay);
        session.release();
    }

    @Test public void missingOptionalLipDoesNotBorrowBodyStemOrSuppressVoice() {
        pack.remove(LIP);
        ClassicSession.Order order = prepare().actions("zh-CN", 1, "default", new Random(1))
                .choose("tap_face", false, "", priority -> priority == 4);
        assertEquals(VOICE, order.voice);
        assertEquals(BODY, order.body);
        assertNull(order.lip);
        pack.put(LIP, null);
        assertThrows(IllegalArgumentException.class, this::prepare);
    }

    @Test public void unresolvedRequiredReferencesRejectTheWholeSelection() {
        for (String key : new ArrayList<>(pack.keySet())) {
            if (key.equals(LIP) || key.equals("motions/greeting.mimikko.mtn")
                    || key.equals("lipsync/tilt.mimikko.mtn")) continue;
            Object saved = pack.remove(key);
            assertThrows(IllegalArgumentException.class, this::prepare);
            pack.put(key, saved);
        }
    }

    @Test public void omittedGeometryFieldsCanUseTheirIndependentlyPinnedOriginalDefaults() {
        pack.put(BUILTIN_PHYSICS, new Object());
        pack.put(BUILTIN_HITS, new Object());
        // Defaults are not substitutes when the descriptor picks its own geometry.
        assertEquals("skins/outfit/outfit.physics.json", prepare().physics);
        assertEquals("skins/outfit/outfit.hitarea.json", prepare().hitAreas);
        setting.remove("physics");
        assertEquals(BUILTIN_PHYSICS, prepare().physics);
        assertEquals("skins/outfit/outfit.hitarea.json", prepare().hitAreas);
        setting.remove("hit_areas");
        assertEquals(BUILTIN_HITS, prepare().hitAreas);
        assertEquals("skins/outfit/outfit.moc", prepare().model);
    }

    @Test public void noFallbackForMissingDeclaredWrongTypedOrUnpinnedGeometry() {
        pack.put(BUILTIN_PHYSICS, new Object());
        pack.put(BUILTIN_HITS, new Object());
        pack.remove("skins/outfit/outfit.physics.json");
        assertThrows(IllegalArgumentException.class, this::prepare);
        setting.put("physics", null);
        assertThrows(IllegalArgumentException.class, this::prepare);
        setting.put("physics", "");
        assertThrows(IllegalArgumentException.class, this::prepare);
        setting.put("physics", "assets/servants/servant_model.physics.json");
        assertThrows(IllegalArgumentException.class, this::prepare);
        setting.remove("physics");
        pack.remove(BUILTIN_PHYSICS);
        assertThrows(IllegalArgumentException.class, this::prepare);
        pack.put(BUILTIN_PHYSICS, new Object());
        setting.remove("hit_areas");
        pack.remove(BUILTIN_HITS);
        assertThrows(IllegalArgumentException.class, this::prepare);
    }

    @Test public void rejectCrossBindingsEvenWhenTargetsExist() {
        pack.put("skins/other.moc", new Object());
        setting.put("model", "../other.moc");
        assertThrows(IllegalArgumentException.class, this::prepare);
        setting.put("model", "../outfit.moc");
        setting.put("textures", Collections.singletonList("../color/textures/z.png"));
        assertThrows(IllegalArgumentException.class, this::prepare);
    }

    @Test public void rejectUnplayableOrTruncatedRows() {
        action.put("durMsec", 1.75);
        assertThrows(IllegalArgumentException.class, this::prepare);
        action.put("durMsec", 400L);
        action.put("motionPath", "");
        assertNull(prepare().actions("zh-CN", 1, "default", new Random(1))
                .choose("tap_face", false, "", priority -> true).body);
        action.put("soundPath", null);
        assertThrows(IllegalArgumentException.class, this::prepare);
    }

    @Test public void rejectUnknownOrAmbiguousJoins() {
        action.put("servantId", "other");
        assertThrows(IllegalArgumentException.class, this::prepare);
        action.put("servantId", "character");
        action.put("categoryId", "missing");
        assertThrows(IllegalArgumentException.class, this::prepare);
        action.put("categoryId", "face");
        pack.put("action_categories.json", Arrays.asList(
                fields("id", "face", "machineName", "tap_face", "priority", "4"),
                fields("id", "face", "machineName", "idle", "priority", "5")));
        assertThrows(IllegalArgumentException.class, this::prepare);
    }

    private static final class Probe implements ClassicSession.Backend, ClassicSession.Timer {
        final List<String> events = new ArrayList<>();
        long delay;
        @Override public void resume() {}
        @Override public void pause() {}
        @Override public void release() {}
        @Override public void idle() {}
        @Override public void voice(String key) { events.add(key); }
        @Override public void lip(String key, int in, int out) { events.add(key + ":" + in + ":" + out); }
        @Override public void body(String key, int in, int out) { events.add(key + ":" + in + ":" + out); }
        @Override public long now() { return 0; }
        @Override public boolean schedule(Runnable task, long ms) { delay = ms; return true; }
        @Override public void cancel(Runnable task) {}
    }
}
