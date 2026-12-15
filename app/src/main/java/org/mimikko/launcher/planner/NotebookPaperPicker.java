package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.SharedPreferences;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.R;

import java.util.function.BooleanSupplier;

/** Only the three drawable-free catalog entries work in the ordinary offline build. */
final class NotebookPaperPicker {
    private final NotebookActions actions;
    private final SharedPreferences preferences;
    private final BooleanSupplier owns;
    private final Runnable rebind;
    private AlertDialog current;

    NotebookPaperPicker(NotebookActions actions, SharedPreferences preferences, BooleanSupplier owns,
            Runnable rebind) {
        this.actions = actions;
        this.preferences = preferences;
        this.owns = owns;
        this.rebind = rebind;
    }

    void open() {
        Activity owner = actions.activity;
        if (!owns.getAsBoolean() || owner.isFinishing() || owner.isDestroyed()
                || (current != null && current.isShowing())) return;
        NotebookPaper.Draft draft = new NotebookPaper.Draft(preferences);
        RadioGroup list = new RadioGroup(owner);
        list.setOrientation(LinearLayout.VERTICAL);
        for (NotebookPaper paper : NotebookPaper.values()) {
            RadioButton choice = new RadioButton(owner);
            choice.setId(View.generateViewId());
            choice.setText(paper.label);
            choice.setMinHeight(dp(owner, 48));
            GradientDrawable preview = new GradientDrawable();
            preview.setColor(paper.background);
            preview.setCornerRadius(dp(owner, 2));
            preview.setStroke(dp(owner, 1), paper.outline);
            preview.setBounds(0, 0, dp(owner, 40), dp(owner, 40));
            choice.setCompoundDrawablePadding(dp(owner, 8));
            choice.setCompoundDrawablesRelative(preview, null, null, null);
            list.addView(choice);
            if (paper == draft.selected()) list.check(choice.getId());
            choice.setOnClickListener(v -> draft.choose(paper));
        }
        TextView unavailable = new TextView(owner);
        unavailable.setText(R.string.book_paper_unavailable);
        LinearLayout content = new LinearLayout(owner);
        content.setOrientation(LinearLayout.VERTICAL);
        int inset = dp(owner, 16);
        content.setPadding(inset, dp(owner, 10), inset, inset);
        content.addView(list);
        content.addView(unavailable);
        ScrollView scroll = new ScrollView(owner);
        scroll.addView(content);
        AlertDialog dialog = new AlertDialog.Builder(owner).setTitle(R.string.book_paper)
                .setView(scroll).setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, null).create();
        current = dialog;
        actions.privateDialog(dialog);
        if (!dialog.isShowing()) return;
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> actions.guard(() -> {
            if (current != dialog || !dialog.isShowing() || !owns.getAsBoolean()
                    || owner.isFinishing() || owner.isDestroyed()) return;
            NotebookPaper.Result result = draft.confirm(preferences);
            if (result == NotebookPaper.Result.FAILED) {
                showMessage(owner, R.string.book_paper_failed);
                return;
            }
            if (result == NotebookPaper.Result.UNCERTAIN) {
                showMessage(owner, R.string.book_paper_uncertain);
                dialog.dismiss();
                return;
            }
            if (result == NotebookPaper.Result.STALE) showMessage(owner, R.string.book_paper_stale);
            if (result != NotebookPaper.Result.UNCHANGED) rebind.run();
            dialog.dismiss();
        }));
    }

    private static void showMessage(Activity owner, int text) {
        Toast.makeText(owner, text, Toast.LENGTH_LONG).show();
    }

    private static int dp(Activity owner, int value) {
        return Math.round(value * owner.getResources().getDisplayMetrics().density);
    }
}
