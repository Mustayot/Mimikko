package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ClipData;
import android.content.Intent;
import android.net.Uri;

import com.android.launcher3.R;
import org.mimikko.launcher.companion.ClassicAlarmVoice;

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
    private final ClassicAlarmVoice.Cue cue;
    private final AlarmTone.Draft draft;
    private final BooleanSupplier showsForm;
    private final Runnable refresh;
    private final IntConsumer failed;
    private AlarmTone.Request request;
    private int code;
    private String incomingGrant;
    private AlarmToneSheet chooser;
    private BooleanSupplier freshRole;
    private boolean unavailableDefault, defaultNeedsReview;

    AlarmToneEditor(Activity owner, AlarmTone initial, Roster.Template template, boolean fresh,
            BooleanSupplier showsForm, Runnable refresh, IntConsumer failed) {
        this.owner = owner;
        cue = template == null ? null : ClassicAlarmVoice.Cue.roster(template.name());
        motor = AlarmVibration.device(owner) != null;
        AlarmTone staged = initial;
        // M220 produces SERVANT + vibrate; only its new, typed draft owns these defaults.
        if (fresh && cue != null && initial.mode == Mode.UNCHANGED && !initial.vibrate) {
            freshRole = ClassicAlarmVoice.defaultEligibility(cue);
            unavailableDefault = freshRole == null;
            if (!unavailableDefault) {
                staged = AlarmTone.restore(Mode.COMPANION.code, null, owner.getPackageName());
            }
            staged = staged.withVibration(motor);
        }
        this.draft = new AlarmTone.Draft(staged);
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
            case COMPANION: return ClassicAlarmVoice.available(cue)
                    ? R.string.schedule_tone_companion : R.string.schedule_tone_companion_unavailable;
            case SYSTEM: return R.string.schedule_tone_system;
            case CUSTOM: return R.string.schedule_tone_custom;
            case VIBRATE: return motor ? R.string.schedule_tone_vibrate : R.string.schedule_tone_vibrate_unavailable;
            case UNCHANGED: return R.string.schedule_tone_unchanged;
            default: return R.string.schedule_tone_unavailable;
        }
    }

    int currentLabel() {
        return unavailableDefault ? R.string.schedule_tone_default_companion_unavailable : label(current().mode);
    }

    private boolean hasFreshDefault() {
        return freshRole != null || unavailableDefault;
    }

    // The initial qualified role is not a grant for any future role. No automatic promotion.
    boolean refreshDefault() {
        if (waiting() || freshRole == null || freshRole.getAsBoolean()) return false;
        if (!draft.select(AlarmTone.restore(Mode.UNCHANGED.code, null, owner.getPackageName()))) return false;
        freshRole = null;
        unavailableDefault = true;
        defaultNeedsReview = true;
        return true;
    }

    /** A changed default needs a newly reviewed Save, never a silent substitution. */
    boolean reviewForSave() {
        refreshDefault();
        if (!defaultNeedsReview) return true;
        defaultNeedsReview = false;
        return false;
    }

    private void userToneChosen() {
        freshRole = null;
        unavailableDefault = false;
        defaultNeedsReview = false;
    }

    void open(Consumer<AlertDialog> show) {
        if (!showsForm.getAsBoolean() || waiting()
                || (chooser != null && chooser.dialog.isShowing())) return;
        if (refreshDefault()) refresh.run();
        String[] labels = new String[MODES.length];
        int selected = -1;
        for (int i = 0; i < MODES.length; i++) {
            labels[i] = owner.getString(label(MODES[i]));
            if (MODES[i] == current().mode) selected = i;
        }
        AlarmToneSheet sheet = new AlarmToneSheet(owner, labels, selected,
                index -> available(MODES[index]),
                index -> index >= 0 && MODES[index] == Mode.CUSTOM
                        ? R.string.schedule_tone_choose : android.R.string.ok,
                this::confirmChoice);
        chooser = sheet;
        show.accept(sheet.dialog);
        if (sheet.dialog.isShowing()) sheet.position();
        else if (chooser == sheet) chooser = null;
    }

    private void confirmChoice(AlarmToneSheet sheet, int index) {
        if (chooser != sheet || !sheet.dialog.isShowing() || !showsForm.getAsBoolean()
                || waiting() || index < 0 || index >= MODES.length) return;
        Mode mode = MODES[index];
        if (!available(mode)) return;
        chooser = null;
        sheet.dialog.dismiss();
        if (mode == Mode.CUSTOM) {
            pick();
        } else if (draft.select(AlarmTone.restore(mode.code, null, owner.getPackageName()))) {
            userToneChosen();
            incomingGrant = null;
            refresh.run();
        }
    }

    private boolean available(Mode mode) {
        return mode == Mode.SYSTEM || mode == Mode.CUSTOM || mode == Mode.UNCHANGED
                || (mode == Mode.VIBRATE && motor)
                || (mode == Mode.COMPANION && ClassicAlarmVoice.available(cue));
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
        if (!accepted && empty && previous.mode != Mode.COMPANION && !hasFreshDefault()) {
            value = AlarmTone.restore(Mode.COMPANION.code, null, owner.getPackageName());
        }
        if (!draft.complete(owned, value)) return;
        if (value != null) {
            userToneChosen();
            incomingGrant = accepted ? value.source : null;
            refresh.run();
        } else {
            if (refreshDefault()) refresh.run();
            if (accepted) failed.accept(R.string.schedule_tone_unavailable);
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
        AlarmToneSheet outgoing = chooser;
        chooser = null;
        if (outgoing != null) outgoing.dialog.dismiss();
        discardRequest();
        draft.retire();
        incomingGrant = null;
    }
}
