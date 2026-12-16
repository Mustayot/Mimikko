package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.SharedPreferences;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.view.Gravity;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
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
        NotebookPaper.Art art = NotebookPaper.Art.read(owner);
        NotebookPaper.Draft draft = new NotebookPaper.Draft(preferences, art);
        boolean classic = art != NotebookPaper.Art.COLORS;
        View list = classic ? grid(owner, draft, art) : colors(owner, draft);
        TextView unavailable = new TextView(owner);
        unavailable.setText(classic ? R.string.book_paper_membership : R.string.book_paper_unavailable);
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

    private static RadioGroup colors(Activity owner, NotebookPaper.Draft draft) {
        RadioGroup list = new RadioGroup(owner);
        list.setOrientation(LinearLayout.VERTICAL);
        for (NotebookPaper paper : NotebookPaper.values()) {
            if (!NotebookPaper.Art.COLORS.supports(paper)) continue;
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
        return list;
    }

    // L3 id/gg: three columns, a top-end selection mark and a 67 dp sheet above the name.
    private static LinearLayout grid(Activity owner, NotebookPaper.Draft draft, NotebookPaper.Art art) {
        LinearLayout grid = new LinearLayout(owner);
        grid.setOrientation(LinearLayout.VERTICAL);
        NotebookPaper[] papers = NotebookPaper.values();
        RadioButton[] choices = new RadioButton[papers.length];
        ImageView[] marks = new ImageView[papers.length];
        for (int start = 0; start < papers.length; start += 3) {
            LinearLayout row = new LinearLayout(owner);
            row.setWeightSum(3);
            grid.addView(row);
            for (int i = start; i < Math.min(start + 3, papers.length); i++) {
                NotebookPaper paper = papers[i];
                FrameLayout cell = new FrameLayout(owner);
                row.addView(cell, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1));
                RadioButton choice = new RadioButton(owner);
                choice.setButtonDrawable((Drawable) null);
                choice.setText(paper.label);
                choice.setTextSize(12);
                choice.setGravity(Gravity.CENTER);
                choice.setMinHeight(dp(owner, 100));
                choice.setPadding(0, dp(owner, 7), 0, dp(owner, 5));
                Drawable thumb = owner.getDrawable(art.thumbnail(paper));
                thumb.setBounds(0, 0, dp(owner, 67), dp(owner, 67));
                choice.setCompoundDrawablePadding(dp(owner, 5));
                choice.setCompoundDrawablesRelative(null, thumb, null, null);
                choice.setChecked(draft.selected() == paper);
                choices[i] = choice;
                cell.addView(choice, new FrameLayout.LayoutParams(
                        FrameLayout.LayoutParams.MATCH_PARENT, FrameLayout.LayoutParams.WRAP_CONTENT));
                ImageView mark = new ImageView(owner);
                mark.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
                mark.setImageResource(art.mark(choice.isChecked()));
                marks[i] = mark;
                cell.addView(mark, new FrameLayout.LayoutParams(
                        dp(owner, 13), dp(owner, 13), Gravity.TOP | Gravity.END));
                choice.setOnClickListener(v -> {
                    draft.choose(paper);
                    for (int j = 0; j < choices.length; j++) {
                        choices[j].setChecked(papers[j] == paper);
                        marks[j].setImageResource(art.mark(choices[j].isChecked()));
                    }
                });
            }
        }
        return grid;
    }

    private static void showMessage(Activity owner, int text) {
        Toast.makeText(owner, text, Toast.LENGTH_LONG).show();
    }

    private static int dp(Activity owner, int value) {
        return Math.round(value * owner.getResources().getDisplayMetrics().density);
    }
}
