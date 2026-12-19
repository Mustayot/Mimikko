package org.mimikko.launcher.planner;

import android.app.AlertDialog;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.Window;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.launcher3.R;

import java.util.function.BiConsumer;
import java.util.function.IntFunction;
import java.util.function.IntPredicate;

import static android.view.ViewGroup.LayoutParams.MATCH_PARENT;
import static android.view.ViewGroup.LayoutParams.WRAP_CONTENT;

/** The M221 ring panel: single explicit top action over the wheel. */
final class AlarmToneSheet {
    final AlertDialog dialog;

    AlarmToneSheet(Context owner, String[] labels, int initial, IntPredicate available,
            IntFunction<Integer> actionText, BiConsumer<AlarmToneSheet, Integer> confirm) {
        LinearLayout body = new LinearLayout(owner);
        body.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable surface = new GradientDrawable();
        surface.setColor(Color.WHITE);
        float corner = dp(owner, 15);
        surface.setCornerRadii(new float[]{corner, corner, corner, corner, 0, 0, 0, 0});
        body.setBackground(surface);
        body.setMinimumHeight(dp(owner, 300));

        LinearLayout row = new LinearLayout(owner);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPaddingRelative(dp(owner, 16), 0, dp(owner, 12), 0);
        row.setMinimumHeight(dp(owner, 56));
        TextView title = new TextView(owner);
        title.setText(R.string.schedule_tone_heading);
        title.setTextColor(0xffb5354d);
        title.setTextSize(16);
        row.addView(title, new LinearLayout.LayoutParams(0, WRAP_CONTENT, 1));
        Button action = new Button(owner);
        action.setAllCaps(false);
        action.setTextColor(new ColorStateList(new int[][]{
                {android.R.attr.state_enabled}, {}}, new int[]{0xffb5354d, 0xff6d6d6d}));
        action.setMinHeight(dp(owner, 48));
        row.addView(action, WRAP_CONTENT, WRAP_CONTENT);
        body.addView(row, MATCH_PARENT, WRAP_CONTENT);

        AlarmToneWheel wheel = new AlarmToneWheel(owner, labels, initial, (index, settled) -> {
            action.setEnabled(settled && index >= 0 && available.test(index));
            action.setText(actionText.apply(index));
        });
        body.addView(wheel, MATCH_PARENT, dp(owner, 150));
        wheel.updateAction();
        action.setOnClickListener(view -> {
            if (wheel.isAttachedToWindow() && wheel.settled()) confirm.accept(this, wheel.selection());
        });

        ScrollView bounds = new ScrollView(owner);
        bounds.setFillViewport(true);
        bounds.addView(body, MATCH_PARENT, WRAP_CONTENT);
        dialog = new AlertDialog.Builder(owner).create();
        dialog.setView(bounds, 0, 0, 0, 0);
        dialog.setCanceledOnTouchOutside(true);
    }

    void position() {
        Window window = dialog.getWindow();
        if (window == null) return;
        window.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        window.setGravity(Gravity.BOTTOM);
        window.setDimAmount(.6f);
        window.setLayout(MATCH_PARENT, WRAP_CONTENT);
    }

    private static int dp(Context context, int value) {
        return Math.round(value * context.getResources().getDisplayMetrics().density);
    }
}
