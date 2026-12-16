package org.mimikko.launcher.planner;

import android.app.Activity;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.R;

import java.util.concurrent.Executor;
import java.util.concurrent.Executors;

/** M222 detail in the existing private planner, opened only by an explicit tap. */
final class AlarmScreen {
    private static final long UNANSWERED_MS = 120_000L;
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
    private Runnable unanswered;
    private boolean answered;

    AlarmScreen(Activity owner, LinearLayout host, Planner journal, AlarmTarget target) {
        this(owner, host, journal, target, WORK);
    }

    AlarmScreen(Activity owner, LinearLayout host, Planner journal, AlarmTarget target, Executor worker) {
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
        snooze.setOnClickListener(v -> submit(AlarmAction.SNOOZE));
        clear.setOnClickListener(v -> submit(AlarmAction.CLEAR));
        surface.findViewById(R.id.alarm_alert_back).setOnClickListener(v -> {
            cancelTimeout();
            owner.finish();
        });
        host.addView(surface);
        showStatus(R.string.alarm_alert_checking);
    }

    void resume() {
        if (owner.isFinishing() || owner.isDestroyed()) return;
        visible = true;
        if (pendingCompletion != null) {
            Runnable completion = pendingCompletion;
            pendingCompletion = null;
            completion.run();
            return;
        }
        if (!resolved && !busy) showStatus(R.string.alarm_alert_checking);
        refresh();
    }

    void pause() {
        visible = false;
        cancelTimeout();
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
            cancelTimeout();
            stopSignals();
        } else {
            armTimeout();
            offerSignal();
        }
    }

    // M222: the original screen schedules Delay once. Only an explicitly opened,
    // continuously foreground roster alert owns it here, never a generic journal row.
    private boolean canAutoDelay() {
        return visible && windowFocused && !answered && !busy && !resolved
                && entry != null && entry.template != null
                && !owner.isFinishing() && !owner.isDestroyed();
    }

    private void armTimeout() {
        if (unanswered != null || !canAutoDelay()) return;
        Runnable timeout = new Runnable() {
            @Override public void run() {
                if (unanswered != this) return;
                cancelTimeout();
                if (canAutoDelay()) submit(AlarmAction.SNOOZE);
            }
        };
        if (main.postDelayed(timeout, UNANSWERED_MS)) {
            unanswered = timeout;
            status.setText(R.string.alarm_alert_auto_delay);
            status.setVisibility(View.VISIBLE);
        }
    }

    private void cancelTimeout() {
        if (unanswered == null) return;
        main.removeCallbacks(unanswered);
        unanswered = null;
        status.setVisibility(View.GONE);
    }

    private void offerSignal() {
        AlarmTone expected = tone;
        if (expected == null) return;
        boolean audible = expected.mode == AlarmTone.Mode.CUSTOM || expected.mode == AlarmTone.Mode.SYSTEM;
        if ((!expected.vibrate && !audible) || !signalOwner(expected)) return;
        if (expected.vibrate) {
            vibration.play(() -> Toast.makeText(owner, R.string.schedule_vibration_unavailable,
                    Toast.LENGTH_SHORT).show());
        }
        if (!audible) return;
        signal.play(expected, () -> currentSignal(expected), () -> signalOwner(expected), () ->
                Toast.makeText(owner, R.string.schedule_tone_play_unavailable, Toast.LENGTH_SHORT).show());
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
        if (unanswered == null) status.setVisibility(View.GONE);
        armTimeout();
        snooze.setVisibility(View.VISIBLE);
        clear.setVisibility(View.VISIBLE);
        snooze.setEnabled(true);
        clear.setEnabled(true);
    }

    private void hideDetails() {
        label.setText(null);
        label.setVisibility(View.GONE);
        clock.setVisibility(View.GONE);
        snooze.setVisibility(View.GONE);
        clear.setVisibility(View.GONE);
    }

    private void showStatus(int text) {
        cancelTimeout();
        entry = null;
        tone = null;
        stopSignals();
        type.setText(R.string.plan_title);
        hideDetails();
        status.setText(text);
        status.setVisibility(View.VISIBLE);
    }

    private void submit(AlarmAction action) {
        if (!visible || entry == null || busy || resolved
                || owner.isFinishing() || owner.isDestroyed()) return;
        // A write may fail after committing. Never retry automatically from the refresh.
        answered = true;
        cancelTimeout();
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
        busy = false;
        if (owner.isFinishing() || owner.isDestroyed()) return;
        // Hold presentation only on this live screen. A recreated owner inspects the
        // journal independently and never restores an action or its transient outcome.
        if (!visible) {
            pendingCompletion = () -> showCompletion(result);
            return;
        }
        showCompletion(result);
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
