package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.SharedPreferences;
import android.view.Gravity;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.launcher3.R;

import java.util.function.BooleanSupplier;

/** L3 preset -11 is not a journal record. It supports viewing and confirmed removal only. */
final class NotebookIntroduction {
    private static final String HIDDEN = "delete_memo_instr";
    static final long UPDATED = 1538308843192L;

    private final NotebookActions actions;
    private final SharedPreferences preferences;
    private final String[] lines;

    NotebookIntroduction(NotebookActions actions, SharedPreferences preferences) {
        this.actions = actions;
        this.preferences = preferences;
        lines = actions.activity.getResources().getStringArray(R.array.book_introduction);
    }

    String title() {
        return lines.length == 20 && !lines[0].isEmpty() && !preferences.getBoolean(HIDDEN, false)
                ? lines[0] : null;
    }

    void read() {
        if (title() == null) return;
        Activity owner = actions.activity;
        ScrollView scroll = new ScrollView(owner);
        NotebookPaper.paint(preferences, scroll);
        LinearLayout body = new LinearLayout(owner);
        body.setOrientation(LinearLayout.VERTICAL);
        int padding = Math.round(16 * owner.getResources().getDisplayMetrics().density);
        body.setPadding(padding, padding, padding, padding);
        scroll.addView(body);
        for (int index = 0; index < lines.length; index++) {
            TextView paragraph = new TextView(owner);
            paragraph.setTextColor(0xff333333);
            paragraph.setTextSize(18);
            paragraph.setGravity(index == 0 ? Gravity.CENTER_HORIZONTAL
                    : index >= 18 ? Gravity.RIGHT : Gravity.LEFT);
            paragraph.setText(lines[index]);
            body.addView(paragraph, -1, -2);
        }
        actions.privateDialog(new AlertDialog.Builder(owner)
                .setTitle(title()).setView(scroll)
                .setNegativeButton(R.string.book_back, null).create());
    }

    void options(BooleanSupplier current, Runnable refresh) {
        if (title() == null || !current.getAsBoolean()) return;
        Activity owner = actions.activity;
        actions.privateDialog(new AlertDialog.Builder(owner).setTitle(R.string.book_more_actions)
                .setItems(new String[]{owner.getString(R.string.plan_delete)}, (dialog, which) ->
                        actions.guard(() -> {
                            if (which == 0 && current.getAsBoolean() && title() != null) {
                                confirm(current, refresh);
                            }
                        }))
                .setNegativeButton(android.R.string.cancel, null).create());
    }

    private void confirm(BooleanSupplier current, Runnable refresh) {
        actions.privateDialog(new AlertDialog.Builder(actions.activity)
                .setMessage(R.string.book_intro_delete)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (dialog, which) -> actions.guard(() -> {
                    if (!current.getAsBoolean() || title() == null) return;
                    preferences.edit().putBoolean(HIDDEN, true).apply();
                    refresh.run();
                })).create());
    }
}
