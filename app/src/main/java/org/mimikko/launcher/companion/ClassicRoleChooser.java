package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.launcher3.R;
import com.android.launcher3.PrivatePageSkin;

import java.util.ArrayList;
import java.util.List;
import java.util.function.BiPredicate;

/** Installed-only M124 chooser. Only an explicit status action asks the current owner to switch. */
final class ClassicRoleChooser {
    private ClassicRoleChooser() {}

    static AlertDialog create(Context context, ClassicWardrobe.Binding binding,
            BiPredicate<DialogInterface, ClassicWardrobe.Role> select) {
        return create(context, binding, (dialog, role) -> select.test(dialog, role), false, 0);
    }

    static Preparation showPreparation(Context context, ClassicWardrobe.Binding binding,
            BiPredicate<Preparation, ClassicWardrobe.Role> select) {
        return showPreparation(context, binding, 0, select);
    }

    static Preparation showPreparation(Context context, ClassicWardrobe.Binding binding,
            int scroll, BiPredicate<Preparation, ClassicWardrobe.Role> select) {
        return create(context, binding, select, true, scroll);
    }

    private static Preparation create(Context context, ClassicWardrobe.Binding binding,
            BiPredicate<Preparation, ClassicWardrobe.Role> select, boolean showPreparation, int scroll) {
        LayoutInflater inflater = LayoutInflater.from(context);
        View panel = inflater.inflate(R.layout.classic_role_chooser, null);
        LinearLayout rows = panel.findViewById(R.id.classic_role_candidates);
        Preparation dialog = new Preparation(context, panel.findViewById(R.id.classic_role_viewport), scroll);
        dialog.setView(panel);
        dialog.paper = panel;
        panel.findViewById(R.id.classic_role_back).setOnClickListener(view -> {
            if (focused(dialog, view)) dialog.dismiss();
        });
        float density = context.getResources().getDisplayMetrics().density;
        for (ClassicWardrobe.Role role : binding.roster.roles) {
            View row = inflater.inflate(R.layout.classic_role_candidate, rows, false);
            LinearLayout.LayoutParams params = (LinearLayout.LayoutParams) row.getLayoutParams();
            if (rows.getChildCount() > 0) params.topMargin = Math.round(6 * density);
            TextView name = row.findViewById(R.id.classic_role_name);
            name.setText(role.name == null ? context.getString(R.string.classic_role_current) : role.name);
            Button status = row.findViewById(R.id.classic_role_choice);
            status.setText(role == binding.active ? R.string.classic_role_active : R.string.classic_role_use);
            status.setContentDescription(context.getString(R.string.classic_role_status,
                    name.getText(), status.getText()));
            status.setEnabled(binding.canSwitch(role));
            if (status.isEnabled()) {
                if (showPreparation) dialog.choices.add(status);
                status.setOnClickListener(view -> {
                    if (dialog.preparing() || !focused(dialog, view) || !binding.canSwitch(role)) return;
                    if (showPreparation) {
                        dialog.begin(status, name.getText());
                        if (!select.test(dialog, role)) dialog.retry();
                    } else if (select.test(dialog, role)) {
                        dialog.dismiss();
                    }
                });
            }
            rows.addView(row, params);
        }
        return dialog;
    }

    static final class Preparation extends AlertDialog {
        private View paper;
        private PrivatePageSkin skin;
        private final Context context;
        private final List<Button> choices = new ArrayList<>();
        private Button selected;
        private CharSequence originalText, originalDescription;
        private final ScrollView viewport;
        private int pendingScroll;
        private Runnable removeScrollRestore;

        private Preparation(Context context, ScrollView viewport, int scroll) {
            super(context);
            this.context = context;
            this.viewport = viewport;
            pendingScroll = Math.max(0, scroll);
        }

        @Override protected void onStart() {
            super.onStart();
            Window window = getWindow();
            if (skin == null && paper != null) {
                skin = PrivatePageSkin.assistantPage(context, window, paper, R.id.classic_role_toolbar);
                if (skin != null) skin.resume();
            }
            if (window != null) {
                window.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
            }
            if (pendingScroll == 0 || viewport == null || removeScrollRestore != null) return;
            ViewTreeObserver tree = viewport.getViewTreeObserver();
            ViewTreeObserver.OnPreDrawListener restore = () -> {
                if (removeScrollRestore == null || !isShowing() || !viewport.isAttachedToWindow()) return true;
                int offset = pendingScroll;
                clearScrollRestore();
                pendingScroll = 0;
                viewport.scrollTo(0, offset);
                return true;
            };
            removeScrollRestore = () -> {
                ViewTreeObserver current = tree.isAlive() ? tree : viewport.getViewTreeObserver();
                if (current.isAlive()) current.removeOnPreDrawListener(restore);
            };
            tree.addOnPreDrawListener(restore);
        }

        @Override protected void onStop() {
            if (skin != null) skin.close();
            skin = null;
            clearScrollRestore();
            super.onStop();
        }

        private void clearScrollRestore() {
            Runnable remove = removeScrollRestore;
            removeScrollRestore = null;
            if (remove != null) remove.run();
        }

        int scrollForReturn() {
            return pendingScroll > 0 ? pendingScroll : viewport == null ? 0 : viewport.getScrollY();
        }

        private void begin(Button status, CharSequence name) {
            selected = status;
            originalText = status.getText();
            originalDescription = status.getContentDescription();
            for (Button choice : choices) choice.setEnabled(false);
            status.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
            status.setText(R.string.classic_role_preparing);
            status.setContentDescription(context.getString(R.string.classic_role_status, name, status.getText()));
        }

        boolean preparing() { return selected != null; }
        boolean canLeaveForApply() { return preparing() && focused(this, selected); }

        void retry() {
            if (!isShowing() || !preparing()) return;
            selected.setText(originalText);
            selected.setContentDescription(originalDescription);
            selected.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_NONE);
            selected = null;
            for (Button choice : choices) choice.setEnabled(true);
        }
    }

    private static boolean focused(AlertDialog dialog, View view) {
        return dialog.isShowing() && view.isAttachedToWindow() && view.hasWindowFocus();
    }
}
