package org.mimikko.launcher.companion;

import android.app.Activity;
import android.app.Instrumentation;
import android.content.Intent;
import android.graphics.Bitmap;
import android.os.Bundle;

import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicReference;

/** Self-instrumented test APK. Starts only the private test activity in its own app process. */
public final class VisualProbeRunner extends Instrumentation {
    private boolean modeSupplied;
    private String mode;
    @Override public void onCreate(Bundle arguments) {
        super.onCreate(arguments);
        modeSupplied = arguments != null && arguments.containsKey("mode");
        mode = modeSupplied ? arguments.getString("mode") : null;
        start();
    }

    @Override public void onStart() {
        Bundle report = new Bundle();
        VisualProbeActivity activity = null;
        int status = Activity.RESULT_CANCELED;
        String marker = "physics".equals(mode) ? "CLASSIC_ANDROID_PHYSICS" : "CLASSIC_ANDROID_VISUAL";
        try {
            boolean physics = VisualProbePhase.physicsMode(modeSupplied, mode);
            // Read the fixed private manifest and pin the actual bytes once, off the UI thread.
            VisualTrialPair<VisualProbeSpec> pair = new VisualTrialPair<>(
                    VisualProbeSpec.read(getTargetContext().getFilesDir().toPath()));
            Intent run = new Intent(getTargetContext(), VisualProbeActivity.class);
            run.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            activity = (VisualProbeActivity) startActivitySync(run);
            report.putString("stream", physics ? rehearsePhysics(activity, pair) : rehearseShape(activity, pair));
            status = Activity.RESULT_OK;
        } catch (Exception | AssertionError unavailable) {
            // Do not print file paths, digests, asset keys or private manifest contents.
            report.putString("stream", "\n" + marker + "=FAIL ("
                    + unavailable.getClass().getSimpleName() + "): "
                    + (unavailable instanceof ProbeFailure ? unavailable.getMessage()
                            : "Cannot complete isolated visual qualification") + "\n");
        } finally {
            if (activity != null) {
                VisualProbeActivity owner = activity;
                runOnMainSync(owner::finish);
            }
            finish(status, report);
        }
    }

    private String rehearseShape(VisualProbeActivity activity, VisualTrialPair<VisualProbeSpec> pair)
            throws Exception {
        VisualProbeActivity.Outcome original = trial(activity, pair, VisualProbePhase.SHAPE);
        Path image;
        try {
            image = saveReadback(activity, original.image);
        } finally {
            original.image.recycle();
        }
        VisualProbeActivity.Outcome cleared = trial(activity, pair, VisualProbePhase.SHAPE_CLEAR);
        cleared.image.recycle();
        return "\nCLASSIC_ANDROID_VISUAL=PASS\n"
                + "EGL actual " + original.rendered.width + "x" + original.rendered.height
                + ", renderer " + original.rendered.renderer + "\n"
                + "original GLES/TextureView visible pixels " + original.rendered.visiblePixels
                + "/" + original.displayedPixels + "\ncleared GLES/TextureView visible pixels "
                + cleared.rendered.visiblePixels + "/" + cleared.displayedPixels
                + "\nprivate TextureView evidence: " + image.getFileName() + "\n";
    }

    private String rehearsePhysics(VisualProbeActivity activity, VisualTrialPair<VisualProbeSpec> pair)
            throws Exception {
        VisualProbeActivity.Outcome control = null, pulse = null, blank = null;
        try {
            control = trial(activity, pair, VisualProbePhase.PHYSICS_REFERENCE);
            pulse = trial(activity, pair, VisualProbePhase.PHYSICS_PULSE);
            blank = trial(activity, pair, VisualProbePhase.PHYSICS_CLEAR);
            compareWindows(control.rendered, pulse.rendered);
            compareWindows(control.rendered, blank.rendered);
            int eglChanged = VisualProbePhase.changed(control.rendered.physicsReadback,
                    pulse.rendered.physicsReadback, blank.rendered.physicsReadback);
            int textureChanged = VisualProbePhase.changed(pixels(control.image),
                    pixels(pulse.image), pixels(blank.image));
            Path image = saveReadback(activity, pulse.image);
            return "\nCLASSIC_ANDROID_PHYSICS=PASS\n"
                    + "EGL/TextureView changed pixels after diagnostic input ended: "
                    + eglChanged + "/" + textureChanged + "\n"
                    + "Private TextureView pulse evidence: " + image.getFileName() + "\n";
        } finally {
            if (control != null) control.image.recycle();
            if (pulse != null) pulse.image.recycle();
            if (blank != null) blank.image.recycle();
        }
    }

    private static void compareWindows(ClassicAndroidVisualProbe.Result before,
            ClassicAndroidVisualProbe.Result after) throws IOException {
        if (before.width != after.width || before.height != after.height
                || before.renderer == null || !before.renderer.equals(after.renderer)) {
            throw new IOException("Physics comparison requires the same EGL dimensions and renderer");
        }
    }

    private static int[] pixels(Bitmap image) {
        int width = image.getWidth(), height = image.getHeight();
        int[] data = new int[width * height];
        image.getPixels(data, 0, width, 0, 0, width, height);
        return data;
    }

    private VisualProbeActivity.Outcome trial(VisualProbeActivity activity,
            VisualTrialPair<VisualProbeSpec> pair, VisualProbePhase phase) throws Exception {
        CountDownLatch done = new CountDownLatch(1);
        AtomicReference<VisualProbeActivity.Outcome> observed = new AtomicReference<>();
        runOnMainSync(() -> activity.start(pair, phase, outcome -> {
            observed.set(outcome);
            done.countDown();
        }));
        if (!done.await(25, TimeUnit.SECONDS)) throw new ProbeFailure(
                phase.clear ? "No exact control update" : "No exact original update");
        VisualProbeActivity.Outcome outcome = observed.get();
        if (outcome.error != null) throw new ProbeFailure(
                (phase.clear ? "Cleared-atlas phase" : "Original phase")
                        + " did not produce a qualified TextureView readback", outcome.error);
        return outcome;
    }

    private static Path saveReadback(VisualProbeActivity activity, Bitmap image) throws IOException {
        Path output = Files.createTempFile(activity.getCacheDir().toPath(), "classic-frame-", ".png");
        try (FileOutputStream file = new FileOutputStream(output.toFile())) {
            if (!image.compress(Bitmap.CompressFormat.PNG, 100, file)) throw new IOException("PNG write failed");
        }
        return output;
    }

    private static final class ProbeFailure extends IOException {
        ProbeFailure(String message) { super(message); }
        ProbeFailure(String message, Throwable cause) { super(message, cause); }
    }
}
