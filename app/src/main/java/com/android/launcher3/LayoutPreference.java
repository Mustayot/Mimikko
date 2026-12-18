package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.ListView;
import android.widget.TextView;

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
                View panel = owner.getLayoutInflater().inflate(R.layout.launcher_choice_panel, null);
                TextView heading = panel.findViewById(R.id.launcher_choice_title);
                heading.setText(title);
                ListView list = panel.findViewById(R.id.launcher_choice_items);
                list.setChoiceMode(ListView.CHOICE_MODE_SINGLE);
                list.setAdapter(new ArrayAdapter<>(owner, R.layout.launcher_choice_item, labels));
                if (before >= 0 && before < labels.length) {
                    list.setItemChecked(before, true);
                    list.setSelection(before);
                }
                AlertDialog dialog = new AlertDialog.Builder(owner).setView(panel).create();
                active = dialog;
                list.setOnItemClickListener((parent, item, index, id) -> {
                    // The dialog owns input focus once shown, not the underlying settings row.
                    if (active != dialog || !dialog.isShowing() || !attached()) return;
                    if (index < 0 || index >= labels.length || index == before) return;
                    if (selected.getAsInt() == before) save.accept(index);
                    refresh.run();
                    dialog.dismiss();
                });
                panel.findViewById(R.id.launcher_choice_cancel).setOnClickListener(button -> {
                    if (active == dialog && dialog.isShowing()) dialog.dismiss();
                });
                dialog.setCanceledOnTouchOutside(false);
                dialog.setOnDismissListener(dismissed -> {
                    if (active == dialog) active = null;
                });
                dialog.show();
                Window window = dialog.getWindow();
                if (window != null) {
                    window.setBackgroundDrawableResource(android.R.color.transparent);
                    float density = owner.getResources().getDisplayMetrics().density;
                    int width = owner.getResources().getDisplayMetrics().widthPixels;
                    int fittingWidth = Math.max(1, width - Math.round(32 * density));
                    window.setLayout(Math.min(Math.round(293 * density), fittingWidth),
                            ViewGroup.LayoutParams.WRAP_CONTENT);
                }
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
