package org.mimikko.launcher.companion;

import android.app.Activity;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.SurfaceTexture;
import android.media.AudioAttributes;
import android.media.AudioManager;
import android.os.Build;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Gravity;
import android.view.TextureView;
import android.view.ViewConfiguration;
import android.view.WindowManager;
import android.widget.FrameLayout;

import java.io.IOException;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** One private run per Activity, no retained bitmaps, media files or persisted results. */
public final class PlaybackActivity extends Activity {
    private final Handler ui = new Handler(Looper.getMainLooper());
    private final PlaybackEvidence evidence = new PlaybackEvidence();
    private FrameLayout host;
    private ClassicPlaybackTrial.Playback playback;
    private TextureView view;
    private PlaybackSpec spec;
    private BooleanSupplier lease;
    private Consumer<String> done;
    private boolean resumed, used, closed;
    private int tapCount;
    private long origin, presentedAt = -1, idleAt = -1, tapAt = -1, returnedAt = -1;
    private boolean idle, tapped, returned, focused;
    private long tapDeadline = -1;

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        host = new FrameLayout(this);
        setContentView(host);
    }

    void begin(PlaybackSpec spec, ClassicPlaybackTrial trial, SharedPreferences prefs, Consumer<String> done) {
        if (used || !resumed || closed) { done.accept("OWNER_UNAVAILABLE"); return; }
        used = true;
        origin = SystemClock.elapsedRealtime();
        this.spec = spec;
        this.done = done;
        try {
            // Manifest opt-out covers other apps. On Q+ also decline system playback capture.
            // This setting is local to the isolated rehearsal process, never the ordinary app.
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                AudioManager audio = getSystemService(AudioManager.class);
                if (audio == null) throw new IllegalStateException("Playback capture policy unavailable");
                audio.setAllowedCapturePolicy(AudioAttributes.ALLOW_CAPTURE_BY_NONE);
                if (audio.getAllowedCapturePolicy() != AudioAttributes.ALLOW_CAPTURE_BY_NONE) {
                    throw new IllegalStateException("Playback capture policy unavailable");
                }
            }
            playback = trial.bind(this, prefs, spec.timing, () -> spec.localTime,
                    () -> resumed && !closed && hasWindowFocus(), current -> {
                        if (!current.getAsBoolean()) return;
                        if (lease != null) { end("WINDOW_REPLACED"); return; }
                        lease = current;
                        presentedAt = elapsed();
                    }, current -> { if (current.getAsBoolean()) end("RENDER_FAILED"); },
                    () -> end("SESSION_RELEASED"));
            view = (TextureView) playback.view();
            host.addView(view, new FrameLayout.LayoutParams(spec.width, spec.height, Gravity.CENTER));
            playback.resume();
            ui.post(poll);
        } catch (RuntimeException | LinkageError unavailable) { end("BIND_FAILED"); }
    }

    private final Runnable poll = new Runnable() {
        @Override public void run() {
            if (closed) return;
            try {
                if (lease != null && !lease.getAsBoolean()) { end("WINDOW_LOST"); return; }
                if (lease != null && hasWindowFocus()) {
                    playback.refreshPresentation();
                    if (tapDeadline < 0 && playback.bodyCommands() != 0) {
                        if (view.getWidth() != spec.width || view.getHeight() != spec.height
                                || host.getWidth() < spec.width || host.getHeight() < spec.height) {
                            end("VIEWPORT_MISMATCH"); return;
                        }
                        idle = true;
                        idleAt = elapsed();
                        capture(true);
                        int before = playback.bodyCommands();
                        if (!playback.submitTap(spec.x, spec.y) || playback.bodyCommands() != before) {
                            end("INPUT_DENIED"); return;
                        }
                        tapDeadline = SystemClock.elapsedRealtime() + ViewConfiguration.getDoubleTapTimeout() + 500L;
                    }
                    if (tapDeadline >= 0 && !tapped) {
                        long confirmed = playback.tapAt();
                        if (confirmed >= 0 && confirmed <= tapDeadline) {
                            tapped = true;
                            tapAt = confirmed - origin;
                            tapCount = playback.tapBodyCommand();
                        } else if (SystemClock.elapsedRealtime() >= tapDeadline) {
                            end("GESTURE_NOT_CONFIRMED"); return;
                        }
                    }
                    // An ordinary idle can repeat while Android decides the tap. Count only a
                    // later order after the accepted native confirmation, not after synthetic UP.
                    if (tapped && playback.bodyCommands() > tapCount) {
                        returned = true;
                        returnedAt = elapsed();
                        end("SEQUENCE_OBSERVED");
                        return;
                    } else if (tapped) {
                        capture(false);
                        playback.observeTouchPosition((token, ms) -> ui.post(() -> {
                            if (!closed && lease.getAsBoolean() && playback.bodyCommands() == tapCount) {
                                evidence.position(token, ms);
                            }
                        }));
                    }
                }
                ui.postDelayed(this, 24);
            } catch (RuntimeException | LinkageError unavailable) { end("SAMPLE_UNAVAILABLE"); }
        }
    };

    // Sample only this TextureView. Two differently initialized destinations reject unwritten copies.
    private void capture(boolean baseline) {
        SurfaceTexture texture = view.getSurfaceTexture();
        if (texture == null || !view.isAvailable() || !view.isAttachedToWindow()) return;
        long stamp = texture.getTimestamp();
        if (stamp <= 0) return;
        Bitmap bitmap = Bitmap.createBitmap(64, 64, Bitmap.Config.ARGB_8888);
        try {
            int[] a = copy(bitmap, VisualSurfaceLease.COPY_START_A);
            int[] b = copy(bitmap, VisualSurfaceLease.COPY_START_B);
            if (a == null || b == null || texture != view.getSurfaceTexture()
                    || stamp != texture.getTimestamp() || !lease.getAsBoolean()) return;
            int visible = VisualSurfaceLease.copiedVisible(a, b);
            if (visible == 0 || visible == a.length) return;
            if (baseline) evidence.before(stamp, a); else evidence.during(stamp, a);
        } catch (IOException | IllegalStateException notComparable) {
            // Keep command, visual and player outcomes independent.
        } finally { bitmap.recycle(); }
    }

    private int[] copy(Bitmap bitmap, int sentinel) {
        bitmap.eraseColor(sentinel);
        if (view.getBitmap(bitmap) != bitmap) return null;
        int[] pixels = new int[64 * 64];
        bitmap.getPixels(pixels, 0, 64, 0, 0, 64, 64);
        return pixels;
    }

    private long elapsed() { return SystemClock.elapsedRealtime() - origin; }

    void end(String reason) {
        if (closed) return;
        closed = true;
        ui.removeCallbacks(poll);
        try {
            if (playback != null) playback.close();
        } finally {
            host.removeAllViews();
            playback = null;
            if (done != null) done.accept(reason + "\nidle_body=" + idle + "\ncoordinate_tap_body=" + tapped
                    + "\nobserved_elapsed_ms(presented,idle,tap,return)=" + presentedAt + "," + idleAt + "," + tapAt + "," + returnedAt
                    + "\nreturn_idle_body=" + returned + "\nsampled_pixels_changed_during_tap=" + evidence.changed
                    + "\ntouch_player_position_advanced=" + evidence.advanced
                    + "\naudible_output=NOT_MEASURED\nlip_sync_fidelity=NOT_MEASURED");
        }
    }

    @Override public void onWindowFocusChanged(boolean focus) {
        super.onWindowFocusChanged(focus);
        boolean lost = focused && !focus;
        focused = focus;
        if (used && lost) end("WINDOW_COVERED");
    }

    @Override protected void onResume() { super.onResume(); resumed = true; }
    @Override protected void onPause() {
        resumed = false;
        if (used) end("ACTIVITY_PAUSED");
        super.onPause();
    }
    @Override protected void onDestroy() { end("ACTIVITY_DESTROYED"); super.onDestroy(); }
}
