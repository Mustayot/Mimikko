package com.android.launcher3.allapps;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.SharedPreferences;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.LayoutPreference;
import com.android.launcher3.R;
import com.android.launcher3.Utilities;

/** M162: publish the stored count in the settings row and write only on a changed selection. */
public final class DrawerLayoutSettings {
    private DrawerLayoutSettings() {}

    public static int columns(Context context) {
        return DrawerColumns.normalize(Utilities.getPrefs(context)
                .getInt(DrawerColumns.KEY, DrawerColumns.DEFAULT));
    }

    public static void addRow(Activity context, LinearLayout body) {
        View row = context.getLayoutInflater().inflate(R.layout.drawer_grid_row, body, false);
        LayoutPreference.markAction(row);
        body.addView(row);
        update(row, columns(context));
        row.setOnClickListener(view -> {
            SharedPreferences prefs = Utilities.getPrefs(context);
            int selected = columns(context);
            String[] options = new String[DrawerColumns.COUNT];
            for (int i = 0; i < options.length; i++) {
                options[i] = String.valueOf(DrawerColumns.valueAt(i));
            }
            new AlertDialog.Builder(context)
                    .setTitle(R.string.drawer_choose_columns)
                    .setSingleChoiceItems(options, DrawerColumns.choice(selected), (dialog, index) -> {
                        boolean changed = DrawerColumns.select(selected, index, value -> {
                            prefs.edit().putInt(DrawerColumns.KEY, value).apply();
                            update(row, value);
                        });
                        if (changed) dialog.dismiss();
                    })
                    .setNegativeButton(android.R.string.cancel, null).show();
        });
    }

    private static void update(View row, int columns) {
        TextView title = row.findViewById(R.id.drawer_grid_label);
        TextView current = row.findViewById(R.id.drawer_grid_value);
        current.setText(String.valueOf(columns));
        LayoutPreference.describe(row, title.getText(), current.getText());
    }
}
