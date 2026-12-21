package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.CheckedTextView;
import android.widget.ListView;

import com.android.launcher3.R;

import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.function.BiPredicate;

/** Displays approved presentation metadata. Only the Home owner may authorize a choice. */
final class ClassicWardrobeColorSheet {
    private static final int INK = 0xff333333;
    // Use the darker focused/pressed surface when deciding whether to tint a label.
    private static final float MIN_SURFACE_LUMINANCE = Color.luminance(0xffeeeeee);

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
            BiPredicate<DialogInterface, T> handleOwnedPick) {
        List<Row<T>> options = new ArrayList<>(rows);
        ArrayAdapter<Row<T>> adapter = new ArrayAdapter<Row<T>>(context,
                R.layout.classic_wardrobe_color_row, options) {
            @Override public View getView(int position, View convertView, ViewGroup parent) {
                CheckedTextView row = (CheckedTextView) super.getView(position, convertView, parent);
                Integer argb = options.get(position).argb;
                boolean tint = readableInk(argb);
                row.setTextColor(tint ? argb : INK);
                // Retain the exact sample when the donor label tint would be unreadable.
                GradientDrawable sample = !tint && argb != null ? sample(row, argb) : null;
                row.setCompoundDrawablesRelative(row.getCompoundDrawablesRelative()[0], null, sample, null);
                return row;
            }
        };
        int initial = checked >= 0 && checked < options.size() ? checked : -1;
        return new AlertDialog.Builder(context).setTitle(R.string.classic_wardrobe_color)
                .setSingleChoiceItems(adapter, initial, (dialog, index) -> {
                    AlertDialog shown = (AlertDialog) dialog;
                    ListView list = shown.getListView();
                    if (!attached(shown, list) || index < 0 || index >= options.size()) return;
                    if (list.hasWindowFocus() && handleOwnedPick.test(dialog, options.get(index).choice)) {
                        shown.dismiss();
                    } else if (attached(shown, list)) {
                        // ListView ticks an item before delivering its click. A declined choice
                        // must not appear to have replaced the originally committed color.
                        if (initial >= 0) list.setItemChecked(initial, true);
                        else list.setItemChecked(index, false);
                    }
                })
                .setNegativeButton(android.R.string.cancel, null).create();
    }

    private static boolean attached(AlertDialog dialog, ListView list) {
        return dialog.isShowing() && list != null && list.isAttachedToWindow();
    }

    private static boolean readableInk(Integer argb) {
        return argb != null && Color.alpha(argb) == 255
                && (MIN_SURFACE_LUMINANCE + .05f) / (Color.luminance(argb) + .05f) >= 4.5f;
    }

    private static GradientDrawable sample(CheckedTextView row, int argb) {
        float density = row.getResources().getDisplayMetrics().density;
        int side = Math.max(1, Math.round(18 * density));
        GradientDrawable sample = new GradientDrawable();
        sample.setShape(GradientDrawable.OVAL);
        sample.setColor(argb);
        sample.setStroke(Math.max(1, Math.round(density)), INK);
        sample.setBounds(0, 0, side, side);
        return sample;
    }
}
