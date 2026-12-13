package com.android.launcher3;

import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;

/** M167 version only. This is a private preference, not a legacy settings import. */
enum HomeMenuVersion {
    QUICK(0, 1, R.string.home_menu_old),
    SHORTCUT(1, 4, R.string.home_menu_new);

    private static final String KEY = "home.menu.version.v1";
    private final int value;
    final int columns;
    final int label;

    HomeMenuVersion(int value, int columns, int label) {
        this.value = value;
        this.columns = columns;
        this.label = label;
    }

    static HomeMenuVersion read(SharedPreferences prefs) {
        try {
            return prefs.getInt(KEY, SHORTCUT.value) == SHORTCUT.value ? SHORTCUT : QUICK;
        } catch (ClassCastException corrupt) {
            return SHORTCUT;
        }
    }

    void save(SharedPreferences prefs) {
        prefs.edit().putInt(KEY, value).apply();
    }

    static AlertDialog choose(Context context, Runnable changed) {
        SharedPreferences prefs = Utilities.getPrefs(context);
        HomeMenuVersion current = read(prefs);
        String[] names = {context.getString(QUICK.label), context.getString(SHORTCUT.label)};
        return new AlertDialog.Builder(context).setTitle(R.string.home_menu_version)
                .setSingleChoiceItems(names, current.value, (dialog, index) -> {
                    HomeMenuVersion selection = index == 0 ? QUICK : SHORTCUT;
                    dialog.dismiss();
                    if (selection != current) {
                        selection.save(prefs);
                        changed.run();
                    }
                }).setNegativeButton(android.R.string.cancel, null).show();
    }
}
