package com.android.launcher3;

import android.content.Context;
import android.content.res.TypedArray;
import android.view.Gravity;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.CheckBox;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RadioButton;

/** M203: whole columns are actions; only the saved mode owns the two check marks. */
final class SettingsThemeChoices {
    private SettingsThemeChoices() {}

    static void bind(LinearLayout content, boolean custom, boolean enabled,
            Runnable useDefault, Runnable editCustom) {
        Context context = content.getContext();
        float density = context.getResources().getDisplayMetrics().density;
        LinearLayout row = new LinearLayout(context);
        row.setOrientation(LinearLayout.HORIZONTAL);
        int side = Math.round(20 * density);
        row.setPadding(side, Math.round(30 * density), side, Math.round(10 * density));
        int[] art = new int[2];
        TypedArray previews = context.getResources().obtainTypedArray(R.array.settings_theme_previews);
        try {
            if (previews.length() == art.length) {
                for (int i = 0; i < art.length; i++) art[i] = previews.getResourceId(i, 0);
            }
        } finally {
            previews.recycle();
        }
        add(row, art[0], R.string.settings_theme_default, !custom, enabled, useDefault, density);
        add(row, art[1], R.string.settings_theme_custom, custom, enabled, editCustom, density);
        content.addView(row, new LinearLayout.LayoutParams(-1, -2));
    }

    private static void add(LinearLayout row, int art, int label, boolean checked, boolean enabled,
            Runnable select, float density) {
        Context context = row.getContext();
        LinearLayout card = new LinearLayout(context);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setGravity(Gravity.CENTER_HORIZONTAL);
        if (art != 0) {
            ImageView image = new ImageView(context);
            image.setAdjustViewBounds(true);
            image.setMaxWidth(Math.round(138 * density));
            image.setMaxHeight(Math.round(247 * density));
            image.setImageResource(art);
            image.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
            card.addView(image, new LinearLayout.LayoutParams(-2, -2));
        }
        CheckBox mark = new CheckBox(context);
        mark.setText(label);
        mark.setTextSize(14);
        mark.setChecked(checked);
        mark.setEnabled(enabled);
        mark.setSaveEnabled(false);
        mark.setFocusable(false);
        mark.setClickable(false);
        mark.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        int padding = Math.round(5 * density);
        mark.setPadding(padding, padding, padding, padding);
        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(-2, -2);
        if (art != 0) params.topMargin = Math.round(10 * density);
        card.addView(mark, params);

        card.setBackgroundResource(android.R.drawable.list_selector_background);
        card.setMinimumHeight(Math.round(48 * density));
        card.setContentDescription(context.getText(label));
        card.setFocusable(true);
        card.setEnabled(enabled);
        card.setAccessibilityDelegate(new View.AccessibilityDelegate() {
            @Override public void onInitializeAccessibilityNodeInfo(View view, AccessibilityNodeInfo info) {
                super.onInitializeAccessibilityNodeInfo(view, info);
                info.setClassName(RadioButton.class.getName());
                info.setCheckable(true);
                info.setChecked(checked);
            }
        });
        card.setOnClickListener(v -> {
            if (enabled && row.getParent() != null && v.isAttachedToWindow()
                    && v.isShown() && v.hasWindowFocus()) select.run();
        });
        row.addView(card, new LinearLayout.LayoutParams(0, -2, 1));
    }
}
