package com.android.launcher3;

import android.app.AlertDialog;
import android.content.Context;

/** M167 version only, stored with the independently selected menu options. */
enum HomeMenuVersion {
    QUICK(0, 1, R.string.home_menu_old),
    SHORTCUT(1, 4, R.string.home_menu_new);

    private final int value;
    final int columns;
    final int label;

    HomeMenuVersion(int value, int columns, int label) {
        this.value = value;
        this.columns = columns;
        this.label = label;
    }

    static HomeMenuVersion read(Context context) {
        return DesktopStore.visual(context, DesktopSnapshot.Options.MENU)
                .value(DesktopSnapshot.Options.MENU_VERSION, SHORTCUT.value)
                == QUICK.value ? QUICK : SHORTCUT;
    }


    static AlertDialog choose(Context context, Runnable changed) {
        HomeMenuVersion current = read(context);
        String[] names = {context.getString(QUICK.label), context.getString(SHORTCUT.label)};
        return new AlertDialog.Builder(context).setTitle(R.string.home_menu_version)
                .setSingleChoiceItems(names, current.value, (dialog, index) -> {
                    HomeMenuVersion selection = index == 0 ? QUICK : SHORTCUT;
                    dialog.dismiss();
                    if (selection != current && DesktopStore.changeMenuOption(context,
                            DesktopSnapshot.Options.MENU_VERSION, current.value, selection.value)) {
                        changed.run();
                    }
                }).setNegativeButton(android.R.string.cancel, null).show();
    }
}
