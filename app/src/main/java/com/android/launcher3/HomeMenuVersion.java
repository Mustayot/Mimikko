package com.android.launcher3;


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

    static HomeMenuVersion fromValue(int value) {
        return value == SHORTCUT.value ? SHORTCUT : QUICK;
    }
}
