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
import android.widget.FrameLayout;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.time.LocalTime;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import java.util.Random;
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
    private static final String IDLE = "motions/idle.mimikko.mtn";
    private static final String BODY = "motions/probe.mimikko.mtn";
    private static final String LIP = "lipsync/probe.mimikko.mtn";
    private static final String VOICE = "sounds/probe.mimikko.ogg";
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
            report.putString("stream", "\nCLASSIC_TEXTURE_EGL_MEDIA=PASS\n");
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
        ClassicPack pack = syntheticPack();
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
        SystemClock.sleep(600);
        ui(() -> session.release());
        await("all synthetic model release callbacks", () -> modelsReleased.get() == opened.get());
        check(opened.get() >= 4 && speechAttempts.get() == 1
                        && starts.get() == 1 && completions.get() == 1,
                "Unexpected context or voice count");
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

    private ClassicPack syntheticPack() throws IOException {
        File dir = Files.createTempDirectory(activity.getCacheDir().toPath(), "classic-smoke-").toFile();
        Map<String, File> approved = new HashMap<>();
        write(approved, dir, "meta.json", "{\"id\":\"synthetic\"}");
        write(approved, dir, "action_categories.json",
                "[{\"id\":\"a\",\"machineName\":\"idle\",\"priority\":1},"
                        + "{\"id\":\"b\",\"machineName\":\"tap_probe\",\"priority\":2}]");
        write(approved, dir, "actions.json", "[" + action("a", IDLE, null)
                + "," + action("b", BODY, VOICE) + "]");
        write(approved, dir, ClassicVariant.settingKey("test", "base"),
                "{\"model\":\"../test.moc\",\"physics\":\"../test.physics.json\","
                        + "\"hit_areas\":\"../test.hitarea.json\",\"textures\":[\"textures/mock.png\"]}");

        // Files referenced by the synthetic Model are opaque keys, not claimed Cubism inputs.
        File placeholder = new File(dir, "opaque-key");
        Files.write(placeholder.toPath(), new byte[] {0});
        for (String key : new String[] {IDLE, BODY, LIP, "skins/test/test.moc",
                "skins/test/test.physics.json", "skins/test/test.hitarea.json",
                "skins/test/base/textures/mock.png"}) approved.put(key, placeholder);

        File tone = new File(dir, "synthetic.ogg");
        try (InputStream input = activity.getAssets().open("probe.ogg")) {
            Files.copy(input, tone.toPath());
        }
        approved.put(VOICE, tone);
        return new ClassicPack(approved, "test", "base", "en", 1, "", new Random(1));
    }

    private static String action(String category, String body, String voice) {
        return "{\"categoryId\":\"" + category + "\",\"servantId\":\"synthetic\",\"motionPath\":\""
                + body + "\",\"soundPath\":" + (voice == null ? "null" : "\"" + voice + "\"")
                + ",\"durMsec\":20000,\"fadeInMsec\":25,\"fadeOutMsec\":25,"
                + "\"salutation\":\"\",\"language\":\"en\",\"level\":1}";
    }

    private static void write(Map<String, File> approved, File dir, String key, String text)
            throws IOException {
        File file = Files.createTempFile(dir.toPath(), "index-", ".json").toFile();
        Files.write(file.toPath(), text.getBytes(StandardCharsets.UTF_8));
        approved.put(key, file);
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
