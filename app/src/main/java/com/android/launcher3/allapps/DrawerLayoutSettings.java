package com.android.launcher3.allapps;

import android.app.Activity;
import android.content.Context;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.LayoutPreference;
import com.android.launcher3.R;
import com.android.launcher3.DesktopStore;

/** M162: publish the stored count in the settings row and write only on a changed selection. */
public final class DrawerLayoutSettings {
    private DrawerLayoutSettings() {}

    public static int columns(Context context) {
        return DesktopStore.drawerColumns(context);
    }

    public static void addRow(Activity context, LinearLayout body, LayoutPreference.PanelVisit visit) {
        View row = context.getLayoutInflater().inflate(R.layout.drawer_grid_row, body, false);
        String[] options = new String[DrawerColumns.COUNT];
        for (int i = 0; i < options.length; i++) {
            options[i] = String.valueOf(DrawerColumns.valueAt(i));
        }
        LayoutPreference.bindChoice(context, row, R.string.drawer_choose_columns, options,
                () -> DrawerColumns.choice(columns(context)),
                index -> DrawerColumns.select(columns(context), index, value ->
                        DesktopStore.setDrawerColumns(context, value)),
                () -> update(row, columns(context)), visit);
        body.addView(row);
    }

    private static void update(View row, int columns) {
        TextView title = row.findViewById(R.id.drawer_grid_label);
        TextView current = row.findViewById(R.id.drawer_grid_value);
        current.setText(String.valueOf(columns));
        LayoutPreference.describe(row, title.getText(), current.getText());
    }
}
