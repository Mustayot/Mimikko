package org.mimikko.launcher.companion;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.function.BooleanSupplier;

/** Explicitly synthetic pinned-file, decoded-row and actual session command tests. */
public final class PlaybackTrialHost {
    private static final ClassicAppearance LOOK = new ClassicAppearance("fixture", "outfit", "color");
    private static final ClassicVoiceProfile PROFILE = new ClassicVoiceProfile("zh", 1, "");
    private static final String RELEASE = "synthetic";
    private static final String RECORD = RELEASE + ":" + LOOK.key();
    private static final String TAP = "tap_face";
    private static final String VOICE = "sounds/fixture.mimikko.ogg";
    private static final String LIP = "lipsync/fixture.mimikko.mtn";
    private static final String BODY = "motions/response.mimikko.mtn";
    private static final String WRONG = "motions/alternate.mimikko.mtn";
    private static final String REST = "motions/idle.mimikko.mtn";
    private static final float[] PLACEMENT = {1,0,0,0, 0,1,0,0, 0,0,1,0, 0,0,0,1};
    private static final ClassicGaze.View VIEW = new ClassicGaze.View(1, 1, 0, 0);
    private static final ClassicSession.Order IDLE = new ClassicSession.Order(1, 150, null, null, REST, 12, 13);
    private static final ClassicSession.Order EXACT = new ClassicSession.Order(3, 80, VOICE, LIP, BODY, 12, 13);
    private static final ClassicSession.Order OTHER = new ClassicSession.Order(3, 80, VOICE, LIP, WRONG, 12, 13);
    private static int checks;

    private static void yes(boolean ok, String name) {
        if (!ok) throw new AssertionError(name);
        checks++;
    }

    private interface Check { void run() throws IOException; }

    private static void reject(Check check, String name) throws IOException {
        try {
            check.run();
        } catch (IOException expected) {
            checks++;
            return;
        }
        throw new AssertionError(name);
    }

    private static Map<String, Object> fields(Object... pairs) {
        Map<String, Object> out = new LinkedHashMap<>();
        for (int i = 0; i < pairs.length; i += 2) out.put((String) pairs[i], pairs[i + 1]);
        return out;
    }

    private static Map<String, Object> row(String category, ClassicSession.Order order) {
        return fields("categoryId", category, "servantId", "fixture", "language", "zh", "level", 1,
                "salutation", "", "soundPath", order.voice, "motionPath", order.body,
                "durMsec", order.duration, "fadeInMsec", order.fadeIn, "fadeOutMsec", order.fadeOut);
    }

    /** Typed decoded fixture only. The Android JsonReader path is only compiled. */
    private static Map<String, Object> fixture() {
        Map<String, Object> index = fields("meta.json", fields("id", "fixture"),
                "action_categories.json", Arrays.asList(fields("id", "n", "machineName", "idle", "priority", 1),
                    fields("id", "t", "machineName", TAP, "priority", 3),
                    fields("id", "day", "machineName", TAP + "_day", "priority", 3),
                    fields("id", "wake", "machineName", "awake", "priority", 3)),
                "actions.json", Arrays.asList(row("n", IDLE), row("t", EXACT), row("t", OTHER),
                    row("day", EXACT), row("wake", EXACT)),
                "skins/outfit/color/color.model.json", fields("model", "../outfit.moc",
                    "physics", "../outfit.physics.json", "hit_areas", "../outfit.hitarea.json",
                    "textures", Collections.singletonList("textures/fixture.png")));
        for (String key : Arrays.asList(VOICE, LIP, BODY, WRONG, REST,
                "skins/outfit/outfit.moc", "skins/outfit/outfit.physics.json",
                "skins/outfit/outfit.hitarea.json", "skins/outfit/color/textures/fixture.png")) {
            index.put(key, Boolean.TRUE);
        }
        return index;
    }

    private static Map<String, ClassicVerifiedFiles.Pin> stage(Path dir, Map<String, Object> index)
            throws IOException {
        Map<String, ClassicVerifiedFiles.Pin> pins = new LinkedHashMap<>();
        for (String key : index.keySet()) {
            // Deliberately not media or valid JSON. Typed metadata is a separate synthetic double.
            byte[] bytes = "fixture".getBytes(StandardCharsets.US_ASCII);
            Path entry = dir.resolve(key);
            Files.createDirectories(entry.getParent());
            Files.write(entry, bytes);
            pins.put(key, new ClassicVerifiedFiles.Pin(bytes.length,
                    ClassicVerifiedFiles.hex(ClassicVerifiedFiles.sha256().digest(bytes))));
        }
        return pins;
    }

    private static ClassicPlaybackTrial.Expected expected(Map<String, ClassicVerifiedFiles.Pin> pins,
            ClassicSession.Order tap, String stamp) throws IOException {
        return new ClassicPlaybackTrial.Expected(RELEASE, LOOK, PROFILE, pins, PLACEMENT, VIEW, IDLE,
                TAP, tap, stamp);
    }

    private static final class Choice extends Random {
        int selections, next;
        @Override public int nextInt(int bound) { selections++; return Math.min(bound - 1, next); }
    }

    private static final class Clock implements ClassicSession.Timer {
        long now = 100;
        long delay;
        Runnable pending;

        @Override public long now() { return now; }
        @Override public boolean schedule(Runnable work, long wait) {
            if (pending != null) throw new AssertionError("More than one clock owner");
            pending = work;
            delay = wait;
            return true;
        }
        @Override public void cancel(Runnable work) {
            if (pending == work) pending = null;
        }
        void tick() {
            Runnable old = pending;
            if (old == null) throw new AssertionError("Expected clock work");
            pending = null;
            now += delay;
            old.run();
        }
    }

    private static final class Scene implements ClassicPerformer.Surface, ClassicPerformer.Speaker {
        final List<String> media = new ArrayList<>();
        ClassicPerformer.Presentation screen;
        BooleanSupplier voiceCurrent;
        boolean open = true;
        @Override public void resume(ClassicPerformer.Presentation p) { screen = p; }
        @Override public void pause() { screen.lost(); }
        @Override public void idle() {}
        @Override public void stop() {}
        @Override public void release() { open = false; }
        @Override public void play(String key, long start, int duration, ClassicPerformer.VoiceSource source,
                BooleanSupplier currentWindow) {
            yes(source == ClassicPerformer.VoiceSource.TOUCH && currentWindow.getAsBoolean(), "fresh touch lease");
            voiceCurrent = currentWindow;
            media.add(key + "@" + start + ":" + duration);
        }
        @Override public void lip(String key, long start, int duration) {
            media.add(key + "@" + start + ":" + duration);
        }
        @Override public void body(String key, int in, int out, long start, int duration) {
            yes(in == 12 && out == 13, "fade inputs reach backend");
            media.add(key + "@" + start + ":" + duration);
        }
    }

    private static final ClassicFrame FRAME = new ClassicFrame(new ClassicHitAreas(Collections.singletonList(
            ClassicHitAreas.Region.fromVertices(ClassicHitAreas.TAP, TAP, 20, 20, new float[] {1,2,3,4}))),
            new float[] {.125f,0,0,0, 0,-.125f,0,0, 0,0,1,0, -1,1,0,1}, 16, 16);

    private static void exercise(ClassicActions actions, Choice random) {
        Clock clock = new Clock();
        Scene scene = new Scene();
        ClassicPerformer performer = new ClassicPerformer(actions,
                new ClassicActionTiming(Collections.emptyList()), clock, () -> LocalTime.of(15, 0),
                () -> true, origin -> true, scene, scene);
        ClassicSession session = new ClassicSession(performer, clock, () -> {});
        performer.bind(session);
        session.resume();
        yes(clock.pending == null && !performer.request(TAP), "unpresented session cannot act");
        scene.screen.present(FRAME, () -> true);
        clock.tick();
        yes(scene.media.equals(Collections.singletonList(REST + "@100:150")), "initial exact idle");
        random.next = 1;
        Runnable originalIdle = clock.pending;
        int oldCount = random.selections;
        yes(!performer.hit(scene.screen, ClassicHitAreas.TAP, 1, 2), "unwitnessed chosen row rejected");
        yes(random.selections == oldCount + 1 && scene.media.size() == 1
                && clock.pending == originalIdle, "no re-roll or interruption for rejected row");
        random.next = 0;
        yes(performer.hit(scene.screen, ClassicHitAreas.TAP, 1, 2), "exact visible tap");
        yes(scene.media.equals(Arrays.asList(REST + "@100:150", VOICE + "@100:80",
                LIP + "@100:80", BODY + "@100:80")), "independent tracks share intended clock");
        originalIdle.run();
        yes(scene.media.size() == 4, "cancelled idle transition cannot intrude");
        yes(clock.delay == 90, "retains legacy completion offset");
        clock.tick();
        clock.tick();
        yes(scene.media.size() == 5 && scene.media.get(4).equals(REST + "@190:150"), "return to exact idle");
        ClassicPerformer.Presentation stale = scene.screen;
        BooleanSupplier voice = scene.voiceCurrent;
        Runnable oldTimer = clock.pending;
        session.pause();
        yes(!voice.getAsBoolean(), "old media lease retired");
        oldTimer.run();
        session.resume();
        stale.present(FRAME, () -> true);
        yes(!performer.hit(stale, ClassicHitAreas.TAP, 1, 2)
                && clock.pending == null && scene.media.size() == 5, "stale work cannot cross resume");
        session.release();
        yes(!scene.open && clock.pending == null, "session releases");
    }

    public static void main(String[] args) throws Exception {
        Path appFiles = Paths.get(args[0]);
        Files.createDirectory(appFiles);
        Path release = appFiles.resolve("classic-verified-work").resolve(RELEASE);
        Files.createDirectories(release);
        Map<String, Object> index = fixture();
        Map<String, ClassicVerifiedFiles.Pin> pins = stage(release, index);
        String stamp = ClassicPlaybackProof.fingerprint(RELEASE, LOOK, PROFILE, pins, PLACEMENT, VIEW, IDLE, TAP, EXACT);
        new PlaybackInputHost().run(appFiles, pins, stamp);
        // A synthetic expected input control, never a reviewed receipt.
        ClassicPlaybackTrial.Expected proof = expected(pins, EXACT, stamp);
        ClassicSelectionStore store = new ClassicSelectionStore(appFiles.resolve("classic-playback-trial-selection"));
        reject(() -> proof.snapshot(appFiles), "missing selection must not guess a default");
        Path outside = appFiles.resolve("unrelated-selection");
        Files.write(outside, RECORD.getBytes(StandardCharsets.US_ASCII));
        Path linkedSelector = appFiles.resolve("classic-playback-trial-selection");
        Files.createSymbolicLink(linkedSelector, outside.getFileName());
        reject(() -> proof.snapshot(appFiles), "a linked selector is not a private record");
        Files.delete(linkedSelector);
        yes(store.replace(null, RECORD), "explicit synthetic saved selection");
        ClassicVerifiedFiles snap = proof.snapshot(appFiles);
        yes(snap.keys().equals(pins.keySet()) && !Files.exists(appFiles.resolve("classic-selection")),
                "pinned files loaded, real selection untouched");
        yes(proof.snapshot(appFiles).keys().equals(snap.keys()) && RECORD.equals(store.read()), "cold reread");
        Choice selector = new Choice();
        ClassicVariant variant = new ClassicVariant(index, LOOK.skin, LOOK.color);
        ClassicActions original = variant.actions(PROFILE.language, PROFILE.level, PROFILE.salutation, selector);
        ClassicActions guarded = proof.checkSelection(variant.appearance, PROFILE, original);
        yes(selector.selections == 0, "preflight must not consume randomness");
        yes(original.choose(TAP, false, "day", priority -> true) != null, "unchanged ordinary timed choice");
        int calls = selector.selections;
        yes(guarded.choose(TAP, false, "day", priority -> true) == null
                && selector.selections == calls + 1, "same timed order rejected without untimed fallback");
        yes(guarded.choose(TAP, true, "", priority -> true) == null, "identical wake order rejected");
        int beforeBlocked = selector.selections;
        yes(guarded.choose(TAP, false, "", priority -> false) == null && selector.selections == beforeBlocked,
                "normal priority admission still precedes selection");
        ClassicSession.Order ordinary = guarded.choose(TAP, false, "missing", priority -> true);
        yes(ordinary != null && ClassicPlaybackProof.sameOrder(EXACT, ordinary),
                "missing time code preserves the normal untimed selection");
        reject(() -> proof.checkSelection(new ClassicAppearance("fixture", "outfit", "other"),
                PROFILE, original), "wrong appearance");
        reject(() -> proof.checkSelection(variant.appearance, new ClassicVoiceProfile("ja", 1, ""),
                original), "wrong language");
        reject(() -> proof.checkSelection(variant.appearance, PROFILE,
                variant.actions("ja", 1, "", selector)), "no effective rows for selection");
        Map<String, Object> wrongStem = new LinkedHashMap<>(index);
        wrongStem.remove(LIP);
        wrongStem.put("lipsync/unrelated.mimikko.mtn", Boolean.TRUE);
        ClassicVariant withoutExactLip = new ClassicVariant(wrongStem, LOOK.skin, LOOK.color);
        reject(() -> proof.checkSelection(withoutExactLip.appearance, PROFILE,
                withoutExactLip.actions(PROFILE.language, PROFILE.level, PROFILE.salutation, selector)),
                "an unrelated available lip file must not fill the selected row");
        exercise(guarded, selector);
        String rotated = "another:" + LOOK.key();
        yes(store.replace(RECORD, rotated), "simulate a different saved release");
        reject(() -> proof.snapshot(appFiles), "cold release mismatch");
        yes(store.replace(rotated, RECORD), "restore synthetic selection for independent checks");
        Files.write(release.resolve(LIP), "changed".getBytes(StandardCharsets.US_ASCII));
        reject(() -> proof.snapshot(appFiles), "replaced lip SHA must fail without fallback");
        yes(snap.open(LIP).read() == 'f', "already pinned bytes cannot drift");

        Map<String, ClassicVerifiedFiles.Pin> partial = new LinkedHashMap<>(pins);
        partial.remove(LIP);
        reject(() -> expected(partial, EXACT, stamp), "missing independent lip pin");
        reject(() -> expected(pins, OTHER, stamp), "input snapshot cannot cover another body");
        String completeVoice = "sounds/fixture-complete.mimikko.ogg";
        Map<String, ClassicVerifiedFiles.Pin> complete = new LinkedHashMap<>(pins);
        complete.put(completeVoice, pins.get(VOICE));
        ClassicSession.Order completeOrder = new ClassicSession.Order(3, 80, completeVoice, LIP, BODY, 12, 13);
        String completeStamp = ClassicPlaybackProof.fingerprint(RELEASE, LOOK, PROFILE, complete,
                PLACEMENT, VIEW, IDLE, TAP, completeOrder);
        reject(() -> expected(complete, completeOrder, completeStamp),
                "declaration cannot override legacy complete-key lip suppression");
        System.out.println("PASS: " + checks + " synthetic row / pin / lifecycle checks; no device playback");
    }
}
