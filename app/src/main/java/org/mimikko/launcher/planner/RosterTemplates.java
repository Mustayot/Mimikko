package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.res.TypedArray;
import android.graphics.drawable.Drawable;
import android.view.Gravity;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.R;

/** M220 grid: declaration-order marks in the private Classic build only. */
final class RosterTemplates {
    private final Activity activity;
    private final int[] marks;

    RosterTemplates(Activity activity, LinearLayout choices, TextView notice) {
        this.activity = activity;
        marks = readMarks(activity);
        choices.setBackgroundColor(RosterView.ACCENT);
        notice.setTextColor(0xffffffff);
        notice.setPadding(dp(12), dp(8), dp(12), dp(8));
    }

    static int[] readMarks(Activity activity) {
        int[] marks = new int[Roster.Template.values().length];
        TypedArray art = activity.getResources().obtainTypedArray(R.array.roster_art);
        try {
            if (art.length() == marks.length) {
                for (int i = 0; i < marks.length; i++) marks[i] = art.getResourceId(i, 0);
            }
        } finally {
            art.recycle();
        }
        return marks;
    }

    LinearLayout row() {
        return new LinearLayout(activity) {
            @Override protected void onMeasure(int widthSpec, int heightSpec) {
                // Recover the four gutters from the actual window, not the device width.
                int gap = gutter(MeasureSpec.getSize(widthSpec), dp(107), dp(4));
                int half = gap / 2;
                setPadding(gap - half, 0, half, gap);
                for (int i = 0; i < getChildCount(); i++) {
                    LayoutParams cell = (LayoutParams) getChildAt(i).getLayoutParams();
                    cell.setMargins(half, 0, gap - half, 0);
                }
                super.onMeasure(widthSpec, heightSpec);
            }
        };
    }

    static int gutter(int available, int preferred, int minimum) {
        return Math.max(minimum, (available - 3 * preferred) / 4);
    }

    void decorate(Button option, Roster.Template type) {
        option.setBackgroundResource(R.drawable.roster_card);
        option.setTextColor(0xff333333);
        option.setTextSize(16);
        option.setSingleLine(false);
        option.setMinHeight(dp(127));
        option.setGravity(Gravity.CENTER);
        option.setPadding(dp(2), dp(20), dp(2), dp(10));
        int id = marks[type.ordinal()];
        if (id != 0) {
            Drawable image = activity.getDrawable(id);
            image.setBounds(0, 0, dp(53), dp(53));
            option.setCompoundDrawablePadding(dp(18));
            option.setCompoundDrawablesRelative(null, image, null, null);
            option.setGravity(Gravity.TOP | Gravity.CENTER_HORIZONTAL);
        }
    }

    void expand(AlertDialog window) {
        window.getWindow().setLayout(-1, -1);
    }

    private int dp(int value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
    }
}
