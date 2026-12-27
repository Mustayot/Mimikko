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
import android.widget.Toast;

import java.util.ArrayList;
import java.util.List;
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

    /** The drawer or scrolling settings visit owns its pickers while the activity is resumed. */
    public static final class PanelVisit {
        private final List<Runnable> refreshers = new ArrayList<>();
        private final List<Runnable> retirements = new ArrayList<>();
        private boolean resumed;

        void resume() {
            resumed = true;
            for (Runnable refresh : refreshers) refresh.run();
        }

        void pause() {
            resumed = false;
            for (Runnable retire : retirements) retire.run();
        }

        void onReturn(Runnable refresh) { refreshers.add(refresh); }

        boolean isResumed() { return resumed; }
    }

    static boolean ownsFocus(View control) {
        return control.isAttachedToWindow() && control.isShown() && control.isEnabled()
                && control.hasWindowFocus();
    }

    static void saveAndRefresh(Activity owner, Runnable write, Runnable refresh) {
        try {
            write.run();
        } catch (RuntimeException unavailable) {
            Toast.makeText(owner, R.string.layout_choice_save_failed, Toast.LENGTH_SHORT).show();
        }
        refresh.run();
    }

    /** The displayed preference and picker belong to this attached row. */
    public static void bindChoice(Activity owner, View row, int title, String[] labels,
            IntSupplier selected, IntConsumer save, Runnable refresh) {
        bindChoice(owner, row, title, labels, selected, save, refresh, null);
    }

    public static void bindChoice(Activity owner, View row, int title, String[] labels,
            IntSupplier selected, IntConsumer save, Runnable refresh, PanelVisit visit) {
        markAction(row);
        class Picker implements View.OnClickListener, View.OnAttachStateChangeListener {
            private AlertDialog active;

            private boolean attached() {
                return (visit == null || visit.resumed) && !owner.isDestroyed() && !owner.isFinishing()
                        && row.isAttachedToWindow() && row.isShown();
            }

            private boolean ownsDialog(AlertDialog dialog, View control) {
                return active == dialog && dialog.isShowing() && attached()
                        && (visit == null || ownsFocus(control));
            }

            @Override public void onClick(View v) {
                if (!attached() || !row.hasWindowFocus() || active != null
                        || (visit != null && !row.isEnabled())) return;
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
                    if (parent != list) return;
                    if (!ownsDialog(dialog, list)) {
                        // ListView checks the row before calling us. A covered click is not a choice.
                        if (visit != null && active == dialog && before >= 0 && before < labels.length) {
                            list.setItemChecked(before, true);
                        }
                        return;
                    }
                    if (index < 0 || index >= labels.length || index == before) return;
                    if (visit == null) {
                        if (selected.getAsInt() == before) save.accept(index);
                        refresh.run();
                        dialog.dismiss();
                        return;
                    }
                    // Retire this exact question before an accepted write or an error can re-enter.
                    retire();
                    if (!attached()) return;
                    saveAndRefresh(owner, () -> {
                        if (selected.getAsInt() == before) save.accept(index);
                    }, refresh);
                });
                View cancel = panel.findViewById(R.id.launcher_choice_cancel);
                cancel.setOnClickListener(button -> {
                    if (visit == null) {
                        if (active == dialog && dialog.isShowing()) dialog.dismiss();
                    } else if (button == cancel && ownsDialog(dialog, cancel)) {
                        retire();
                    }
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

            @Override public void onViewDetachedFromWindow(View v) { retire(); }

            private void retire() {
                AlertDialog prior = active;
                active = null;
                if (prior != null) prior.dismiss();
            }
        }
        Picker picker = new Picker();
        row.addOnAttachStateChangeListener(picker);
        row.setOnClickListener(picker);
        if (visit != null) {
            visit.onReturn(() -> {
                if (row.isAttachedToWindow()) refresh.run();
            });
            visit.retirements.add(picker::retire);
        }
        refresh.run();
    }

    public static void describe(View row, CharSequence... parts) {
        row.setContentDescription(String.join("\n", parts));
    }
}
