package com.android.launcher3;

import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Button;

/** Give a settings row a single actionable accessibility target and a current value. */
public final class LayoutPreference {
    private static final View.AccessibilityDelegate BUTTON = new View.AccessibilityDelegate() {
        @Override public void onInitializeAccessibilityNodeInfo(View view, AccessibilityNodeInfo info) {
            super.onInitializeAccessibilityNodeInfo(view, info);
            info.setClassName(Button.class.getName());
        }
    };

    private LayoutPreference() {}

    public static void markAction(View row) {
        row.setAccessibilityDelegate(BUTTON);
    }

    public static void describe(View row, CharSequence... parts) {
        row.setContentDescription(String.join("\n", parts));
    }
}
