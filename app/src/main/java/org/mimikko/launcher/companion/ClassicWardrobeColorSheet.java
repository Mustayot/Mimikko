package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.TextView;

import com.android.launcher3.R;

import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.function.BiPredicate;

/** Displays approved presentation metadata. Only the Home owner may authorize a choice. */
final class ClassicWardrobeColorSheet {
    static final class Row<T> {
        final T choice;
        final String label;
        final Integer argb;

        Row(T choice, String label, Integer argb) {
            this.choice = Objects.requireNonNull(choice);
            this.label = Objects.requireNonNull(label);
            this.argb = argb;
        }

        @Override public String toString() { return label; }
    }

    private ClassicWardrobeColorSheet() {}

    static <T> AlertDialog create(Context context, List<Row<T>> rows, int checked,
            BiPredicate<DialogInterface, T> requestSelection) {
        List<Row<T>> options = new ArrayList<>(rows);
        ArrayAdapter<Row<T>> adapter = new ArrayAdapter<Row<T>>(context,
                android.R.layout.simple_list_item_single_choice, options) {
            @Override public View getView(int position, View convertView, ViewGroup parent) {
                // Keep the platform checked row and native RTL start/end padding and marker.
                TextView row = (TextView) super.getView(position, convertView, parent);
                float density = context.getResources().getDisplayMetrics().density;
                int side = Math.max(1, Math.round(18 * density));
                GradientDrawable sample = new GradientDrawable();
                sample.setShape(GradientDrawable.OVAL);
                Integer argb = options.get(position).argb;
                sample.setColor(argb == null ? Color.TRANSPARENT : argb);
                sample.setStroke(Math.max(1, Math.round(density)), row.getCurrentTextColor());
                sample.setBounds(0, 0, side, side);
                row.setCompoundDrawablePadding(Math.round(8 * density));
                row.setCompoundDrawablesRelative(sample, null, null, null);
                return row;
            }
        };
        int initial = checked >= 0 && checked < options.size() ? checked : -1;
        return new AlertDialog.Builder(context).setTitle(R.string.classic_wardrobe_color)
                .setSingleChoiceItems(adapter, initial, (dialog, index) -> {
                    if (index >= 0 && index < options.size()
                            && requestSelection.test(dialog, options.get(index).choice)) {
                        dialog.dismiss();
                    }
                })
                .setNegativeButton(android.R.string.cancel, null).create();
    }
}
