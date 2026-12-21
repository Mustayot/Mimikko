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

/** One local M122 voice-package draft. Checking a row never grants or writes a selection. */
final class ClassicVoiceChooser {
    private ClassicVoiceChooser() {}

    static boolean open(Context context, ClassicWardrobe.Binding binding, ClassicWardrobeEntry.Row row,
            Consumer<AlertDialog> show, Predicate<DialogInterface> owns,
            BiPredicate<DialogInterface, ClassicWardrobe.Voice> apply) {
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
        int initial = committed;
        int[] pending = {initial};
        AlertDialog dialog = new AlertDialog.Builder(context).setTitle(title)
                .setSingleChoiceItems(labels, initial, (shown, index) -> {
                    AlertDialog owner = (AlertDialog) shown;
                    ListView list = owner.getListView();
                    if (!attached(owner, list)) return;
                    if (list.hasWindowFocus() && owns.test(shown)
                            && index >= 0 && index < packages.size()) {
                        pending[0] = index;
                    } else {
                        // ListView ticks before delivering its callback. Reject a covered tap.
                        list.setItemChecked(pending[0], true);
                    }
                })
                .setPositiveButton(android.R.string.ok, null)
                .setNegativeButton(android.R.string.cancel, null).create();
        show.accept(dialog);
        if (!dialog.isShowing()) return false;
        // Replace the AlertDialog buttons synchronously after show: the default listeners
        // dismiss even when a delayed click cannot enter the owned selection transaction.
        Button ok = dialog.getButton(AlertDialog.BUTTON_POSITIVE);
        Button cancel = dialog.getButton(AlertDialog.BUTTON_NEGATIVE);
        ok.setOnClickListener(button -> {
            if (!focused(dialog, button) || !owns.test(dialog)) return;
            if (pending[0] == initial) {
                dialog.dismiss();
                return;
            }
            ClassicWardrobe.Voice voice = packages.get(pending[0]);
            if (binding.canUseVoice(voice) && apply.test(dialog, voice)) dialog.dismiss();
        });
        cancel.setOnClickListener(button -> {
            if (focused(dialog, button)) dialog.dismiss();
        });
        return true;
    }

    private static boolean attached(AlertDialog dialog, View view) {
        return dialog.isShowing() && view != null && view.isAttachedToWindow();
    }

    private static boolean focused(AlertDialog dialog, View view) {
        return attached(dialog, view) && view.hasWindowFocus();
    }
}
