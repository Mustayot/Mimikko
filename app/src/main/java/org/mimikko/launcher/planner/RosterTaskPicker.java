package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import com.android.launcher3.R;

import java.util.ArrayList;
import java.util.List;

/** M220's three-column template picker remains under its private M221 editor. */
final class RosterTaskPicker {
    interface Editor {
        void open(Roster.Template type, String initialText, int request, Result result);
    }

    interface Result {
        void finish(int request, int code);
    }

    private final Activity activity;
    private final Editor editor;
    private final Runnable committed;
    private final RosterTaskReturn ownership = new RosterTaskReturn();
    private final List<Button> options = new ArrayList<>();
    private AlertDialog dialog;

    RosterTaskPicker(Activity activity, Editor editor, Runnable committed) {
        this.activity = activity;
        this.editor = editor;
        this.committed = committed;
    }

    void show(Runnable closed) {
        LinearLayout choices = new LinearLayout(activity);
        choices.setOrientation(LinearLayout.VERTICAL);
        TextView notice = new TextView(activity);
        notice.setText(R.string.roster_notice);
        choices.addView(notice);
        RosterTemplates templates = new RosterTemplates(activity, choices, notice);
        String[] names = activity.getResources().getStringArray(R.array.roster_templates);
        String[] documents = activity.getResources().getStringArray(R.array.roster_template_documents);
        LinearLayout line = null;
        for (Roster.Template type : Roster.Template.values()) {
            if (type.ordinal() % 3 == 0) {
                line = templates.row();
                choices.addView(line);
            }
            String label = names[type.ordinal()];
            Button option = new Button(activity);
            option.setAllCaps(false);
            option.setText(label);
            templates.decorate(option, type);
            String initialText = type == Roster.Template.CUSTOM ? "" : documents[type.ordinal()];
            option.setOnClickListener(v -> choose(option, type, initialText));
            options.add(option);
            line.addView(option, new LinearLayout.LayoutParams(0, -2, 1));
        }
        ScrollView scroll = new ScrollView(activity);
        scroll.addView(choices);
        AlertDialog window = new AlertDialog.Builder(activity).setTitle(R.string.roster_new).setView(scroll)
                .setNegativeButton(android.R.string.cancel, null).create();
        NotebookActions.secure(window);
        window.setCanceledOnTouchOutside(false);
        window.setOnDismissListener(d -> {
            ownership.retire();
            dialog = null;
            closed.run();
        });
        dialog = window;
        try {
            window.show();
            templates.expand(window);
        } catch (RuntimeException unavailable) {
            close();
            throw unavailable;
        }
    }

    private boolean live() {
        return dialog != null && dialog.isShowing() && !activity.isFinishing() && !activity.isDestroyed();
    }

    private void choose(Button option, Roster.Template type, String initialText) {
        if (!live() || !option.hasWindowFocus() || !option.isShown()) return;
        RosterTaskReturn.Attempt attempt = ownership.begin();
        if (attempt == null) return;
        controls();
        try {
            editor.open(type, initialText, RosterTaskReturn.REQUEST,
                    (request, code) -> result(attempt, option, request, code));
        } catch (RuntimeException unavailable) {
            result(attempt, option, RosterTaskReturn.REQUEST, Activity.RESULT_CANCELED);
            Toast.makeText(activity, R.string.plan_error, Toast.LENGTH_LONG).show();
        }
    }

    private void result(RosterTaskReturn.Attempt attempt, Button option, int request, int code) {
        if (!live()) return;
        RosterTaskReturn.Outcome outcome = ownership.finish(attempt, request, code);
        if (outcome == RosterTaskReturn.Outcome.ACCEPT) {
            close();
            committed.run();
        } else if (outcome == RosterTaskReturn.Outcome.REOPEN) {
            controls();
            option.requestFocus();
        }
    }

    private void controls() {
        boolean idle = !ownership.waiting();
        dialog.setCancelable(idle);
        dialog.getButton(AlertDialog.BUTTON_NEGATIVE).setEnabled(idle);
        for (Button option : options) option.setEnabled(idle);
    }

    void close() {
        ownership.retire();
        if (dialog != null) {
            AlertDialog retired = dialog;
            dialog = null;
            retired.dismiss();
        }
    }
}
