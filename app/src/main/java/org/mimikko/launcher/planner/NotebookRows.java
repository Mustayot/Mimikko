package org.mimikko.launcher.planner;

import android.app.Activity;
import android.content.res.TypedArray;
import android.view.Gravity;
import android.view.View;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.R;

/** Native counterpart of NoteListAdapter's ordinary gh rows and three gi states. */
final class NotebookRows {
    enum Kind { MEMO, CHECKLIST, DIARY, FOLDER, ARROW, EMPTY, PROMPT, MISS, FILE }

    private final Activity activity;
    private final LinearLayout rows;
    private final int[] assets;

    NotebookRows(Activity activity, LinearLayout rows) {
        this.activity = activity;
        this.rows = rows;
        assets = art(activity);
    }

    private static int[] art(Activity activity) {
        TypedArray items = activity.getResources().obtainTypedArray(R.array.book_list_art);
        try {
            if (items.length() != Kind.values().length) return null;
            int[] icons = new int[items.length()];
            for (int i = 0; i < icons.length; i++) {
                icons[i] = items.getResourceId(i, 0);
                if (icons[i] == 0) return null;
            }
            return icons;
        } finally {
            items.recycle();
        }
    }

    View add(Kind kind, String name, String summary) {
        View row = activity.getLayoutInflater().inflate(R.layout.notebook_row, rows, false);
        String accessible = kind == Kind.FOLDER
                ? activity.getString(R.string.book_folder_row, name) : name;
        TextView title = row.findViewById(R.id.book_row_title);
        title.setText(assets == null ? accessible : name);
        TextView detail = row.findViewById(R.id.book_row_summary);
        detail.setText(summary);
        row.setContentDescription(description(accessible, summary));
        ImageView icon = row.findViewById(R.id.book_row_image);
        ImageView arrow = row.findViewById(R.id.book_row_arrow);
        if (assets != null) {
            icon.setImageResource(assets[kind.ordinal()]);
            arrow.setImageResource(assets[Kind.ARROW.ordinal()]);
            if (kind == Kind.FILE) arrow.setVisibility(View.INVISIBLE);
        } else {
            // Ordinary build: no invented replacement art. Keep a text gutter.
            detail.setTextColor(0xb3000000);
            icon.setVisibility(View.GONE);
            arrow.setVisibility(View.GONE);
            int gutter = dp(10);
            row.setPaddingRelative(gutter, 0, gutter, 0);
        }
        rows.addView(row);
        return row;
    }

    static String description(String label, String summary) {
        if (label.isEmpty()) return summary;
        return summary.isEmpty() ? label : label + "\n" + summary;
    }

    View empty(Kind state, int text) {
        TextView tip = new TextView(activity);
        tip.setText(text);
        tip.setGravity(Gravity.CENTER);
        tip.setTextColor(assets == null ? 0xb3000000 : 0x34000000);
        tip.setPadding(0, dp(20), 0, dp(20));
        if (assets != null) {
            tip.setCompoundDrawablePadding(dp(20));
            tip.setCompoundDrawablesWithIntrinsicBounds(0, assets[state.ordinal()], 0, 0);
        }
        rows.addView(tip, -1, -2);
        return tip;
    }

    private int dp(int value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
    }
}
