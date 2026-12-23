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
    private String mode;
    @Override public void onCreate(Bundle arguments) {
        super.onCreate(arguments);
        mode = arguments == null ? "original" : arguments.getString("classic_visual_mode", "original");
        start();
    }

    @Override public void onStart() {
        Bundle report = new Bundle();
        VisualProbeActivity activity = null;
        int status = Activity.RESULT_CANCELED;
        boolean synthetic = "synthetic".equals(mode);
        String marker = synthetic ? "CLASSIC_ANDROID_VISUAL_SYNTHETIC" : "CLASSIC_ANDROID_VISUAL";
        try {
            if (!synthetic && !"original".equals(mode)) throw new ProbeFailure("Unknown visual test mode");
            VisualProbeSpec input = synthetic
                    ? VisualSyntheticFixture.load(getTargetContext().getCacheDir().toPath())
                    : VisualProbeSpec.read(getTargetContext().getFilesDir().toPath());
            VisualTrialPair<VisualProbeSpec> pair = new VisualTrialPair<>(input);
            Intent run = new Intent(getTargetContext(), VisualProbeActivity.class);
            run.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            activity = (VisualProbeActivity) startActivitySync(run);
            VisualProbeActivity.Outcome original = trial(activity, pair, false);
            Path image = null;
            try {
                if (synthetic) {
                    try {
                        VisualSyntheticFixture.requireVisible(original.image.getWidth(),
                                original.image.getHeight(), original.image::getPixel);
                    } catch (IOException wrongSample) {
                        throw new ProbeFailure(wrongSample.getMessage(), wrongSample);
                    }
                } else {
                    image = saveReadback(activity, original.image);
                }
            } finally {
                original.image.recycle();
            }
            VisualProbeActivity.Outcome cleared = trial(activity, pair, true);
            cleared.image.recycle();
            report.putString("stream", "\n" + marker + "=PASS\n"
                    + "EGL actual " + original.rendered.width + "x" + original.rendered.height
                    + ", renderer " + original.rendered.renderer + "\n"
                    + (synthetic ? "synthetic" : "original") + " GLES/TextureView visible pixels "
                    + original.rendered.visiblePixels
                    + "/" + original.displayedPixels + "\ncleared GLES/TextureView visible pixels "
                    + cleared.rendered.visiblePixels + "/" + cleared.displayedPixels
                    + (synthetic ? "\nGenerated fixture only; no original media.\n"
                            : "\nprivate TextureView evidence: " + image.getFileName() + "\n"));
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

    private VisualProbeActivity.Outcome trial(VisualProbeActivity activity,
            VisualTrialPair<VisualProbeSpec> pair, boolean clearAtlases) throws Exception {
        CountDownLatch done = new CountDownLatch(1);
        AtomicReference<VisualProbeActivity.Outcome> observed = new AtomicReference<>();
        runOnMainSync(() -> activity.start(pair, clearAtlases, outcome -> {
            observed.set(outcome);
            done.countDown();
        }));
        if (!done.await(25, TimeUnit.SECONDS)) throw new ProbeFailure(
                clearAtlases ? "No exact control update" : "No exact visible update");
        VisualProbeActivity.Outcome outcome = observed.get();
        if (outcome.error != null) throw new ProbeFailure(
                (clearAtlases ? "Cleared-atlas phase" : "Visible phase")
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
