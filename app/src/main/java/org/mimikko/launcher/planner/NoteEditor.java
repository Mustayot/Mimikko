package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.widget.Button;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.launcher3.R;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/** Native path for ordinary writable notes. The historical bridge and HTML are not loaded. */
final class NoteEditor {
    private static final int[] ALIGN = {R.string.note_left, R.string.note_center, R.string.note_right};
    private static final int[] SIZE = {R.string.note_small, R.string.note_medium, R.string.note_large};
    private final Activity activity;
    private final Planner planner;
    private final NoteField field;
    private final AlertDialog dialog;
    private final LinearLayout choices;
    private NoteDocument saved;
    private final FolderIndex.Folder folder;
    private Reminder item;
    private int panel;
    private final List<Runnable> indicators = new ArrayList<>();

    NoteEditor(Activity activity, Planner planner, Reminder item, FolderIndex.Folder folder) {
        this.folder = folder;
        this.activity = activity;
        this.planner = planner;
        this.item = item;
        saved = item == null ? NoteDocument.plain("") : planner.readNote(item);
        field = new NoteField(activity, saved);
        ScrollView scroll = new ScrollView(activity);
        LinearLayout body = new LinearLayout(activity);
        body.setOrientation(LinearLayout.VERTICAL);
        NotebookPaper.paint(NotebookPaper.preferences(activity), scroll);
        scroll.addView(body);
        LinearLayout toolbar = strip(body);
        choices = strip(body);
        choices.setVisibility(View.GONE);
        button(toolbar, R.string.note_color, () -> showPanel(1));
        Button alignment = button(toolbar, ALIGN[field.alignment()], () -> format(field::align));
        field.selectionChanged = () -> {
            alignment.setText(ALIGN[field.alignment()]);
            for (Runnable update : indicators) update.run();
        };
        button(toolbar, R.string.note_size, () -> showPanel(2));
        body.addView(field);
        TextView hint = new TextView(activity);
        hint.setText(R.string.note_help);
        body.addView(hint);
        dialog = new AlertDialog.Builder(activity).setTitle(R.string.plan_note).setView(scroll)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, null).create();
    }

    private LinearLayout strip(LinearLayout parent) {
        HorizontalScrollView scroll = new HorizontalScrollView(activity);
        LinearLayout row = new LinearLayout(activity);
        scroll.addView(row);
        parent.addView(scroll);
        return row;
    }

    private Button button(LinearLayout parent, int title, Runnable action) {
        Button button = new Button(activity);
        button.setAllCaps(false);
        button.setText(title);
        button.setOnClickListener(v -> action.run());
        parent.addView(button);
        return button;
    }

    private void showPanel(int which) {
        indicators.clear();
        choices.removeAllViews();
        panel = which == panel ? 0 : which;
        choices.setVisibility(panel == 0 ? View.GONE : View.VISIBLE);
        if (panel == 1) {
            int unit = Math.round(12 * activity.getResources().getDisplayMetrics().density);
            for (int i = 0; i < NoteDocument.paletteSize(); i++) {
                int index = i;
                int color = NoteDocument.swatch(i);
                GradientDrawable dot = new GradientDrawable();
                dot.setShape(GradientDrawable.OVAL);
                dot.setColor(color);
                View swatch = new View(activity);
                swatch.setBackground(new android.graphics.drawable.InsetDrawable(dot, unit));
                swatch.setContentDescription(activity.getString(R.string.note_swatch,
                        String.format(Locale.ROOT, "#%06X", color & 0xffffff)));
                swatch.setFocusable(true);
                swatch.setOnClickListener(v -> format(() -> field.color(index)));
                choices.addView(swatch, unit * 4, unit * 4);
                indicators.add(() -> {
                    boolean selected = index == field.selectedColor();
                    swatch.setSelected(selected);
                    dot.setStroke(selected ? Math.max(1, unit / 5) : 0, 0xff202020);
                });
            }
        } else if (panel == 2) {
            for (int i = 0; i < SIZE.length; i++) {
                int size = 4 + i;
                Button label = button(choices, SIZE[i], () -> format(() -> field.size(size)));
                indicators.add(() -> {
                    boolean selected = size == field.selectedSize();
                    label.setSelected(selected);
                    label.setAlpha(selected ? 1f : 0.65f);
                });
            }
        }
        field.selectionChanged.run();
    }

    private void format(Runnable change) {
        try {
            change.run();
            field.requestFocus();
        } catch (IllegalArgumentException | IllegalStateException invalid) {
            field.setError(activity.getString(R.string.note_failed));
        }
    }

    void show(Runnable closed) {
        NotebookActions.secure(dialog);
        dialog.setOnDismissListener(d -> closed.run());
        dialog.show();
        field.requestFocus();
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> {
            if (dialog.isShowing() && save()) dialog.dismiss();
        });
    }

    boolean onPause() {
        return !dialog.isShowing() || save();
    }

    boolean showing() {
        return dialog.isShowing();
    }

    void dismiss() {
        dialog.dismiss();
    }

    private boolean save() {
        try {
            NoteDocument draft = field.document();
            if (draft.same(saved)) return true;
            if (draft.title().isEmpty()) {
                field.setError(activity.getString(R.string.note_empty));
                return false;
            }
            item = planner.saveNote(item, draft, folder);
            saved = draft;
            return true;
        } catch (Planner.StaleEdit stale) {
            field.setError(activity.getString(R.string.note_stale));
        } catch (RuntimeException failed) {
            field.setError(activity.getString(R.string.note_failed));
        }
        return false;
    }
}
