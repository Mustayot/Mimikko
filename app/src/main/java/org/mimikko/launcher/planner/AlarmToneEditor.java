package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ClipData;
import android.content.Intent;
import android.net.Uri;
import com.android.launcher3.R;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.IntConsumer;
import static org.mimikko.launcher.planner.AlarmTone.Mode;

/** One schedule form owns the chooser and its single-use platform result. */
final class AlarmToneEditor {
    private static final int READ_AND_PERSIST = Intent.FLAG_GRANT_READ_URI_PERMISSION
            | Intent.FLAG_GRANT_PERSISTABLE_URI_PERMISSION;
    private static final AtomicInteger NEXT = new AtomicInteger(0x6100);
    private static final Mode[] MODES = {
        Mode.COMPANION, Mode.SYSTEM, Mode.CUSTOM, Mode.VIBRATE, Mode.UNCHANGED
    };

    private final Activity owner;
    private final boolean motor;
    private final AlarmTone.Draft draft;
    private final BooleanSupplier showsForm;
    private final Runnable refresh;
    private final IntConsumer failed;
    private AlarmTone.Request request;
    private int code;
    private String incomingGrant;

    AlarmToneEditor(Activity owner, AlarmTone initial, BooleanSupplier showsForm,
            Runnable refresh, IntConsumer failed) {
        this.owner = owner;
        motor = AlarmVibration.device(owner) != null;
        this.draft = new AlarmTone.Draft(initial);
        this.showsForm = showsForm;
        this.refresh = refresh;
        this.failed = failed;
    }

    AlarmTone current() { return draft.current(); }
    String incomingGrant() { return incomingGrant; }
    boolean waiting() { return request != null; }

    void vibration(boolean enabled) {
        if (showsForm.getAsBoolean() && (!enabled || motor)) draft.vibration(enabled);
    }

    boolean hasMotor() { return motor; }

    int label(Mode mode) {
        switch (mode) {
            case COMPANION: return R.string.schedule_tone_companion_unavailable;
            case SYSTEM: return R.string.schedule_tone_system;
            case CUSTOM: return R.string.schedule_tone_custom;
            case VIBRATE: return motor ? R.string.schedule_tone_vibrate : R.string.schedule_tone_vibrate_unavailable;
            case UNCHANGED: return R.string.schedule_tone_unchanged;
            default: return R.string.schedule_tone_unavailable;
        }
    }

    void open(Consumer<AlertDialog> show) {
        if (!showsForm.getAsBoolean() || waiting()) return;
        String[] labels = new String[MODES.length];
        int[] selected = {-1};
        for (int i = 0; i < MODES.length; i++) {
            labels[i] = owner.getString(label(MODES[i]));
            if (MODES[i] == current().mode) selected[0] = i;
        }
        AlertDialog dialog = new AlertDialog.Builder(owner).setTitle(R.string.schedule_tone_heading)
                .setSingleChoiceItems(labels, selected[0], (receiver, index) -> {
                    AlertDialog choice = (AlertDialog) receiver;
                    if (!showsForm.getAsBoolean() || waiting() || !choice.isShowing()) return;
                    Mode mode = MODES[index];
                    if (!available(mode)) {
                        choice.getListView().clearChoices();
                        if (selected[0] >= 0) choice.getListView().setItemChecked(selected[0], true);
                        choice.getListView().invalidateViews();
                        return;
                    }
                    selected[0] = index;
                    updateConfirm(choice, selected[0]);
                })
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, null).create();
        show.accept(dialog);
        if (!dialog.isShowing()) return;
        updateConfirm(dialog, selected[0]);
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> {
            if (!dialog.isShowing() || !showsForm.getAsBoolean()
                    || waiting() || selected[0] < 0) return;
            Mode mode = MODES[selected[0]];
            if (!available(mode)) return;
            dialog.dismiss();
            if (mode == Mode.CUSTOM) {
                pick();
            } else if (draft.select(AlarmTone.restore(mode.code, null, owner.getPackageName()))) {
                incomingGrant = null;
                refresh.run();
            }
        });
    }

    private void updateConfirm(AlertDialog dialog, int index) {
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setEnabled(index >= 0 && available(MODES[index]));
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setText(index >= 0 && MODES[index] == Mode.CUSTOM
                ? R.string.schedule_tone_choose : android.R.string.ok);
    }

    private boolean available(Mode mode) {
        return mode == Mode.SYSTEM || mode == Mode.CUSTOM || mode == Mode.UNCHANGED
                || (mode == Mode.VIBRATE && motor);
    }

    private void pick() {
        int next = NEXT.getAndIncrement();
        if (next < 0x6100 || next > 0x7fff) {
            failed.accept(R.string.schedule_tone_unavailable);
            return;
        }
        request = draft.request();
        if (request == null) return;
        code = next;
        try {
            owner.startActivityForResult(new Intent(Intent.ACTION_OPEN_DOCUMENT)
                    .addCategory(Intent.CATEGORY_OPENABLE).putExtra(Intent.EXTRA_LOCAL_ONLY, true)
                    .setType("audio/*").addFlags(READ_AND_PERSIST), code);
        } catch (RuntimeException unavailable) {
            discardRequest();
            failed.accept(R.string.schedule_tone_unavailable);
        }
    }

    void result(int requestCode, int resultCode, Intent data) {
        if (request == null || requestCode != code) return;
        AlarmTone.Request owned = request;
        request = null;
        if (!showsForm.getAsBoolean()) {
            draft.complete(owned, null);
            return;
        }
        boolean accepted = resultCode == Activity.RESULT_OK;
        AlarmTone previous = draft.current();
        // The original request 768 reverts to SERVANT on a non-OK result only
        // when its previous custom path is empty. An unrecognized record is
        // not evidence of an empty path. Neither branch writes before Save.
        boolean empty = previous.source == null && previous.mode != Mode.UNAVAILABLE;
        AlarmTone value = accepted ? read(data) : null;
        if (!accepted && empty && previous.mode != Mode.COMPANION) {
            value = AlarmTone.restore(Mode.COMPANION.code, null, owner.getPackageName());
        }
        if (!draft.complete(owned, value)) return;
        if (value != null) {
            incomingGrant = accepted ? value.source : null;
            refresh.run();
        } else if (accepted) {
            failed.accept(R.string.schedule_tone_unavailable);
        }
    }

    private AlarmTone read(Intent result) {
        try {
            if (result == null || (result.getFlags() & READ_AND_PERSIST) != READ_AND_PERSIST) return null;
            Uri data = result.getData();
            ClipData clip = result.getClipData();
            String[] items = null;
            if (clip != null) {
                if (clip.getItemCount() != 1 || clip.getItemAt(0).getUri() == null) return null;
                items = new String[]{clip.getItemAt(0).getUri().toString()};
            }
            String source = AlarmTone.selected(data == null ? null : data.toString(), items,
                    owner.getPackageName());
            return AlarmTone.custom(source, owner.getPackageName());
        } catch (RuntimeException rejected) {
            return null;
        }
    }

    private void discardRequest() {
        draft.complete(request, null);
        request = null;
    }

    void retire() {
        discardRequest();
        draft.retire();
        incomingGrant = null;
    }
}
