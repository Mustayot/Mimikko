package org.mimikko.launcher.planner;

import android.app.Activity;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.R;

import org.mimikko.launcher.companion.ClassicAlarmVoice;

import java.util.concurrent.Executor;
import java.util.concurrent.Executors;

/** M222 detail in the existing private planner, opened only by an explicit tap. */
final class AlarmScreen {
    private static final Executor WORK = Executors.newSingleThreadExecutor();
    private final Activity owner;
    private final Planner journal;
    private final Executor worker;
    private final AlarmTarget target;
    private final Handler main = new Handler(Looper.getMainLooper());
    private final TextView type;
    private final TextView label;
    private final TextView status;
    private final View clock;
    private final Button snooze;
    private final Button clear;
    private static final long UNANSWERED_MS = 120_000L;
    private final boolean delivered;
    private final long unansweredDeadline;
    private final boolean companionOpening;
    private Runnable unanswered;
    private boolean timeoutRetired;
    private boolean visible;
    private boolean busy;
    private boolean resolved;
    private long reads;
    private Reminder entry;
    private AlarmTone tone;
    private boolean windowFocused;
    private final AlarmTonePlayback signal;
    private final AlarmVibration vibration;
    private Runnable pendingCompletion;

    AlarmScreen(Activity owner, LinearLayout host, Planner journal, AlarmTarget target,
            boolean delivered, boolean freshOpening) {
        this(owner, host, journal, target, delivered, freshOpening, WORK);
    }

    AlarmScreen(Activity owner, LinearLayout host, Planner journal, AlarmTarget target,
            boolean delivered, boolean freshOpening, Executor worker) {
        this.delivered = delivered;
        // AlarmScreenActivity schedules its one auto-finish on creation (not onResume).
        // Keep the same monotonic deadline through cover/pause of this live visit.
        unansweredDeadline = delivered ? SystemClock.uptimeMillis() + UNANSWERED_MS : 0;
        companionOpening = delivered && freshOpening;
        this.owner = owner;
        this.journal = journal;
        this.target = target;
        this.worker = worker;
        signal = new AlarmTonePlayback(owner);
        vibration = new AlarmVibration(owner);
        View surface = owner.getLayoutInflater().inflate(R.layout.planner_alarm_alert, host, false);
        type = surface.findViewById(R.id.alarm_alert_type);
        label = surface.findViewById(R.id.alarm_alert_label);
        status = surface.findViewById(R.id.alarm_alert_status);
        clock = surface.findViewById(R.id.alarm_alert_clock);
        snooze = surface.findViewById(R.id.alarm_alert_snooze);
        clear = surface.findViewById(R.id.alarm_alert_clear);
        snooze.setOnClickListener(v -> {
            if (ownsControl(v, snooze)) submit(AlarmAction.SNOOZE);
        });
        clear.setOnClickListener(v -> {
            if (ownsControl(v, clear)) submit(AlarmAction.CLEAR);
        });
        View back = surface.findViewById(R.id.alarm_alert_back);
        back.setOnClickListener(v -> {
            if (ownsControl(v, back)) owner.finish();
        });
        host.addView(surface);
        showStatus(R.string.alarm_alert_checking);
    }

    void resume() {
        if (owner.isFinishing() || owner.isDestroyed()) return;
        visible = true;
        if (presentPendingCompletion()) return;
        if (!resolved && !busy) showStatus(R.string.alarm_alert_checking);
        refresh();
    }

    void pause() {
        cancelUnanswered();
        visible = false;
        entry = null;
        tone = null;
        stopSignals();
        reads++;
        hideDetails();
    }

    void refresh() {
        if (!visible || busy || resolved) return;
        if (target == null) {
            showStatus(R.string.alarm_alert_unavailable);
            return;
        }
        final long generation = ++reads;
        worker.execute(() -> {
            Reminder found = null;
            AlarmTone selected = null;
            boolean failed = false;
            try {
                found = target.find(journal.entries());
                if (found != null) selected = journal.alertTone(target);
            } catch (RuntimeException unavailable) {
                failed = true;
            }
            Reminder current = found;
            AlarmTone setting = selected;
            boolean error = failed;
            main.post(() -> {
                if (!visible || busy || resolved || generation != reads || owner.isFinishing()) return;
                if (current == null) showStatus(error ? R.string.plan_error : R.string.alarm_alert_unavailable);
                else {
                    tone = setting;
                    if (tone == null) stopSignals();
                    show(current);
                    offerSignal();
                }
            });
        });
    }

    void focusChanged(boolean focused) {
        windowFocused = focused;
        if (!focused) {
            cancelUnanswered();
            stopSignals();
        } else if (!presentPendingCompletion()) {
            offerSignal();
            armUnanswered();
        }
    }

    private boolean ownsWindow() {
        // Focus may already be gone when Android delivers a queued click or result.
        return visible && owner.hasWindowFocus() && !owner.isFinishing() && !owner.isDestroyed();
    }

    private boolean ownsControl(View source, View control) {
        return source == control && ownsWindow() && source.isAttachedToWindow()
                && source.isShown() && source.isEnabled() && source.hasWindowFocus();
    }

    private void cancelUnanswered() {
        if (unanswered != null) main.removeCallbacks(unanswered);
        unanswered = null;
    }

    private boolean eligibleForUnanswered() {
        return delivered && target != null && !timeoutRetired && windowFocused && ownsWindow()
                && !busy && !resolved && entry != null;
    }

    private void armUnanswered() {
        if (unanswered != null || !eligibleForUnanswered()) return;
        unanswered = new Runnable() {
            private boolean reading;

            @Override public void run() {
                if (this != unanswered || reading) return;
                if (!eligibleForUnanswered()) {
                    unanswered = null;
                    return;
                }
                long remaining = unansweredDeadline - SystemClock.uptimeMillis();
                if (remaining > 0) {
                    main.postDelayed(this, remaining);
                    return;
                }
                // The deadline can expire while a harmless cover hides this screen.
                // Read the exact still-open occurrence before issuing any new command.
                // Keep this token owned until the worker's result is admitted; losing
                // focus, pausing, manual actions and status retirement revoke it.
                reading = true;
                worker.execute(() -> {
                    Reminder current = null;
                    boolean failed = false;
                    try {
                        current = target.find(journal.entries());
                    } catch (RuntimeException unavailable) {
                        failed = true;
                    }
                    Reminder checked = current;
                    boolean error = failed;
                    main.post(() -> {
                        if (unanswered != this) return;
                        unanswered = null;
                        if (!eligibleForUnanswered()) return;
                        if (checked == null) {
                            timeoutRetired = true;
                            showStatus(error ? R.string.plan_error : R.string.alarm_alert_unavailable);
                            return;
                        }
                        // act() still compares the immutable occurrence inside the
                        // journal, including edits between the fresh read and commit.
                        // Retire the deadline only in submit after its final focus gate.
                        submit(AlarmAction.SNOOZE);
                    });
                });
            }
        };
        main.postDelayed(unanswered, Math.max(0L, unansweredDeadline - SystemClock.uptimeMillis()));
    }

    private void offerSignal() {
        AlarmTone expected = tone;
        Reminder row = entry;
        if (expected == null || row == null) return;
        boolean companion = expected.mode == AlarmTone.Mode.COMPANION && companionOpening;
        boolean audible = companion || expected.mode == AlarmTone.Mode.CUSTOM
                || expected.mode == AlarmTone.Mode.SYSTEM;
        if ((!expected.vibrate && !audible) || !signalOwner(expected)) return;
        if (expected.vibrate) {
            vibration.play(() -> Toast.makeText(owner, R.string.schedule_vibration_unavailable,
                    Toast.LENGTH_SHORT).show());
        }
        if (!audible) return;
        Runnable failed = () ->
                Toast.makeText(owner, R.string.schedule_tone_play_unavailable, Toast.LENGTH_SHORT).show();
        if (companion) {
            ClassicAlarmVoice.Cue cue = row.template == null ? null
                    : ClassicAlarmVoice.Cue.roster(row.template.name());
            signal.playCompanion(expected, cue, () -> currentSignal(expected),
                    () -> ownsWindow() && signalOwner(expected), failed);
        } else {
            signal.play(expected, () -> currentSignal(expected), () -> signalOwner(expected), failed);
        }
    }

    private void stopSignals() {
        vibration.stop();
        signal.stop();
    }

    private boolean signalOwner(AlarmTone expected) {
        return windowFocused && visible && !busy && !resolved && entry != null && expected.equals(tone)
                && !owner.isFinishing() && !owner.isDestroyed() && currentSignal(expected);
    }

    private boolean currentSignal(AlarmTone expected) {
        try {
            return expected.equals(journal.alertTone(target));
        } catch (RuntimeException unavailable) {
            return false;
        }
    }

    private void show(Reminder current) {
        entry = current;
        if (current.template == null) {
            type.setText(current.kind == Reminder.Kind.ALARM ? R.string.plan_alarm : R.string.plan_event);
        } else {
            String[] names = owner.getResources().getStringArray(R.array.roster_templates);
            type.setText(names[current.template.ordinal()]);
        }
        label.setText(current.text);
        label.setVisibility(View.VISIBLE);
        clock.setVisibility(View.VISIBLE);
        status.setVisibility(View.GONE);
        snooze.setVisibility(View.VISIBLE);
        clear.setVisibility(View.VISIBLE);
        snooze.setEnabled(true);
        clear.setEnabled(true);
        armUnanswered();
    }

    private void hideDetails() {
        label.setText(null);
        label.setVisibility(View.GONE);
        clock.setVisibility(View.GONE);
        snooze.setVisibility(View.GONE);
        clear.setVisibility(View.GONE);
    }

    private void showStatus(int text) {
        cancelUnanswered();
        entry = null;
        tone = null;
        stopSignals();
        type.setText(R.string.plan_title);
        hideDetails();
        status.setText(text);
        status.setVisibility(View.VISIBLE);
    }

    private void submit(AlarmAction action) {
        if (!ownsWindow() || entry == null || busy || resolved) return;
        // A qualified explicit answer also retires this visit's automatic Delay,
        // even if committing that answer subsequently fails.
        timeoutRetired = true;
        cancelUnanswered();
        busy = true;
        stopSignals();
        snooze.setEnabled(false);
        clear.setEnabled(false);
        worker.execute(() -> {
            Planner.ActionResult result;
            try {
                result = journal.act(target.id, target.version, action);
            } catch (RuntimeException unavailable) {
                result = null;
            }
            Planner.ActionResult answer = result;
            main.post(() -> complete(answer));
        });
    }

    private void complete(Planner.ActionResult result) {
        if (owner.isFinishing() || owner.isDestroyed()) return;
        // Keep the transaction result on this screen through cover or pause. Keep
        // refresh, signals and further commands disabled until that result is shown.
        pendingCompletion = () -> {
            busy = false;
            showCompletion(result);
        };
        presentPendingCompletion();
    }

    private boolean presentPendingCompletion() {
        Runnable completion = pendingCompletion;
        if (completion == null) return false;
        if (ownsWindow()) {
            pendingCompletion = null;
            completion.run();
        }
        return true;
    }

    private void showCompletion(Planner.ActionResult result) {
        if (result == Planner.ActionResult.CLEARED || result == Planner.ActionResult.DELAY_REQUESTED) {
            if (result == Planner.ActionResult.DELAY_REQUESTED) {
                Toast.makeText(owner, R.string.alarm_alert_requested, Toast.LENGTH_SHORT).show();
            }
            resolved = true;
            owner.finish();
        } else if (result == Planner.ActionResult.DELAY_BLOCKED) {
            resolved = true;
            showStatus(R.string.alarm_alert_blocked);
        } else if (result == Planner.ActionResult.STALE) {
            showStatus(R.string.alarm_alert_unavailable);
        } else {
            // A platform/database failure may have occurred after committing. Re-read the
            // exact generation so a second gesture cannot repeat an already-committed action.
            Toast.makeText(owner, R.string.plan_error, Toast.LENGTH_LONG).show();
            refresh();
        }
    }
}
