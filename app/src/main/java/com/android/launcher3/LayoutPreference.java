package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Button;

import java.util.function.IntConsumer;
import java.util.function.IntSupplier;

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

    /** M162/M165: the displayed preference and the picker belong to this attached row. */
    public static void bindChoice(Activity owner, View row, int title, String[] labels,
            IntSupplier selected, IntConsumer save, Runnable refresh) {
        markAction(row);
        class Picker implements View.OnClickListener, View.OnAttachStateChangeListener {
            private AlertDialog active;

            private boolean attached() {
                return !owner.isDestroyed() && !owner.isFinishing()
                        && row.isAttachedToWindow() && row.isShown();
            }

            @Override public void onClick(View v) {
                if (!attached() || !row.hasWindowFocus() || active != null) return;
                refresh.run();
                int before = selected.getAsInt();
                active = new AlertDialog.Builder(owner).setTitle(title)
                        .setSingleChoiceItems(labels, before, (dialog, index) -> {
                            // The picker now owns focus, not the underlying row.
                            if (active != dialog || !active.isShowing() || !attached()) return;
                            if (index < 0 || index >= labels.length || index == before) return;
                            if (selected.getAsInt() == before) save.accept(index);
                            refresh.run();
                            dialog.dismiss();
                        })
                        .setNegativeButton(android.R.string.cancel, null).show();
                active.setOnDismissListener(dialog -> {
                    if (active == dialog) active = null;
                });
            }

            @Override public void onViewAttachedToWindow(View v) { refresh.run(); }

            @Override public void onViewDetachedFromWindow(View v) {
                AlertDialog prior = active;
                active = null;
                if (prior != null) prior.dismiss();
            }
        }
        Picker picker = new Picker();
        row.addOnAttachStateChangeListener(picker);
        row.setOnClickListener(picker);
        refresh.run();
    }

    public static void describe(View row, CharSequence... parts) {
        row.setContentDescription(String.join("\n", parts));
    }
}
