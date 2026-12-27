"""Replay call, seek and focus transitions through ClassicSession, ClassicPerformer and ClassicVoice."""
import argparse
import os
from pathlib import Path
import runpy
import subprocess
import tempfile

MEDIA = {
    "SystemClock": """package android.os;
public class SystemClock {
    public static long now;
    public static long elapsedRealtime() { return now; }
}""",
    "AudioAttributes": """package android.media;
public class AudioAttributes {
    public static final int USAGE_MEDIA = 1, CONTENT_TYPE_SPEECH = 1;
    public static class Builder {
        public Builder setUsage(int value) { return this; }
        public Builder setContentType(int value) { return this; }
        public AudioAttributes build() { return new AudioAttributes(); }
    }
}""",
    "AudioManager": """package android.media;
public class AudioManager {
    public static final int AUDIOFOCUS_GAIN_TRANSIENT_MAY_DUCK = 3, AUDIOFOCUS_REQUEST_GRANTED = 1;
    public static final int MODE_NORMAL = 0;
    public int mode, requests, drops;
    public boolean denied;
    public Runnable during = () -> {};
    public java.util.function.Consumer<AudioFocusRequest> requesting = ignored -> {};
    public Runnable reading = () -> {};
    public int getMode() {
        reading.run();
        if (mode == -1) throw new SecurityException();
        return mode;
    }
    public interface OnAudioFocusChangeListener { void onAudioFocusChange(int change); }
    public AudioFocusRequest held, lastDropped;
    public int requestAudioFocus(AudioFocusRequest next) {
        requests++;
        during.run();
        requesting.accept(next);
        if (denied) return 0;
        if (held != null) throw new AssertionError("leaked focus");
        held = next;
        return AUDIOFOCUS_REQUEST_GRANTED;
    }
    public int abandonAudioFocusRequest(AudioFocusRequest old) {
        if (old != held) throw new AssertionError("wrong focus");
        drops++;
        lastDropped = held;
        held = null;
        return 1;
    }
}""",
    "AudioFocusRequest": """package android.media;
public class AudioFocusRequest {
    public AudioManager.OnAudioFocusChangeListener listener;
    public static class Builder {
        private final AudioFocusRequest result = new AudioFocusRequest();
        public Builder(int type) {}
        public Builder setAudioAttributes(AudioAttributes attributes) { return this; }
        public Builder setWillPauseWhenDucked(boolean value) { return this; }
        public Builder setOnAudioFocusChangeListener(AudioManager.OnAudioFocusChangeListener listener,
                android.os.Handler handler) { result.listener = listener; return this; }
        public AudioFocusRequest build() { return result; }
    }
}""",
    "MediaDataSource": """package android.media;
public abstract class MediaDataSource {
    public abstract int readAt(long pos, byte[] dest, int offset, int length);
    public abstract long getSize();
    public abstract void close();
}""",
    "MediaPlayer": """package android.media;
public class MediaPlayer {
    public static final int SEEK_CLOSEST = 3;
    public interface Prepared { void accept(MediaPlayer source); }
    public interface Error { boolean error(MediaPlayer source, int what, int extra); }
    public static MediaPlayer last;
    public static String failNext;
    public final String broken;
    public Prepared prepared, seeked, finished;
    public Error error;
    public boolean released;
    public int starts, seeks;
    public boolean brokenPosition, brokenSeek;
    public long position;
    public int length = 70;
    public MediaPlayer() {
        broken = failNext;
        failNext = null;
        fail("constructor");
        last = this;
    }
    private void fail(String point) {
        if (point.equals(broken)) throw new IllegalStateException(point);
    }
    public void setAudioAttributes(AudioAttributes attr) {}
    public void setOnPreparedListener(Prepared callback) { prepared = callback; }
    public void setOnSeekCompleteListener(Prepared callback) { seeked = callback; }
    public void setOnCompletionListener(Prepared callback) { finished = callback; }
    public void setOnErrorListener(Error callback) { error = callback; }
    public void setDataSource(MediaDataSource source) { fail("source"); }
    public void prepareAsync() { fail("prepare"); }
    public boolean isPlaying() { return starts > 0 && !released; }
    public int getCurrentPosition() {
        fail("position");
        if (brokenPosition) throw new IllegalStateException("position unavailable");
        return (int) position;
    }
    public int getDuration() { fail("duration"); return length; }
    public void seekTo(long position, int mode) {
        if (released || starts != 0 || mode != SEEK_CLOSEST) throw new AssertionError("bad seek");
        fail("initial seek");
        if (brokenSeek) throw new IllegalStateException("seek unavailable");
        this.position = position;
        seeks++;
    }
    public void start() {
        if (released) throw new AssertionError("released");
        fail("start");
        starts++;
    }
    public void release() {
        if (released) throw new AssertionError("released twice");
        released = true;
    }
}""",
    "ClassicPack": """package org.mimikko.launcher.companion;
final class ClassicPack {
    int size(String key) {
        if (!"voice".equals(key)) throw new AssertionError(key);
        return 1;
    }
    int readAt(String key, long position, byte[] dest, int offset, int length) {
        throw new AssertionError("no media in a host test");
    }
}""",
}

TEST = """package org.mimikko.launcher.companion;
import android.content.SharedPreferences;
import android.media.*;
import android.os.SystemClock;
import java.lang.reflect.Proxy;
import java.time.LocalTime;
import java.util.*;

public class CallHost implements ClassicPerformer.Surface, ClassicSession.Timer {
    final AudioManager audio = new AudioManager();
    boolean muted;
    final SharedPreferences prefs = (SharedPreferences) Proxy.newProxyInstance(
            getClass().getClassLoader(), new Class<?>[] {SharedPreferences.class},
            (receiver, method, args) -> {
                switch (method.getName()) {
                    case "registerOnSharedPreferenceChangeListener":
                    case "unregisterOnSharedPreferenceChangeListener": return null;
                    case "getBoolean": return "muted".equals(args[0]) ? muted : args[1];
                    default: throw new AssertionError(method.getName());
                }
            });
    final ClassicVoice voice = new ClassicVoice(new ClassicPack(), audio, prefs);
    final ClassicSession.Order order = new ClassicSession.Order(1, 1000, "voice", "lip", "body", 0, 0);
    final ClassicSession.Order successor = new ClassicSession.Order(2, 1000, "voice", "lip", "body", 0, 0);
    final ClassicActions actions = new ClassicActions(Arrays.asList(
            new ClassicActions.Row("tap_face", "s", "zh", 1, "", order),
            new ClassicActions.Row("tap_successor", "s", "zh", 1, "", successor)), "s", "zh", 1, "", new Random(1));
    final ClassicPerformer performer = new ClassicPerformer(actions,
            new ClassicActionTiming(Collections.emptyList()), this, () -> LocalTime.NOON,
            () -> true, voice::canSpeak, this, voice);
    final ClassicSession session = new ClassicSession(performer, this, () -> {});
    ClassicPerformer.Presentation screen;
    int checks, lips, bodies;
    boolean visible = true;
    public long now() { return SystemClock.now; }
    public boolean schedule(Runnable callback, long delay) { return true; }
    public void cancel(Runnable callback) {}
    public void resume(ClassicPerformer.Presentation current) { screen = current; }
    public void idle() {}
    public void pause() {}
    public void release() {}
    public void lip(String key, long start, int duration) {
        check("lip".equals(key) && start == now() && duration == 1000, "lip clock");
        lips++;
    }
    public void body(String key, int in, int out, long start, int duration) {
        check("body".equals(key) && start == now() && duration == 1000, "body clock");
        bodies++;
    }
    void check(boolean ok, String reason) {
        if (!ok) throw new AssertionError(reason);
        checks++;
    }
    MediaPlayer tap(int mode) {
        SystemClock.now += 1001;
        audio.mode = mode;
        MediaPlayer.last = null;
        int before = lips;
        check(performer.request("tap_face"), "rejected tap");
        check(lips == before + 1 && bodies == lips, "lost motion");
        return MediaPlayer.last;
    }
    void replaceWindow() {
        screen.lost();
        screen.present(null, () -> visible);
    }
    void silentOnReturn(MediaPlayer ended, String cause) {
        int requests = audio.requests, motions = bodies;
        replaceWindow();
        check(MediaPlayer.last == ended && ended.released && audio.held == null
                && audio.requests == requests && bodies == motions && lips == motions,
                cause + " resurrected on replacement window");
    }
    void checkSynchronization() {
        MediaPlayer lateSeek = tap(0);
        lateSeek.length = 950;
        SystemClock.now += 38;
        lateSeek.prepared.accept(lateSeek);
        check(lateSeek.seeks == 1 && lateSeek.position == 38, "wrong initial elapsed seek");
        SystemClock.now += 190;
        MediaPlayer.Prepared oldSeek = lateSeek.seeked;
        int requests = audio.requests, admitted = bodies;
        lateSeek.seeked.accept(lateSeek);
        check(lateSeek.starts == 0 && lateSeek.seeks == 2 && lateSeek.position == 228
                && audio.requests == requests, "late seek started voice at the stale 38ms offset");
        SystemClock.now += 12;
        oldSeek.accept(lateSeek);
        check(lateSeek.starts == 0 && lateSeek.seeks == 2 && audio.requests == requests,
                "callback for the first seek consumed the correction");
        lateSeek.seeked.accept(lateSeek);
        check(lateSeek.starts == 1 && audio.requests == requests + 1
                && bodies == admitted && lips == admitted, "realignment failed or replayed the pose");

        MediaPlayer lateFocus = tap(0);
        lateFocus.length = 950;
        requests = audio.requests;
        int drops = audio.drops; // The preceding clip was already released by the new tap.
        audio.during = () -> {
            SystemClock.now += 150;
            audio.during = () -> {};
        };
        lateFocus.prepared.accept(lateFocus);
        check(lateFocus.starts == 0 && lateFocus.seeks == 1 && lateFocus.position == 150
                && audio.requests == requests + 1 && audio.drops == drops + 1
                && audio.held == null, "slow focus started stale audio or kept focus during correction");
        AudioFocusRequest retired = audio.lastDropped;
        retired.listener.onAudioFocusChange(-1);
        check(!lateFocus.released, "withdrawn focus retired the player during correction");
        lateFocus.seeked.accept(lateFocus);
        retired.listener.onAudioFocusChange(-1);
        check(lateFocus.starts == 1 && !lateFocus.released && audio.held != retired
                && audio.requests == requests + 2, "wrong focus reacquisition or stale focus loss");

        MediaPlayer neverAligned = tap(0);
        neverAligned.length = 950;
        SystemClock.now += 100;
        neverAligned.prepared.accept(neverAligned);
        SystemClock.now += 120;
        neverAligned.seeked.accept(neverAligned);
        check(neverAligned.seeks == 2 && neverAligned.starts == 0, "no bounded correction");
        neverAligned.position = 2; // Completion gives a materially wrong actual position.
        neverAligned.seeked.accept(neverAligned);
        check(neverAligned.released && neverAligned.starts == 0 && audio.held == null,
                "out-of-sync or unbounded retry");
        silentOnReturn(neverAligned, "unsynchronized media");

        MediaPlayer revokedDuringCorrection = tap(0);
        revokedDuringCorrection.length = 950;
        SystemClock.now += 100;
        revokedDuringCorrection.prepared.accept(revokedDuringCorrection);
        SystemClock.now += 120;
        revokedDuringCorrection.seeked.accept(revokedDuringCorrection);
        check(revokedDuringCorrection.seeks == 2 && revokedDuringCorrection.starts == 0,
                "missing pending correction");
        visible = false;
        revokedDuringCorrection.seeked.accept(revokedDuringCorrection);
        check(revokedDuringCorrection.released && revokedDuringCorrection.starts == 0
                && audio.held == null, "revoked window played its corrected seek");
        visible = true;
        MediaPlayer next = tap(0);
        next.prepared.accept(next);
        revokedDuringCorrection.seeked.accept(revokedDuringCorrection);
        check(next.starts == 1 && !next.released, "late correction disturbed a new tap");
    }

    void checkFocusDuringAcquisition() {
        for (boolean denied : new boolean[] {false, true}) {
            MediaPlayer pending = tap(0);
            int drops = audio.drops, motions = bodies;
            audio.denied = denied;
            audio.requesting = candidate -> {
                candidate.listener.onAudioFocusChange(-2);
                candidate.listener.onAudioFocusChange(-1);
                check(!pending.released && audio.held == null, "pending focus cleaned up before reply");
            };
            pending.prepared.accept(pending);
            audio.requesting = ignored -> {};
            audio.denied = false;
            check(pending.released && pending.starts == 0 && audio.held == null
                    && audio.drops == drops + (denied ? 0 : 1) && bodies == motions,
                    "synchronous focus loss without valid acquisition");
            silentOnReturn(pending, "synchronous focus loss and result");
        }

        MediaPlayer lostThenReplaced = tap(0);
        int returned = audio.drops;
        audio.requesting = candidate -> {
            audio.requesting = ignored -> {};
            candidate.listener.onAudioFocusChange(-1);
            replaceWindow();
        };
        lostThenReplaced.prepared.accept(lostThenReplaced);
        check(lostThenReplaced.starts == 0 && audio.drops == returned + 1,
                "revoked pending grant was not returned");
        silentOnReturn(lostThenReplaced, "focus loss before reentrant window replacement");

        MediaPlayer duringModeCheck = tap(0);
        int drops = audio.drops;
        audio.requesting = candidate -> audio.reading = () -> {
            audio.reading = () -> {};
            candidate.listener.onAudioFocusChange(-1);
        };
        duringModeCheck.prepared.accept(duringModeCheck);
        audio.requesting = ignored -> {};
        check(duringModeCheck.released && duringModeCheck.starts == 0 && audio.held == null
                && audio.drops == drops + 1, "lost granted lease started after reentrant mode check");
        silentOnReturn(duringModeCheck, "focus loss during post-grant mode check");

        MediaPlayer replaced = tap(0);
        drops = audio.drops;
        audio.requesting = superseded -> {
            audio.requesting = ignored -> {};
            SystemClock.now += 12;
            replaceWindow();
            superseded.listener.onAudioFocusChange(-1);
        };
        replaced.prepared.accept(replaced);
        MediaPlayer resumed = MediaPlayer.last;
        check(replaced.released && replaced.starts == 0 && resumed != replaced
                && audio.drops == drops + 1 && audio.held == null, "returned grant leaked on window loss");
        AudioFocusRequest detached = audio.lastDropped;
        resumed.prepared.accept(resumed);
        check(resumed.position == 12, "window-only replacement retired or rewound a valid line");
        resumed.seeked.accept(resumed);
        detached.listener.onAudioFocusChange(-1);
        check(resumed.starts == 1 && !resumed.released && audio.held != null,
                "stale attempted focus retired resumed line");
    }

    void checkCorrectionErrors(boolean seekError) {
        MediaPlayer failed = tap(0);
        failed.length = 950;
        int drops = audio.drops, motions = bodies;
        audio.requesting = candidate -> {
            audio.requesting = ignored -> {};
            SystemClock.now += 150;
            failed.brokenSeek = seekError;
        };
        failed.prepared.accept(failed);
        if (!seekError) {
            check(failed.seeks == 1 && !failed.released, "no pending corrective seek");
            failed.brokenPosition = true;
            failed.seeked.accept(failed);
        }
        check(failed.released && failed.starts == 0 && audio.held == null
                && audio.drops == drops + 1 && bodies == motions && lips == motions,
                "failed correction touched motion or leaked focus");
        silentOnReturn(failed, seekError ? "failed corrective seek" : "failed corrective position read");
        MediaPlayer next = tap(0);
        next.prepared.accept(next);
        check(next.starts == 1 && !next.released && audio.held != null,
                "failed correction affected the next order");
    }

    void checkFatalStartFailures() {
        for (String reason : new String[] {"constructor", "source", "prepare", "duration",
                "initial seek", "position", "focus", "start"}) {
            MediaPlayer.failNext = reason;
            MediaPlayer failed = tap(0);
            int drops = audio.drops;
            if ("focus".equals(reason)) audio.during = () -> { throw new IllegalStateException("focus"); };
            if ("initial seek".equals(reason)) SystemClock.now += 11;
            if (failed != null && !failed.released) failed.prepared.accept(failed);
            audio.during = () -> {};
            check(audio.held == null && audio.drops - drops == ("start".equals(reason) ? 1 : 0),
                    reason + " leaked a focus lease");
            if (failed == null) {
                int requests = audio.requests, motions = bodies;
                replaceWindow();
                check(MediaPlayer.last == null && audio.requests == requests
                        && bodies == motions && lips == motions, reason + " reopened a failed voice");
            } else {
                check(failed.released && failed.starts == 0, reason + " unexpectedly kept a player");
                silentOnReturn(failed, reason);
            }
            MediaPlayer next = tap(0);
            next.prepared.accept(next);
            check(next.starts == 1 && audio.held != null, reason + " poisoned a new order of same file");
        }

        MediaPlayer old = tap(0);
        audio.during = () -> {
            audio.during = () -> {};
            SystemClock.now += 12;
            replaceWindow();
            throw new IllegalStateException("obsolete focus request");
        };
        old.prepared.accept(old);
        MediaPlayer current = MediaPlayer.last;
        check(old.released && current != old && !current.released,
                "obsolete exception released the replacement");
        current.prepared.accept(current);
        check(current.position == 12, "obsolete exception rewound the resumed voice");
        current.seeked.accept(current);
        check(current.starts == 1 && audio.held != null,
                "obsolete exception retired the still-valid order");
    }

    void checkPerformerWindowSuppression() {
        MediaPlayer first = tap(0);
        first.prepared.accept(first);
        check(first.starts == 1 && audio.held != null, "initial speech did not play");
        int motions = bodies, requests = audio.requests;
        SystemClock.now += 10;
        audio.mode = 1;
        replaceWindow();
        check(MediaPlayer.last == first && first.released && audio.held == null,
                "ringing replacement did not dispose the original player");
        SystemClock.now += 10;
        audio.mode = 0;
        replaceWindow();
        MediaPlayer revived = MediaPlayer.last;
        if (revived != first) {
            revived.prepared.accept(revived);
            if (revived.seeked != null) revived.seeked.accept(revived);
        }
        check(revived == first && audio.requests == requests && bodies == motions && lips == motions,
                "UI-suppressed line reopened after ringing cleared (starts="
                        + (revived == first ? 0 : revived.starts) + ")");

        MediaPlayer valid = tap(0);
        valid.prepared.accept(valid);
        check(valid.starts == 1, "fresh order was suppressed with previous same-key line");
        SystemClock.now += 10;
        motions = bodies;
        audio.reading = () -> {
            audio.reading = () -> {};
            SystemClock.now += 10;
            replaceWindow();
            audio.mode = 1; // Returns a denial for the retired older window, not the replacement.
        };
        replaceWindow();
        audio.mode = 0;
        MediaPlayer moved = MediaPlayer.last;
        check(moved != valid && valid.released && !moved.released,
                "obsolete UI mode query stopped the live same-line window");
        moved.prepared.accept(moved);
        check(moved.position == 20 && moved.seeks == 1, "same line did not seek on the live window");
        moved.seeked.accept(moved);
        check(moved.starts == 1 && bodies == motions && lips == motions,
                "stale UI denial retired the still-valid line or replayed its pose");

        SystemClock.now += 10;
        audio.reading = () -> {
            audio.reading = () -> {};
            check(performer.request("tap_successor"), "exact successor did not preempt within the old duration");
            audio.mode = 1; // The now-obsolete old order's mode query is about to return false.
        };
        replaceWindow();
        audio.mode = 0;
        MediaPlayer next = MediaPlayer.last;
        check(next != moved && moved.released && !next.released && bodies == motions + 1 && lips == bodies,
                "stale UI denial affected the admitted successor");
        next.prepared.accept(next);
        check(next.starts == 1 && audio.held != null, "successor could not start its own speech");
        SystemClock.now += 12;
        replaceWindow();
        MediaPlayer nextReplacement = MediaPlayer.last;
        check(nextReplacement != next && next.released, "stale retirement followed successor across windows");
        nextReplacement.prepared.accept(nextReplacement);
        nextReplacement.seeked.accept(nextReplacement);
        check(nextReplacement.starts == 1 && nextReplacement.position == 12
                && bodies == motions + 1 && lips == bodies,
                "valid successor did not keep its audio-only reseek");
    }

    void checkStartupRetirementOwnership() {
        MediaPlayer expired = tap(0);
        int opens = audio.requests;
        SystemClock.now += expired.length; // The body order is still running.
        expired.prepared.accept(expired);
        check(expired.released && expired.starts == 0 && audio.requests == opens,
                "already-ended clip requested focus");
        silentOnReturn(expired, "clip already ended at prepare");

        MediaPlayer old = tap(0);
        audio.reading = () -> {
            audio.reading = () -> {};
            SystemClock.now += 12;
            replaceWindow();
            audio.mode = 1; // This answer belongs to the old, retired window.
        };
        old.prepared.accept(old);
        audio.mode = 0;
        MediaPlayer replacement = MediaPlayer.last;
        check(old.released && old.starts == 0 && replacement != old && !replacement.released,
                "stale startup policy reply disposed the replacement player");
        int motions = bodies;
        replacement.prepared.accept(replacement);
        check(replacement.position == 12 && replacement.starts == 0, "valid replacement lost its seek");
        replacement.seeked.accept(replacement);
        check(replacement.starts == 1 && bodies == motions && lips == motions,
                "stale startup policy reply retired a valid order or replayed its pose");
    }

    void run() {
        performer.bind(session);
        session.resume();
        screen.present(null, () -> visible);
        for (int mode : new int[] {1, 2, 3, 4, 5, 6, -1}) {
            check(tap(mode) == null, "played during call or unavailable mode " + mode);
            audio.mode = 0;
            screen.lost();
            screen.present(null, () -> visible);
            check(MediaPlayer.last == null, "revived suppressed speech on a second window");
        }
        MediaPlayer pending = tap(0);
        audio.mode = 1;
        pending.prepared.accept(pending);
        check(pending.released && audio.requests == 0, "call while preparing");
        audio.mode = 0;
        silentOnReturn(pending, "ringing while preparing");
        MediaPlayer seeking = tap(0);
        SystemClock.now += 14;
        seeking.prepared.accept(seeking);
        check(seeking.position == 14, "incorrect seek");
        audio.mode = 2;
        seeking.seeked.accept(seeking);
        check(seeking.released && audio.requests == 0, "call during seek");
        audio.mode = 0;
        silentOnReturn(seeking, "call during seek");
        MediaPlayer shortClip = tap(0);
        SystemClock.now += 5;
        shortClip.prepared.accept(shortClip);
        SystemClock.now += 65;
        shortClip.seeked.accept(shortClip);
        check(shortClip.released && audio.requests == 0, "expired clip restarted during order");
        silentOnReturn(shortClip, "clip ended during seek");
        MediaPlayer late = tap(0);
        audio.during = () -> audio.mode = 3;
        late.prepared.accept(late);
        check(late.released && late.starts == 0 && audio.held == null && audio.drops == 1,
                "call during focus");
        audio.mode = 0;
        audio.during = () -> {};
        silentOnReturn(late, "call during focus");
        MediaPlayer expired = tap(0);
        audio.during = () -> SystemClock.now += 70;
        expired.prepared.accept(expired);
        check(expired.released && expired.starts == 0 && audio.drops == 2, "clip expired during focus");
        audio.during = () -> {};
        silentOnReturn(expired, "clip ended during focus");
        audio.during = () -> {};
        audio.denied = true;
        MediaPlayer denied = tap(0);
        denied.prepared.accept(denied);
        check(denied.released && denied.starts == 0 && audio.drops == 2, "focus denied");
        audio.denied = false;
        MediaPlayer stale = tap(0);
        visible = false;
        stale.prepared.accept(stale);
        check(stale.released && stale.starts == 0, "revoked window");
        visible = true;
        MediaPlayer revoking = tap(0);
        audio.during = () -> audio.reading = () -> visible = false;
        revoking.prepared.accept(revoking);
        check(revoking.released && revoking.starts == 0 && audio.drops == 3, "revoked during mode query");
        audio.during = audio.reading = () -> {};
        visible = true;
        MediaPlayer normal = tap(0);
        normal.prepared.accept(normal);
        check(normal.starts == 1 && audio.held != null, "normal speech missing");
        Object[] request = new Object[1];
        int[] position = {-1};
        normal.position = 8;
        voice.observeTouchPosition((token, ms) -> { request[0] = token; position[0] = ms; });
        check(request[0] != null && position[0] == 8, "only current playing touch position");
        visible = false;
        voice.observeTouchPosition((token, ms) -> { throw new AssertionError("revoked sample"); });
        visible = true;
        AudioFocusRequest previous = audio.held;
        MediaPlayer replacement = tap(0);
        replacement.prepared.accept(replacement);
        voice.observeTouchPosition((token, ms) -> check(token != request[0], "replacement has another clock"));
        previous.listener.onAudioFocusChange(-1);
        normal.finished.accept(normal);
        check(normal.released && !replacement.released && replacement.starts == 1, "stale loss");
        audio.held.listener.onAudioFocusChange(-2);
        check(replacement.released && audio.held == null && audio.drops == 5, "focus loss");
        silentOnReturn(replacement, "focus loss");

        // A texture change without an interruption still resumes the same line at its offset.
        MediaPlayer first = tap(0);
        first.prepared.accept(first);
        AudioFocusRequest retiredFocus = audio.held;
        SystemClock.now += 12;
        replaceWindow();
        MediaPlayer resumed = MediaPlayer.last;
        check(first.released && resumed != first, "uninterrupted line must reacquire");
        retiredFocus.listener.onAudioFocusChange(-1);
        first.finished.accept(first);
        resumed.prepared.accept(resumed);
        check(resumed.position == 12, "replacement lost shared motion clock");
        resumed.seeked.accept(resumed);
        check(resumed.starts == 1 && audio.held != null, "stale event killed resumed line");
        resumed.finished.accept(resumed);
        silentOnReturn(resumed, "completion");

        MediaPlayer failure = tap(0);
        check(failure.error.error(failure, 1, 0), "decoder error unhandled");
        silentOnReturn(failure, "decoder error");
        audio.denied = true;
        MediaPlayer refused = tap(0);
        refused.prepared.accept(refused);
        audio.denied = false;
        silentOnReturn(refused, "focus denial");
        MediaPlayer fresh = tap(0);
        fresh.prepared.accept(fresh);
        check(fresh.starts == 1 && audio.held != null, "fresh order for identical recording refused");
        checkSynchronization();
        String regression = System.getProperty("classic.test", "all");
        if ("all".equals(regression) || "focus".equals(regression)) checkFocusDuringAcquisition();
        if ("all".equals(regression) || "seek".equals(regression)) checkCorrectionErrors(true);
        if ("all".equals(regression) || "position".equals(regression)) checkCorrectionErrors(false);
        checkFatalStartFailures();
        checkStartupRetirementOwnership();
        checkPerformerWindowSuppression();
        muted = true;
        check(tap(0) == null, "mute");
        session.release();
        System.out.println("PASS: " + checks + " checks; " + bodies + " body/lip orders");
    }
    public static void main(String[] args) { new CallHost().run(); }
}"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("api", type=Path)
    parser.add_argument("classes", type=Path)
    args = parser.parse_args()
    here = Path(__file__).resolve()
    lifecycle = runpy.run_path(str(here.with_name("voice-construction-host.py")))
    source = here.parents[3] / "app/src/main/java/org/mimikko/launcher/companion"
    with tempfile.TemporaryDirectory(prefix="classic-call-host-") as out:
        root = Path(out)
        files = dict(MEDIA, CallHost=TEST, Handler=lifecycle["HANDLER"],
                     HandlerThread=lifecycle["THREAD"], Looper=lifecycle["LOOPER"])
        for name, data in files.items():
            (root / (name + ".java")).write_text(data, encoding="utf-8")
        cp = os.pathsep.join(map(str, (args.classes.resolve(), args.api.resolve())))
        subprocess.run(["java", "-m", "jdk.compiler/com.sun.tools.javac.Main", "-proc:none",
                        "-cp", cp, "-d", out, str(source / "ClassicVoice.java"),
                        str(source / "ClassicPerformer.java"), *(str(file) for file in sorted(root.glob("*.java")))], check=True)
        subprocess.run(["java", "-cp", out + os.pathsep + cp,
                        "org.mimikko.launcher.companion.CallHost"], check=True)


if __name__ == "__main__":
    main()
