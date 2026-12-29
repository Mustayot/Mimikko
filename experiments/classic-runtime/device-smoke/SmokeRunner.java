package org.mimikko.launcher.companion;

import android.app.Activity;
import android.app.Instrumentation;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.SurfaceTexture;
import android.media.AudioManager;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.FrameLayout;

import java.io.IOException;
import java.time.LocalTime;
import java.util.Collections;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicReference;
import java.util.function.BooleanSupplier;

import javax.microedition.khronos.opengles.GL10;

/** Runs on an explicitly selected, disposable foreground device. No real character input. */
public final class SmokeRunner extends Instrumentation {
    private static final String BODY = SyntheticPack.BODY;
    private static final String LIP = SyntheticPack.LIP;
    private static final int FULL = 120;
    private static final int SMALL = 96;

    private final AtomicInteger opened = new AtomicInteger();
    private final AtomicInteger modelsReleased = new AtomicInteger();
    private final AtomicInteger speechAttempts = new AtomicInteger();
    private final AtomicBoolean holdArmed = new AtomicBoolean(true);
    private final CountDownLatch firstDrawHeld = new CountDownLatch(1);
    private final CountDownLatch allowFirstSwap = new CountDownLatch(1);
    private final AtomicReference<Draw> initialTap = new AtomicReference<>();
    private final AtomicInteger starts = new AtomicInteger();
    private final AtomicInteger completions = new AtomicInteger();
    private final Map<Integer, Draw> firstFrame = new ConcurrentHashMap<>();
    private final AtomicReference<String> failure = new AtomicReference<>();
    private SmokeActivity activity;
    private SharedPreferences prefs;
    private ClassicSurface surface;
    private ClassicPerformer performer;
    private ClassicSession session;

    @Override public void onCreate(Bundle arguments) {
        super.onCreate(arguments);
        start();
    }

    @Override public void onStart() {
        Bundle report = new Bundle();
        int status = Activity.RESULT_CANCELED;
        try {
            exercise();
            status = Activity.RESULT_OK;
            report.putString("stream", "\nCLASSIC_TEXTURE_EGL_MEDIA=PASS\nCLASSIC_PRODUCTION_VOICE=PASS\n");
        } catch (Exception | AssertionError error) {
            report.putString("stream", "\nCLASSIC_TEXTURE_EGL_MEDIA=FAIL: "
                    + error.getClass().getSimpleName() + ": " + error.getMessage() + "\n");
        } finally {
            allowFirstSwap.countDown();
            if (activity != null) {
                try {
                    ui(() -> {
                        if (session != null) session.release();
                        activity.finish();
                    });
                } catch (AssertionError error) {
                    status = Activity.RESULT_CANCELED;
                    report.putString("stream", "\nCLASSIC_TEXTURE_EGL_MEDIA=FAIL: UI cleanup\n");
                }
            }
            finish(status, report);
        }
    }

    private void exercise() throws IOException {
        Intent intent = new Intent(getTargetContext(), SmokeActivity.class);
        intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        activity = (SmokeActivity) startActivitySync(intent);
        ClassicPack pack = SyntheticPack.load(activity);
        ui(() -> attach(pack));
        awaitUi("foreground TextureView before GL start",
                () -> activity.hasWindowFocus() && surface.isAvailable());
        ui(session::resume);
        try {
            // The GL owner has loaded/drawn, but the probe does not return to eglSwapBuffers yet.
            await("first draw held before EGL swap after resume", () -> firstDrawHeld.getCount() == 0);
            ui(() -> check(opened.get() > 0 && surface.isAvailable() && activity.hasWindowFocus()
                            && !performer.canDispatch() && !performer.request("tap_probe")
                            && speechAttempts.get() == 0 && starts.get() == 0,
                    "Resumed session admitted commands before its first swap"));
        } finally {
            allowFirstSwap.countDown();
        }
        awaitUi("first EGL swap and red TextureView readback",
                () -> performer.canDispatch() && pixel(Color.RED));
        firstAfter(0, FULL, null, null);
        ui(() -> tap());
        await("first MediaPlayer start and Vorbis completion",
                () -> starts.get() == 1 && completions.get() == 1);
        awaitUi("blue body frame", () -> pixel(Color.BLUE));
        Draw admitted = initialTap.get();
        check(admitted != null && admitted.bodyStart > 0 && admitted.bodyStart == admitted.lipStart,
                "Initially admitted tap did not share one body/lip clock");

        int beforeResize = opened.get();
        ui(() -> {
            // Resetting the EGL context must not reset the admitted body/lip timestamps.
            prefs.edit().putBoolean("muted", true).apply();
            performer.voicePolicyChanged();
            surface.setLayoutParams(new FrameLayout.LayoutParams(SMALL, SMALL));
        });
        awaitUi("resized surface with replacement EGL swap",
                () -> performer.canDispatch() && surface.getWidth() == SMALL
                        && foundAfter(beforeResize, SMALL) != null && pixel(Color.BLUE));
        Draw resized = firstAfter(beforeResize, SMALL, BODY, LIP);
        check(resized.bodyStart == admitted.bodyStart && resized.lipStart == admitted.lipStart,
                "Resize did not preserve the initially admitted tap clock");

        int beforeDetach = opened.get();
        AtomicReference<SurfaceTexture> previous = new AtomicReference<>();
        ui(() -> {
            previous.set(surface.getSurfaceTexture());
            activity.frame.removeView(surface);
        });
        awaitUi("destroyed Android SurfaceTexture and rejected command",
                () -> !surface.isAvailable() && !performer.canDispatch()
                        && !performer.request("tap_probe"));
        ui(() -> activity.frame.addView(surface, new FrameLayout.LayoutParams(FULL, FULL)));
        awaitUi("distinct SurfaceTexture and current blue replacement swap",
                () -> surface.isAvailable() && surface.getSurfaceTexture() != previous.get()
                        && performer.canDispatch() && foundAfter(beforeDetach, FULL) != null
                        && pixel(Color.BLUE));
        Draw reattached = firstAfter(beforeDetach, FULL, BODY, LIP);
        check(reattached.bodyStart == admitted.bodyStart && reattached.lipStart == admitted.lipStart,
                "Recreation did not preserve the initially admitted tap clock");

        int beforePause = opened.get();
        ui(() -> {
            session.pause();
            check(!performer.canDispatch() && !performer.request("tap_probe"), "Paused action gate");
            session.resume();
        });
        awaitUi("real pause cleared tracks; fresh red first swap",
                () -> performer.canDispatch() && foundAfter(beforePause, FULL) != null && pixel(Color.RED));
        firstAfter(beforePause, FULL, null, null);
        ui(() -> tap());
        awaitUi("muted tap still renders its body/lip order", () -> pixel(Color.BLUE));
        // Keep the muted window live longer than the generated clip to catch a delayed start.
        SystemClock.sleep(1400);
        ui(() -> session.release());
        await("all synthetic model release callbacks", () -> modelsReleased.get() == opened.get());
        check(opened.get() >= 4 && speechAttempts.get() == 1
                        && starts.get() == 1 && completions.get() == 1,
                "Unexpected context or voice count");
        exerciseProductionVoice(pack);
    }

    private void exerciseProductionVoice(ClassicPack pack) {
        // Test the production media owner separately. Renderer/performer dispatch
        // above still uses its existing counted speaker and assertions.
        AtomicReference<ClassicVoice> speaker = new AtomicReference<>();
        AtomicReference<ClassicPerformer.Speech> utterance = new AtomicReference<>();
        AtomicBoolean live = new AtomicBoolean(true);
        AtomicReference<Integer> playing = new AtomicReference<>();
        ViewTreeObserver.OnWindowFocusChangeListener focus = focused -> {
            if (focused) return;
            // A covered probe cannot reacquire its old synthetic order.
            live.set(false);
            ClassicVoice voice = speaker.get();
            if (voice != null) voice.stop();
        };
        AtomicReference<ViewTreeObserver> focusOwner = new AtomicReference<>();
        try {
            ui(() -> {
                check(activity.hasWindowFocus(), "Production speech probe is not foreground");
                AudioManager audio = activity.getSystemService(AudioManager.class);
                check(audio != null, "Android audio service unavailable");
                SharedPreferences testOnly = activity.getSharedPreferences(
                        "classic-voice-production-probe", android.content.Context.MODE_PRIVATE);
                ClassicVoice voice = new ClassicVoice(pack, audio, testOnly);
                speaker.set(voice);
                ViewTreeObserver observer = activity.getWindow().getDecorView().getViewTreeObserver();
                focusOwner.set(observer);
                observer.addOnWindowFocusChangeListener(focus);
                check(voice.canSpeak(ClassicPerformer.VoiceSource.TOUCH),
                        "Android did not allow the production speech probe to start");
                // Submit an order already 180 ms old so the actual MediaPlayer
                // must seek against the monotonic order instead of playing from zero.
                ClassicPerformer.Speech line = new ClassicPerformer.Speech(SyntheticPack.VOICE,
                        SystemClock.elapsedRealtime() - 180, 1200, ClassicPerformer.VoiceSource.TOUCH);
                utterance.set(line);
                voice.play(line, live::get);
            });
            await("active Android production player on the aged order", () -> {
                if (playing.get() != null) return true;
                speaker.get().observeTouchPosition((request, position) -> {
                    long elapsed = SystemClock.elapsedRealtime() - utterance.get().start;
                    // Device readback can add jitter beyond ClassicVoice's start gate.
                    // This is a smoke bound, not a measured original sync tolerance.
                    if (position >= 120 && Math.abs(elapsed - position) <= 110) {
                        playing.compareAndSet(null, position);
                    }
                });
                return false;
            });
            await("terminal production voice lease", () -> utterance.get().retired());
            ui(() -> check(live.get() && activity.hasWindowFocus(), "Production speech probe lost foreground"));
        } finally {
            live.set(false);
            ClassicVoice voice = speaker.get();
            ui(() -> {
                ViewTreeObserver previous = focusOwner.get();
                ViewTreeObserver observer = previous != null && previous.isAlive() ? previous
                        : activity.getWindow().getDecorView().getViewTreeObserver();
                if (observer.isAlive()) observer.removeOnWindowFocusChangeListener(focus);
                if (voice != null) voice.release();
            });
        }
    }

    private void attach(ClassicPack pack) {
        prefs = CompanionVoiceControls.preferences(activity);
        prefs.edit().clear().apply(); // This isolated instrumentation app only.
        AudioManager audio = activity.getSystemService(AudioManager.class);
        check(audio != null, "Android audio service unavailable");
        ProbeSpeech voice = new ProbeSpeech(pack, audio,
                () -> activity.hasWindowFocus() && !CompanionVoiceControls.muted(prefs),
                speechAttempts::incrementAndGet, starts::incrementAndGet, completions::incrementAndGet,
                () -> failure.compareAndSet(null, "Generated tone was not playable"));
        surface = new ClassicSurface(activity, pack, ProbeModel::new, current -> {
            if (current.getAsBoolean()) failure.compareAndSet(null, "EGL render loop failed");
        });
        Handler main = new Handler(Looper.getMainLooper());
        ClassicSession.Timer timer = new ClassicSession.Timer() {
            @Override public long now() { return SystemClock.elapsedRealtime(); }
            @Override public boolean schedule(Runnable callback, long delay) {
                return main.postDelayed(callback, delay);
            }
            @Override public void cancel(Runnable callback) { main.removeCallbacks(callback); }
        };
        performer = new ClassicPerformer(pack.actions, new ClassicActionTiming(Collections.emptyList()),
                timer, () -> LocalTime.NOON, activity::hasWindowFocus,
                source -> !CompanionVoiceControls.muted(prefs)
                        && (source == ClassicPerformer.VoiceSource.REGULAR
                                || source == ClassicPerformer.VoiceSource.TOUCH && CompanionVoiceControls.touchEnabled(prefs)),
                surface, voice);
        session = new ClassicSession(performer, timer, () -> {});
        performer.bind(session);
        surface.bind(new ClassicHomePlayback(performer));
        activity.frame.addView(surface, new FrameLayout.LayoutParams(FULL, FULL));
    }

    private void tap() {
        long now = SystemClock.uptimeMillis();
        check(gesture(now, android.view.MotionEvent.ACTION_DOWN), "Current first frame not hittable");
        check(gesture(now, android.view.MotionEvent.ACTION_UP), "Tap was not handled");
    }

    private boolean gesture(long down, int action) {
        float middle = surface.getWidth() * 0.5f;
        android.view.MotionEvent event = android.view.MotionEvent.obtain(
                down, SystemClock.uptimeMillis(), action, middle, middle, 0);
        try {
            return surface.dispatchTouchEvent(event);
        } finally {
            event.recycle();
        }
    }

    private boolean pixel(int expected) {
        if (surface.getVisibility() != View.VISIBLE || !surface.isAvailable()) return false;
        Bitmap pixels = surface.getBitmap(8, 8);
        if (pixels == null) return false;
        try {
            return pixels.getPixel(4, 4) == expected;
        } finally {
            pixels.recycle();
        }
    }

    private Draw foundAfter(int previous, int extent) {
        for (int id = previous + 1; id <= opened.get(); id++) {
            Draw draw = firstFrame.get(id);
            if (draw != null && draw.width == extent && draw.height == extent) return draw;
        }
        return null;
    }

    private Draw firstAfter(int previous, int extent, String body, String lip) {
        Draw draw = foundAfter(previous, extent);
        check(draw != null && java.util.Objects.equals(draw.body, body)
                && java.util.Objects.equals(draw.lip, lip),
                "Tracks or viewport mismatch on first draw after window #" + previous);
        return draw;
    }

    private final class ProbeModel implements ClassicSurface.Model {
        private final int id = opened.incrementAndGet();
        private GL10 gl;
        private String body;
        private String lip;
        private long bodyStart, lipStart;

        @Override public void load(GL10 target, ClassicPack ignored) {
            gl = target;
            if (target.glGetString(GL10.GL_VERSION) == null) {
                throw new IllegalStateException("Not a current GLES context");
            }
        }

        @Override public void idle() { body = null; lip = null; }

        @Override public void body(String key, int in, int out, long start) {
            body = key;
            bodyStart = start;
        }

        @Override public void lip(String key, long start) {
            lip = key;
            lipStart = start;
        }

        @Override public ClassicFrame draw(int width, int height) {
            Draw sample = new Draw(width, height, body, lip, bodyStart, lipStart);
            firstFrame.putIfAbsent(id, sample);
            gl.glViewport(0, 0, width, height);
            boolean tap = BODY.equals(body) && LIP.equals(lip);
            gl.glClearColor(tap ? 0 : 1, 0, tap ? 1 : 0, 1);
            gl.glClear(GL10.GL_COLOR_BUFFER_BIT);
            if (gl.glGetError() != GL10.GL_NO_ERROR) throw new IllegalStateException("GLES draw failed");
            if (tap) initialTap.compareAndSet(null, sample);
            if (holdArmed.compareAndSet(true, false)) {
                firstDrawHeld.countDown();
                try {
                    if (!allowFirstSwap.await(10, TimeUnit.SECONDS)) {
                        throw new IllegalStateException("First EGL swap latch timed out");
                    }
                } catch (InterruptedException stopped) {
                    Thread.currentThread().interrupt();
                    throw new IllegalStateException("First EGL swap latch interrupted", stopped);
                }
            }
            ClassicHitAreas areas = new ClassicHitAreas(Collections.singletonList(
                    ClassicHitAreas.Region.fromVertices(ClassicHitAreas.TAP, "tap_probe",
                            2, 2, new float[] {0, 0, 2, 2})));
            return new ClassicFrame(areas, new float[] {
                    1, 0, 0, 0, 0, -1, 0, 0, 0, 0, 1, 0, -1, 1, 0, 1}, width, height);
        }

        @Override public void release() { modelsReleased.incrementAndGet(); }
    }

    private static final class Draw {
        final int width, height;
        final String body, lip;
        final long bodyStart, lipStart;

        Draw(int width, int height, String body, String lip, long bodyStart, long lipStart) {
            this.width = width;
            this.height = height;
            this.body = body;
            this.lip = lip;
            this.bodyStart = bodyStart;
            this.lipStart = lipStart;
        }
    }

    private void ui(Runnable action) {
        AtomicReference<Throwable> thrown = new AtomicReference<>();
        runOnMainSync(() -> {
            try {
                action.run();
            } catch (RuntimeException | AssertionError error) {
                thrown.set(error);
            }
        });
        if (thrown.get() != null) throw new AssertionError(thrown.get());
    }

    private void awaitUi(String phase, BooleanSupplier condition) {
        boolean[] result = {false};
        await(phase, () -> {
            ui(() -> result[0] = condition.getAsBoolean());
            return result[0];
        });
    }

    private void await(String phase, BooleanSupplier condition) {
        long deadline = SystemClock.elapsedRealtime() + 5000;
        do {
            check(failure.get() == null, phase + ": " + failure.get());
            if (condition.getAsBoolean()) return;
            SystemClock.sleep(25);
        } while (SystemClock.elapsedRealtime() < deadline);
        throw new AssertionError("Timed out: " + phase);
    }

    private static void check(boolean good, String message) {
        if (!good) throw new AssertionError(message);
    }
}
