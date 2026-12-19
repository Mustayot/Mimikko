package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.ArrayAdapter;
import android.widget.ListView;
import android.widget.TextView;
import android.widget.Toast;

import java.util.ArrayList;
import java.util.List;

/** M163's PromptDialog shape and current-choice behavior, with the maintained reflow consent. */
final class DesktopGridPrompt {
    private final Activity owner;
    private final View row;
    private final LauncherAppState app;
    private final Runnable refresh;
    private AlertDialog active;
    private InvariantDeviceProfile offeredFrom;
    private int generation;

    DesktopGridPrompt(Activity owner, View row, LauncherAppState app, Runnable refresh) {
        this.owner = owner;
        this.row = row;
        this.app = app;
        this.refresh = refresh;
    }

    private boolean attached() {
        return !owner.isFinishing() && !owner.isDestroyed() && row.isAttachedToWindow() && row.isShown();
    }

    private boolean current(InvariantDeviceProfile expected) {
        return app.desktopGridChange().canChoose() && app.getInvariantDeviceProfile() == expected;
    }

    private boolean accepts(AlertDialog window, InvariantDeviceProfile expected) {
        if (active != window || !window.isShowing() || !attached() || !current(expected)) return false;
        Window decor = window.getWindow();
        return decor != null && decor.getDecorView().hasWindowFocus();
    }

    void open() {
        if (active != null || !attached() || !row.hasWindowFocus()) return;
        InvariantDeviceProfile source = app.getInvariantDeviceProfile();
        if (!current(source)) return;
        List<ClassicGridProfile> profiles = new ArrayList<>(app.desktopGridChange().options());
        if (profiles.isEmpty()) return;

        CharSequence[] labels = new CharSequence[profiles.size()];
        int selected = -1;
        for (int i = 0; i < profiles.size(); i++) {
            ClassicGridProfile profile = profiles.get(i);
            labels[i] = owner.getString(R.string.desktop_grid_dimensions, profile.rows, profile.columns);
            if (source.numRows == profile.rows && source.numColumns == profile.columns) selected = i;
        }
        int checked = selected;
        View panel = owner.getLayoutInflater().inflate(R.layout.launcher_choice_panel, null);
        TextView heading = panel.findViewById(R.id.launcher_choice_title);
        heading.setText(R.string.desktop_grid_title);
        ListView list = panel.findViewById(R.id.launcher_choice_items);
        list.setChoiceMode(ListView.CHOICE_MODE_SINGLE);
        list.setAdapter(new ArrayAdapter<>(owner, R.layout.launcher_choice_item, labels));
        if (checked >= 0) {
            list.setItemChecked(checked, true);
            list.setSelection(checked);
        }

        AlertDialog picker = new AlertDialog.Builder(owner).setView(panel).create();
        list.setOnItemClickListener((parent, item, index, id) -> {
            // Current choice remains checked and open. The original doesn't consume it.
            if (!accepts(picker, source) || index < 0 || index >= profiles.size() || index == checked) return;
            ClassicGridProfile target = profiles.get(index);
            if (app.desktopGridChange().options().contains(target)) confirm(picker, source, target);
            else close();
        });
        panel.findViewById(R.id.launcher_choice_cancel).setOnClickListener(view -> {
            if (active == picker && picker.isShowing()) close();
        });
        show(picker, source);
        if (active != picker) return;
        Window window = picker.getWindow();
        if (window != null) {
            window.setBackgroundDrawableResource(android.R.color.transparent);
            float density = owner.getResources().getDisplayMetrics().density;
            int width = owner.getResources().getDisplayMetrics().widthPixels;
            window.setLayout(Math.max(1, Math.min(Math.round(293 * density),
                    width - Math.round(32 * density))), ViewGroup.LayoutParams.WRAP_CONTENT);
        }
    }

    private void confirm(AlertDialog picker, InvariantDeviceProfile source, ClassicGridProfile target) {
        // The picker has focus here; the row need not regain focus between same-owner prompts.
        AlertDialog review = new AlertDialog.Builder(owner)
                .setTitle(owner.getString(R.string.desktop_sizing_grid, target.rows, target.columns))
                .setMessage(R.string.desktop_grid_confirmation)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, null).create();
        active = review;
        picker.dismiss(); // Retire first so its dismissal cannot clear the replacement.
        if (!attached() || !current(source)) {
            close();
            return;
        }
        show(review, source);
        if (active != review) return;
        review.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(view -> apply(review, source, target));
    }

    private void apply(AlertDialog review, InvariantDeviceProfile source, ClassicGridProfile target) {
        if (!accepts(review, source)) return;
        if (!app.desktopGridChange().options().contains(target)) {
            close();
            return;
        }
        close();
        int submitted = generation;
        row.setEnabled(false);
        app.desktopGridChange().apply(target, result -> {
            if (generation != submitted || !attached()) return;
            refresh.run();
            if (result == DesktopGridStore.Result.BLOCKED || result == DesktopGridStore.Result.STALE) {
                Toast.makeText(owner, R.string.desktop_grid_unchanged, Toast.LENGTH_LONG).show();
            }
        });
    }

    private void show(AlertDialog next, InvariantDeviceProfile source) {
        active = next;
        offeredFrom = source;
        next.setCanceledOnTouchOutside(false);
        next.setOnDismissListener(ignored -> {
            if (active == next) {
                active = null;
                offeredFrom = null;
            }
        });
        try {
            next.show();
        } catch (WindowManager.BadTokenException retired) {
            close();
        }
    }

    void invalidateIfChanged() {
        if (active != null && (!attached() || !current(offeredFrom))) close();
    }

    void close() {
        generation++;
        AlertDialog previous = active;
        active = null;
        offeredFrom = null;
        if (previous != null) previous.dismiss();
    }
}
