package com.android.launcher3;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.util.function.BooleanSupplier;

/** One private K95 choice; never opens or observes the Notebook. */
final class NotesEdgeSettings {
    static final String KEY = "settings_key_enable_left_drawer";
    private static final String STORE = "notes-edge-gesture";
    private static final int ENABLED = 0;
    private static final int DISABLED = 1;

    private NotesEdgeSettings() {}

    static SharedPreferences preferences(Context context) {
        return context.getSharedPreferences(STORE, Context.MODE_PRIVATE);
    }

    static boolean enabled(SharedPreferences prefs) {
        try {
            return prefs.getBoolean(KEY, true);
        } catch (ClassCastException invalidValue) {
            // Only an absent setting takes the original default. Do not open after bad storage.
            return false;
        }
    }

    static void bind(Activity owner, LinearLayout body, BooleanSupplier hostActive) {
        SharedPreferences prefs = preferences(owner);
        View row = owner.getLayoutInflater().inflate(R.layout.launcher_setting_row, body, false);
        TextView title = row.findViewById(R.id.launcher_setting_title);
        TextView summary = row.findViewById(R.id.launcher_setting_summary);
        title.setText(R.string.notes_edge_title);
        String[] choices = {owner.getString(R.string.notes_edge_enabled),
                owner.getString(R.string.notes_edge_disabled)};
        LayoutPreference.bindChoice(owner, row, R.string.notes_edge_title, choices,
                () -> selection(prefs), index -> {
                    if (hostActive.getAsBoolean() && (index == ENABLED || index == DISABLED)
                            && index != selection(prefs)) {
                        prefs.edit().putBoolean(KEY, index == ENABLED).apply();
                    }
                }, () -> {
                    summary.setText(choices[selection(prefs)]);
                    LayoutPreference.describe(row, title.getText(), summary.getText());
                });
        body.addView(row);
    }

    private static int selection(SharedPreferences prefs) {
        return enabled(prefs) ? ENABLED : DISABLED;
    }
}
