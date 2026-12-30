package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.view.View;
import android.widget.Button;
import android.widget.ListView;

import com.android.launcher3.R;

import java.util.List;
import java.util.function.BiPredicate;
import java.util.function.Consumer;
import java.util.function.Predicate;
import java.util.function.Supplier;

/** One local M122 voice-package draft. Checking a row never grants or writes a selection. */
final class ClassicVoiceChooser {
    private ClassicVoiceChooser() {}

    static boolean open(Context context, ClassicWardrobe.Binding binding, ClassicWardrobeEntry.Row row,
            Consumer<AlertDialog> show, Predicate<DialogInterface> owns,
            BiPredicate<DialogInterface, ClassicWardrobe.Voice> apply) {
        return open(context, binding, row, show, owns, apply, null, null, null);
    }

    static boolean open(Context context, ClassicWardrobe.Binding binding, ClassicWardrobeEntry.Row row,
            Consumer<AlertDialog> show, Predicate<DialogInterface> owns,
            BiPredicate<DialogInterface, ClassicWardrobe.Voice> apply,
            ClassicWardrobeEntry.VoiceBookmark restored, Draft draft) {
        return open(context, binding, row, show, owns, apply, null, restored, draft);
    }

    static boolean openPreparing(Context context, ClassicWardrobe.Binding binding, ClassicWardrobeEntry.Row row,
            Consumer<AlertDialog> show, Predicate<DialogInterface> owns,
            BiPredicate<Preparation, ClassicWardrobe.Voice> prepare) {
        return openPreparing(context, binding, row, show, owns, prepare, null, null);
    }

    static boolean openPreparing(Context context, ClassicWardrobe.Binding binding, ClassicWardrobeEntry.Row row,
            Consumer<AlertDialog> show, Predicate<DialogInterface> owns,
            BiPredicate<Preparation, ClassicWardrobe.Voice> prepare,
            ClassicWardrobeEntry.VoiceBookmark restored, Draft draft) {
        return open(context, binding, row, show, owns, null, prepare, restored, draft);
    }

    /** Captures only from the exact still-open passive dialog; discarded with its native owner. */
    static final class Draft {
        private AlertDialog dialog;
        private Supplier<ClassicWardrobeEntry.VoiceBookmark> capture;

        ClassicWardrobeEntry.VoiceBookmark bookmark(AlertDialog shown) {
            return shown == dialog && capture != null ? capture.get() : null;
        }
    }

    private static final class Bookmark implements ClassicWardrobeEntry.VoiceBookmark {
        final ClassicWardrobe.Binding binding;
        final ClassicWardrobeEntry.Row row;
        final ClassicWardrobe.Voice checked;
        boolean consumed;

        Bookmark(ClassicWardrobe.Binding binding, ClassicWardrobeEntry.Row row, ClassicWardrobe.Voice checked) {
            this.binding = binding;
            this.row = row;
            this.checked = checked;
        }

        @Override public ClassicWardrobeEntry.Row row() { return row; }
    }

    static boolean acceptsBookmark(ClassicWardrobe.Binding binding, ClassicWardrobeEntry.VoiceBookmark saved) {
        if (!(saved instanceof Bookmark) || binding == null) return false;
        Bookmark exact = (Bookmark) saved;
        return !exact.consumed && exact.binding == binding && binding.canUseVoice(exact.checked)
                && binding.voices(exact.row).contains(exact.checked);
    }

    private static boolean open(Context context, ClassicWardrobe.Binding binding, ClassicWardrobeEntry.Row row,
            Consumer<AlertDialog> show, Predicate<DialogInterface> owns,
            BiPredicate<DialogInterface, ClassicWardrobe.Voice> apply,
            BiPredicate<Preparation, ClassicWardrobe.Voice> prepare,
            ClassicWardrobeEntry.VoiceBookmark restored, Draft draft) {
        Bookmark prior = restored instanceof Bookmark && !((Bookmark) restored).consumed
                ? (Bookmark) restored : null;
        if (prior != null) prior.consumed = true;
        int title;
        switch (row) {
            case LANGUAGE: title = R.string.classic_voice_language; break;
            case LEVEL: title = R.string.classic_voice_level; break;
            case SALUTATION: title = R.string.classic_voice_salutation; break;
            default: return false;
        }
        List<ClassicWardrobe.Voice> packages = binding.voices(row);
        if (packages.size() < 2) return false;
        String[] labels = new String[packages.size()];
        int committed = -1;
        for (int i = 0; i < packages.size(); i++) {
            ClassicWardrobe.Voice voice = packages.get(i);
            labels[i] = voice.label(row);
            if (voice.profile.equals(binding.voiceProfile())) committed = i;
        }
        if (committed < 0) return false;
        int committedIndex = committed;
        int initial = committed;
        if (prior != null && prior.binding == binding && prior.row == row && binding.canUseVoice(prior.checked)) {
            int index = packages.indexOf(prior.checked);
            if (index >= 0) initial = index;
        }
        int[] pending = {initial};
        boolean[] confirmed = {false};
        Preparation[] waiting = {null};
        AlertDialog dialog = new AlertDialog.Builder(context).setTitle(title)
                .setSingleChoiceItems(labels, initial, (shown, index) -> {
                    AlertDialog owner = (AlertDialog) shown;
                    ListView list = owner.getListView();
                    if (!attached(owner, list)) return;
                    if (waiting[0] == null && list.hasWindowFocus() && owns.test(shown)
                            && index >= 0 && index < packages.size()) {
                        pending[0] = index;
                    } else {
                        // ListView ticks before delivering its callback. Reject a covered tap.
                        list.setItemChecked(pending[0], true);
                    }
                })
                .setPositiveButton(android.R.string.ok, null)
                .setNegativeButton(android.R.string.cancel, null).create();
        if (draft != null) {
            draft.dialog = dialog;
            draft.capture = () -> {
                if (confirmed[0] || waiting[0] != null || pending[0] == committedIndex
                        || !attached(dialog, dialog.getListView()) || !owns.test(dialog)) return null;
                ClassicWardrobe.Voice checked = packages.get(pending[0]);
                return binding.canUseVoice(checked) ? new Bookmark(binding, row, checked) : null;
            };
        }
        show.accept(dialog);
        if (!dialog.isShowing()) return false;
        // Replace the AlertDialog buttons synchronously after show: the default listeners
        // dismiss even when a delayed click cannot enter the owned selection transaction.
        Button ok = dialog.getButton(AlertDialog.BUTTON_POSITIVE);
        Button cancel = dialog.getButton(AlertDialog.BUTTON_NEGATIVE);
        ok.setOnClickListener(button -> {
            if (waiting[0] != null || !focused(dialog, button) || !owns.test(dialog)) return;
            confirmed[0] = true;
            if (pending[0] == committedIndex) {
                dialog.dismiss();
                return;
            }
            ClassicWardrobe.Voice voice = packages.get(pending[0]);
            if (!binding.canUseVoice(voice)) return;
            if (prepare == null) {
                if (apply.test(dialog, voice)) dialog.dismiss();
            } else {
                Preparation request = new Preparation(dialog, ok, () -> waiting[0] = null);
                waiting[0] = request;
                request.begin();
                if (!prepare.test(request, voice)) request.retry();
            }
        });
        cancel.setOnClickListener(button -> {
            if (focused(dialog, button)) dialog.dismiss();
        });
        return true;
    }

    static final class Preparation {
        final AlertDialog dialog;
        private final Button confirm;
        private final Runnable unblock;
        private final CharSequence idleLabel;
        private boolean active = true;

        Preparation(AlertDialog dialog, Button confirm, Runnable unblock) {
            this.dialog = dialog;
            this.confirm = confirm;
            this.unblock = unblock;
            idleLabel = confirm.getText();
        }

        void begin() {
            dialog.getListView().setEnabled(false);
            confirm.setEnabled(false);
            confirm.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
            confirm.setText(R.string.classic_role_preparing);
        }

        boolean canLeaveForApply() {
            return active && confirm.isShown() && focused(dialog, confirm);
        }

        void retry() {
            if (!active || !dialog.isShowing()) return;
            active = false;
            unblock.run();
            confirm.setText(idleLabel);
            confirm.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_NONE);
            confirm.setEnabled(true);
            dialog.getListView().setEnabled(true);
        }
    }

    private static boolean attached(AlertDialog dialog, View view) {
        return dialog.isShowing() && view != null && view.isAttachedToWindow();
    }

    private static boolean focused(AlertDialog dialog, View view) {
        return attached(dialog, view) && view.hasWindowFocus();
    }
}
