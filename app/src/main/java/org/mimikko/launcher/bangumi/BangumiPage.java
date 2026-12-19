package org.mimikko.launcher.bangumi;

import android.app.Activity;
import android.content.res.TypedArray;
import android.view.View;
import android.widget.TextView;

/** Native activity window and recycled row guard, common to the two adjacent pages. */
abstract class BangumiPage extends Activity {
    private boolean resumed;
    @Override protected void onResume() { super.onResume(); resumed = true; }
    @Override protected void onPause() { resumed = false; super.onPause(); }
    boolean live(View v) {
        return resumed && !isFinishing() && !isDestroyed() && v.isAttachedToWindow()
                && v.isShown() && v.hasWindowFocus();
    }
    void tap(View v, Runnable action) { v.setOnClickListener(from -> { if (live(from)) action.run(); }); }
    int dp(int v) { return Math.round(v * getResources().getDisplayMetrics().density); }
    TextView action(CharSequence label) {
        TextView row = new TextView(this);
        row.setText(label);
        row.setGravity(android.view.Gravity.CENTER);
        row.setFocusable(true);
        row.setTextColor(getColor(com.android.launcher3.R.color.bangumi_ink));
        TypedArray a = obtainStyledAttributes(new int[]{android.R.attr.selectableItemBackground});
        try { row.setBackgroundResource(a.getResourceId(0, 0)); } finally { a.recycle(); }
        return row;
    }
}
