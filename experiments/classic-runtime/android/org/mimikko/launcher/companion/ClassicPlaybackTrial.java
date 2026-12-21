package org.mimikko.launcher.companion;

import android.content.Context;
import android.content.SharedPreferences;
import android.media.AudioManager;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;

import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.time.LocalTime;
import java.util.Map;
import java.util.Objects;
import java.util.Random;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.Supplier;
import java.util.function.ObjIntConsumer;

/**
 * Local experiment only; deliberately has no path to ClassicReadiness or an approved catalog.
 * The expected fingerprint describes the trial's approved inputs, not a successful attestation.
 */
final class ClassicPlaybackTrial {
    static final class Expected {
        private final String release;
        private final ClassicAppearance look;
        private final ClassicVoiceProfile profile;
        private final Map<String, ClassicVerifiedFiles.Pin> pins;
        private final float[] placement;
        private final ClassicGaze.View view;
        private final ClassicSession.Order idle;
        private final String tapName;
        private final ClassicSession.Order tap;

        Expected(String release, ClassicAppearance look, ClassicVoiceProfile profile,
                Map<String, ClassicVerifiedFiles.Pin> pins, float[] placement, ClassicGaze.View view,
                ClassicSession.Order idle, String tapName, ClassicSession.Order tap,
                String expectedFingerprint) throws IOException {
            this.release = ClassicAppearance.checkedId(release);
            this.look = Objects.requireNonNull(look);
            this.profile = Objects.requireNonNull(profile);
            this.pins = ClassicVerifiedFiles.pins(pins);
            if (placement.length != 16) throw new IOException("Trial transform unavailable");
            this.placement = placement.clone();
            for (float coefficient : this.placement) {
                if (!Float.isFinite(coefficient)) throw new IOException("Trial transform unavailable");
            }
            this.view = Objects.requireNonNull(view);
            this.idle = idle;
            this.tapName = ClassicAppearance.checkedId(tapName);
            this.tap = tap;
            if (!this.tapName.startsWith("tap_") || "tap_".equals(this.tapName)
                    || !hasTracks(idle) || !hasTracks(tap) || tap.lip == null
                    || !ClassicSession.usesLip(tap.voice) || !ClassicVerifiedFiles.validDigest(expectedFingerprint)
                    || !expectedFingerprint.equals(ClassicPlaybackProof.fingerprint(
                            this.release, this.look, this.profile, this.pins, this.placement, this.view,
                            idle, tapName, tap))) {
                throw new IOException("Trial does not match a complete independently named pair");
            }
        }

        private boolean hasTracks(ClassicSession.Order order) {
            return order != null && order.duration > 0 && order.body != null && pins.containsKey(order.body)
                    && (order.voice == null || pins.containsKey(order.voice))
                    && (order.lip == null || pins.containsKey(order.lip));
        }

        ClassicVerifiedFiles snapshot(Path appFiles) throws IOException {
            Path record = appFiles.resolve("classic-playback-trial-selection");
            if (!Files.isRegularFile(record, LinkOption.NOFOLLOW_LINKS)) throw missingSelection();
            try (InputStream in = Files.newInputStream(record, LinkOption.NOFOLLOW_LINKS)) {
                for (byte b : (release + ":" + look.key()).getBytes(StandardCharsets.US_ASCII)) {
                    if (in.read() != b) throw missingSelection();
                }
                if (in.read() != -1) throw missingSelection();
            }
            return ClassicVerifiedFiles.read(appFiles, release, pins);
        }

        private IOException missingSelection() {
            return new IOException("Exact private trial selection unavailable");
        }

        ClassicActions checkSelection(ClassicAppearance actual, ClassicVoiceProfile active,
                ClassicActions actions) throws IOException {
            if (!look.equals(actual) || !profile.equals(active) || !actions.matchesBasePair(idle, tapName, tap)) {
                throw new IOException("Trial model, profile, or effective rows do not match");
            }
            return actions.guardSelection((request, category, selected) -> request.equals(category)
                    && (("idle".equals(category) && ClassicPlaybackProof.sameOrder(idle, selected))
                    || (tapName.equals(category) && ClassicPlaybackProof.sameOrder(tap, selected))));
        }
    }

    private final Expected expected;
    private final ClassicPack pack;
    private final ClassicActions actions;
    private boolean claimed;
    private boolean binding;

    private ClassicPlaybackTrial(Expected expected, ClassicPack pack, ClassicActions actions) {
        this.expected = expected;
        this.pack = pack;
        this.actions = actions;
    }

    static ClassicPlaybackTrial open(Path appFiles, Expected expected, Random random) throws IOException {
        ClassicPack pack = new ClassicPack(expected.snapshot(appFiles), expected.look.skin, expected.look.color,
                expected.profile.language, expected.profile.level, expected.profile.salutation, random);
        return new ClassicPlaybackTrial(expected, pack,
                expected.checkSelection(pack.variant.appearance, pack.profile, pack.actions));
    }

    static final class Playback {
        private final ClassicSurface surface;
        private final ClassicSession session;
        private final ClassicPerformer performer;
        private final PlaybackTrialOwner owner;
        private final BodyCounter commands;
        private final ClassicVoice voice;
        private int tapBodyCommand;
        private long tapAt = -1;
        private boolean submitted;

        private Playback(ClassicSurface surface, ClassicSession session,
                ClassicPerformer performer, PlaybackTrialOwner owner, BodyCounter commands, ClassicVoice voice) {
            this.surface = surface;
            this.session = session;
            this.performer = performer;
            this.owner = owner;
            this.commands = commands;
            this.voice = voice;
        }

        View view() { owner.assertThread(); return surface; }
        int bodyCommands() { owner.assertThread(); return commands.count; }
        void observeTouchPosition(ObjIntConsumer<Object> sample) {
            owner.assertThread();
            if (!session.closed()) voice.observeTouchPosition(sample);
        }
        void resume() { owner.assertThread(); session.resume(); }
        void pause() { owner.assertThread(); session.pause(); }
        void close() { owner.close(); }

        void refreshPresentation() { owner.assertThread(); performer.refreshPresentation(); }

        boolean submitTap(float x, float y) {
            owner.assertThread();
            if (session.closed() || submitted) return false;
            submitted = true;
            return surface.sendRehearsalTap(x, y);
        }

        private void tapConfirmed() {
            owner.assertThread();
            if (tapAt < 0 && submitted && !session.closed()) {
                tapBodyCommand = commands.count;
                tapAt = SystemClock.elapsedRealtime();
            }
        }

        long tapAt() { owner.assertThread(); return tapAt; }
        int tapBodyCommand() { owner.assertThread(); return tapBodyCommand; }
    }

    // An event is counted only after the real surface received the command. It is not pixel evidence.
    private static final class BodyCounter implements ClassicPerformer.Surface {
        private final ClassicSurface surface;
        int count;
        BodyCounter(ClassicSurface surface) { this.surface = surface; }
        @Override public void resume(ClassicPerformer.Presentation p) { surface.resume(p); }
        @Override public void pause() { surface.pause(); }
        @Override public void release() { surface.release(); }
        @Override public void idle() { surface.idle(); }
        @Override public void lip(String key, long start, int duration) { surface.lip(key, start, duration); }
        @Override public void body(String key, int in, int out, long start, int duration) {
            surface.body(key, in, out, start, duration);
            count++;
        }
    }

    Playback bind(Context context, SharedPreferences testOnlySettings, ClassicActionTiming timing,
            Supplier<LocalTime> localTime, BooleanSupplier mayPresent,
            Consumer<BooleanSupplier> presented, Consumer<BooleanSupplier> failed, Runnable onReleased) {
        if (Looper.myLooper() != Looper.getMainLooper() || claimed || binding) {
            throw new IllegalStateException("Unavailable trial owner");
        }
        Objects.requireNonNull(context);
        Objects.requireNonNull(testOnlySettings);
        Objects.requireNonNull(timing);
        Objects.requireNonNull(localTime);
        Objects.requireNonNull(mayPresent);
        Objects.requireNonNull(presented);
        Objects.requireNonNull(onReleased);
        PlaybackTrialOwner owner = new PlaybackTrialOwner(failed);
        binding = true;
        try {
            return owner.setup(() -> {
                AudioManager audio = Objects.requireNonNull(context.getSystemService(AudioManager.class));
                Handler ui = new Handler(Looper.getMainLooper());
                ClassicSession.Timer clock = new ClassicSession.Timer() {
                    @Override public long now() { return SystemClock.elapsedRealtime(); }
                    @Override public boolean schedule(Runnable work, long delay) { return ui.postDelayed(work, delay); }
                    @Override public void cancel(Runnable work) { ui.removeCallbacks(work); }
                };
                ClassicSurface surface = ClassicGles.trialSurface(context, pack, expected.placement,
                        expected.view, expected.tapName, owner::failed);
                owner.ownSurface(surface::release);
                // Rendering, metadata and MediaDataSource retain the very same verified bytes.
                ClassicVoice voice = new ClassicVoice(pack, audio, testOnlySettings);
                owner.ownVoice(voice::release);
                BodyCounter commands = new BodyCounter(surface);
                ClassicPerformer performer = new ClassicPerformer(actions, timing, clock, localTime,
                        mayPresent, voice::canSpeak, commands, voice);
                ClassicSession session = new ClassicSession(performer, clock, () -> owner.sessionReleased(onReleased));
                performer.bind(session);
                performer.onWindowPresented(presented);
                Playback playback = new Playback(surface, session, performer, owner, commands, voice);
                surface.bindRehearsalInput(performer, playback::tapConfirmed);
                owner.transfer(session);
                claimed = true;
                return playback;
            });
        } finally {
            binding = false;
        }
    }
}
