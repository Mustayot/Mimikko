package org.mimikko.launcher.companion;

import android.app.Activity;
import android.app.Instrumentation;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Bundle;

import java.nio.file.Path;
import java.util.Random;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicReference;

/** Off-UI open on the instrumentation thread; one UI owner and one bounded observation interval. */
public final class PlaybackRunner extends Instrumentation {
    @Override public void onCreate(Bundle args) { super.onCreate(args); start(); }

    @Override public void onStart() {
        Bundle report = new Bundle();
        int status = Activity.RESULT_CANCELED;
        PlaybackActivity active = null;
        String result = "NOT_RUN: private trial input unavailable";
        try {
            Context context = getTargetContext();
            Path files = context.getFilesDir().toPath();
            PlaybackSpec spec = PlaybackSpec.read(files);
            SharedPreferences prefs = context.getSharedPreferences("classic-private-trial-voice", Context.MODE_PRIVATE);
            if (!prefs.contains("muted") || !prefs.contains("touch_voice") ||
                    CompanionVoiceControls.muted(prefs) || !CompanionVoiceControls.touchEnabled(prefs)) {
                throw new IllegalArgumentException();
            }
            ClassicPlaybackTrial trial = ClassicPlaybackTrial.open(files, spec.expected, new Random());
            result = "NOT_RUN: private activity unavailable";
            Intent intent = new Intent(context, PlaybackActivity.class).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            PlaybackActivity owner = (PlaybackActivity) startActivitySync(intent);
            active = owner;
            CountDownLatch finished = new CountDownLatch(1);
            AtomicReference<String> observed = new AtomicReference<>();
            runOnMainSync(() -> owner.begin(spec, trial, prefs, value -> { observed.set(value); finished.countDown(); }));
            if (!finished.await(75, TimeUnit.SECONDS)) runOnMainSync(() -> owner.end("TIMEOUT"));
            result = observed.get();
            if (result != null && result.startsWith("SEQUENCE_OBSERVED\n")) status = Activity.RESULT_OK;
        } catch (Exception | LinkageError unavailable) {
            // Never return paths, private IDs, media keys or raw exceptions.
        } finally {
            if (active != null) {
                PlaybackActivity owner = active;
                runOnMainSync(() -> { owner.end("RUNNER_CLOSED"); owner.finish(); });
            }
            report.putString("stream", "\nCLASSIC_PRIVATE_TRIAL=" + result + "\nqualification=NOT_ASSESSED\n");
            finish(status, report);
        }
    }
}
