package com.android.launcher3.allapps;

import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;

import com.android.launcher3.R;

/** The normal drawer's right action; the launcher owns the actual placement transaction. */
public final class DrawerBatchEntry {
    private DrawerBatchEntry() {}

    public static void bind(View container, Runnable open) {
        if (!(container instanceof FrameLayout)) return;
        FrameLayout header = (FrameLayout) container;
        if (header.findViewById(R.id.drawer_batch_action) != null) return;
        View field = header.findViewById(R.id.search_box_input);
        if (field == null || field.getParent() != header
                || !(field.getLayoutParams() instanceof FrameLayout.LayoutParams)) return;

        Button action = new Button(header.getContext(),
                null, android.R.attr.borderlessButtonStyle);
        action.setId(R.id.drawer_batch_action);
        action.setText(R.string.drawer_batch_add);
        action.setTextSize(12);
        action.setAllCaps(false);
        action.setMinWidth(0);
        action.setMinimumWidth(0);
        action.setPadding(0, 0, 0, 0);
        action.setOnClickListener(view -> open.run());

        int width = dp(header, 88);
        FrameLayout.LayoutParams fieldParams = (FrameLayout.LayoutParams) field.getLayoutParams();
        FrameLayout.LayoutParams actionParams = new FrameLayout.LayoutParams(
                width, dp(header, 48), Gravity.END | Gravity.BOTTOM);
        actionParams.setMarginEnd(fieldParams.getMarginEnd());
        actionParams.bottomMargin = Math.max(0,
                fieldParams.bottomMargin + (fieldParams.height - actionParams.height) / 2);
        fieldParams.setMarginEnd(fieldParams.getMarginEnd() + width);
        field.setLayoutParams(fieldParams);
        header.addView(action, actionParams);
    }

    private static int dp(View host, int value) {
        return Math.round(value * host.getResources().getDisplayMetrics().density);
    }
}
