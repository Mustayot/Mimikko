package org.mimikko.launcher.planner;

import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.MotionEvent;
import android.widget.CheckedTextView;
import android.widget.LinearLayout;

import com.android.launcher3.R;

/** Sunday-first WeekRepeatPicker, with taps and the same accessible click path. */
final class WeekStrip extends LinearLayout {
    private final WeekSweep sweep;
    private final CheckedTextView[] days = new CheckedTextView[7];
    private boolean touching;
    private boolean announcing;
    private int rendered = -1;

    WeekStrip(Context context, int mask) {
        super(context);
        sweep = new WeekSweep(mask);
        setGravity(Gravity.CENTER);
        setMotionEventSplittingEnabled(false);
        String[] labels = getResources().getStringArray(R.array.roster_days);
        for (int i = 0; i < days.length; i++) {
            int index = i;
            CheckedTextView day = new CheckedTextView(context);
            days[i] = day;
            day.setCheckMarkDrawable(null);
            day.setPadding(0, 0, 0, 0);
            day.setGravity(Gravity.CENTER);
            day.setText(labels[i]);
            day.setTextSize(labels[i].length() == 1 ? 14 : 11);
            day.setTextColor(Color.WHITE);
            day.setFocusable(true);
            day.setOnClickListener(v -> {
                if (announcing) return;
                sweep.toggle(index);
                render();
            });
            day.setOnTouchListener((v, event) -> {
                float x = v.getLeft() + event.getX();
                float y = v.getTop() + event.getY();
                switch (event.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN:
                        for (int j = 0; j < days.length; j++) {
                            sweep.bounds(j, days[j].getLeft(), days[j].getRight());
                        }
                        touching = true;
                        sweep.down(index, x, y);
                        break;
                    case MotionEvent.ACTION_MOVE:
                        if (touching) sweep.move(x, y, getMeasuredHeight());
                        break;
                    case MotionEvent.ACTION_UP:
                        if (!touching) return true;
                        touching = false;
                        sweep.up();
                        announcing = true;
                        try {
                            v.performClick();
                        } finally {
                            announcing = false;
                        }
                        break;
                    default:
                        touching = false;
                        sweep.cancel();
                        break;
                }
                render();
                return true;
            });
            LayoutParams params = new LayoutParams(dp(24), dp(24));
            if (i < days.length - 1) params.setMarginEnd(dp(6));
            addView(day, params);
        }
        render();
    }

    int committed() {
        return sweep.committed();
    }

    private void render() {
        for (int i = 0; i < days.length; i++) {
            boolean checked = (sweep.preview() & Recurrence.bit(i)) != 0;
            if (rendered != -1 && ((rendered ^ sweep.preview()) & Recurrence.bit(i)) == 0) continue;
            days[i].setChecked(checked);
            GradientDrawable circle = new GradientDrawable();
            circle.setShape(GradientDrawable.OVAL);
            circle.setColor(checked ? RosterView.ACCENT : 0xffdfdfdf);
            days[i].setBackground(circle);
        }
        rendered = sweep.preview();
    }

    private int dp(int value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }
}
