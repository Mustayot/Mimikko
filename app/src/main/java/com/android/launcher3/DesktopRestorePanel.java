package com.android.launcher3;

import android.app.Activity;
import android.view.Gravity;
import android.view.View;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;

import java.text.DateFormat;
import java.util.Date;
import java.util.function.Consumer;

/** Native M160 connected to one validated snapshot and its explicitly confirmed Home write. */
final class DesktopRestorePanel {
    private final Activity owner;
    final LinearLayout content;
    private final ScrollView reading;
    private final LinearLayout textBody, actions;
    final DesktopRestoreRead read = new DesktopRestoreRead();
    final DesktopRestoreSession state = new DesktopRestoreSession();
    private final Consumer<DesktopRestoreSession.Plan> review;
    private final Consumer<DesktopRestoreSession.Plan> apply;
    private final Runnable leave;
    private final String title;
    private final Long modifiedMillis;
    private int renderEpoch;

    DesktopRestorePanel(Activity owner, String title, Long modifiedMillis,
            Consumer<DesktopRestoreSession.Plan> review, Consumer<DesktopRestoreSession.Plan> apply,
            Runnable leave) {
        this.owner = owner;
        this.title = title;
        this.modifiedMillis = modifiedMillis;
        this.review = review;
        this.apply = apply;
        this.leave = leave;
        content = new LinearLayout(owner);
        content.setOrientation(LinearLayout.VERTICAL);
        int pad = Math.round(16 * owner.getResources().getDisplayMetrics().density);
        reading = new ScrollView(owner);
        reading.setFillViewport(true);
        textBody = new LinearLayout(owner);
        textBody.setOrientation(LinearLayout.VERTICAL);
        textBody.setPadding(pad, pad, pad, pad);
        reading.addView(textBody);
        content.addView(reading, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, 0, 1f));
        actions = new LinearLayout(owner);
        actions.setGravity(Gravity.END);
        actions.setPadding(pad, 0, pad, pad);
        content.addView(actions, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));
        render();
    }

    void back() {
        DesktopRestoreSession.Back next = state.back();
        if (next == DesktopRestoreSession.Back.LEAVE) leave.run();
        else if (next == DesktopRestoreSession.Back.OPTIONS) render();
    }

    void render() {
        int shown = ++renderEpoch;
        textBody.removeAllViews();
        actions.removeAllViews();
        reading.scrollTo(0, 0);
        textBody.setGravity(Gravity.CENTER);
        switch (state.step()) {
            case LOADING:
                busy(R.string.snapshot_restore_loading);
                action(android.R.string.cancel, this::back);
                break;
            case UNREADABLE:
                status(R.string.snapshot_restore_unreadable);
                action(android.R.string.ok, this::back);
                break;
            case OPTIONS:
                textBody.setGravity(Gravity.TOP);
                metadata();
                if (state.retry()) status((state.selected() & DesktopSnapshot.NOTES) != 0
                        ? R.string.snapshot_restore_again_notes : R.string.snapshot_restore_again);
                text(owner.getText(R.string.snapshot_restore_scope));
                CheckBox home = category(R.string.snapshot_home, DesktopSnapshot.HOME);
                CheckBox settings = category(R.string.snapshot_settings, DesktopSnapshot.SETTINGS);
                CheckBox wallpaper = category(R.string.snapshot_wallpaper, DesktopSnapshot.WALLPAPER);
                CheckBox notes = category(R.string.snapshot_notes, DesktopSnapshot.NOTES);
                Button next = action(R.string.snapshot_restore_review, () -> {
                    DesktopRestoreSession.Plan plan = state.review();
                    if (plan == null) return;
                    render();
                    review.accept(plan);
                });
                next.setEnabled(state.selected() != 0);
                home.setOnCheckedChangeListener((v, checked) -> {
                    if (owns(v, shown) && state.select(DesktopSnapshot.HOME, checked)) {
                        next.setEnabled(state.selected() != 0);
                    }
                });
                settings.setOnCheckedChangeListener((v, checked) -> {
                    if (owns(v, shown) && state.select(DesktopSnapshot.SETTINGS, checked)) {
                        next.setEnabled(state.selected() != 0);
                    }
                });
                wallpaper.setOnCheckedChangeListener((v, checked) -> {
                    if (owns(v, shown) && state.select(DesktopSnapshot.WALLPAPER, checked)) {
                        next.setEnabled(state.selected() != 0);
                    }
                });
                notes.setOnCheckedChangeListener((v, checked) -> {
                    if (owns(v, shown) && state.select(DesktopSnapshot.NOTES, checked)) {
                        next.setEnabled(state.selected() != 0);
                    }
                });
                action(android.R.string.cancel, this::back);
                break;
            case CHECKING:
                busy(R.string.snapshot_restore_checking);
                action(R.string.snapshot_restore_back, this::back);
                break;
            case REVIEW:
                textBody.setGravity(Gravity.TOP);
                metadata();
                review(state.plan());
                action(R.string.snapshot_restore_back, this::back);
                if (state.plan().sections() != 0) {
                    action(R.string.snapshot_device_restore, () -> {
                        DesktopRestoreSession.Plan plan = state.authorize();
                        if (plan == null) return;
                        render();
                        apply.accept(plan);
                    });
                }
                break;
            case APPLYING:
                busy(R.string.snapshot_restore_writing);
                break;
            case PARTIAL:
                metadata();
                status(state.plan().includes(DesktopSnapshot.NOTES)
                        ? R.string.snapshot_restore_partial_notes : R.string.snapshot_restore_partial);
                if ((state.plan().committedSections() & DesktopSnapshot.HOME) != 0) text(owner.getText(R.string.snapshot_home));
                if ((state.plan().committedSections() & DesktopSnapshot.SETTINGS) != 0) text(owner.getText(R.string.snapshot_settings));
                if ((state.plan().committedSections() & DesktopSnapshot.WALLPAPER) != 0) text(owner.getText(R.string.snapshot_wallpaper));
                if ((state.plan().committedSections() & DesktopSnapshot.NOTES) != 0) text(owner.getText(R.string.notes_backup_restored));
                action(android.R.string.ok, this::back);
                break;
            case COMPLETE:
                metadata();
                status(R.string.snapshot_restore_complete);
                if ((state.plan().sections() & DesktopSnapshot.HOME) != 0) {
                    text(owner.getText(R.string.snapshot_home));
                }
                if ((state.plan().sections() & DesktopSnapshot.SETTINGS) != 0) {
                    text(owner.getText(R.string.snapshot_settings));
                }
                if ((state.plan().sections() & DesktopSnapshot.WALLPAPER) != 0) {
                    text(owner.getText(R.string.snapshot_wallpaper));
                }
                if ((state.plan().sections() & DesktopSnapshot.NOTES) != 0) text(owner.getText(R.string.notes_backup_restored));
                if (state.plan().needsWidgets()) text(owner.getText(R.string.widget_rebind));
                action(android.R.string.ok, this::back);
                break;
        }
        actions.setVisibility(actions.getChildCount() == 0 ? View.GONE : View.VISIBLE);
    }

    private void metadata() {
        text(owner.getString(R.string.snapshot_restore_source,
                title == null ? owner.getText(R.string.snapshot_restore_document) : title));
        if (modifiedMillis != null) {
            text(owner.getString(R.string.snapshot_restore_date,
                    DateFormat.getDateTimeInstance().format(new Date(modifiedMillis))));
        }
    }

    private void review(DesktopRestoreSession.Plan plan) {
        DesktopSnapshot desired = plan.desired;
        if (plan.includes(DesktopSnapshot.WALLPAPER)) {
            text(owner.getText(R.string.snapshot_wallpaper_replace));
            if (!plan.includes(DesktopSnapshot.NOTES) && (plan.sections() & DesktopSnapshot.BOTH) != 0) {
                text(owner.getText(R.string.snapshot_restore_mixed));
            }
        }
        if (plan.includes(DesktopSnapshot.NOTES)) {
            DesktopRestoreSession.NotesReview preview = plan.notesPreview();
            text(owner.getString(R.string.notes_backup_counts, preview.folders(), preview.memos(), preview.checklists()));
            text(owner.getText(R.string.notes_backup_copy_only));
            if (preview.memoFolder() != null) text(owner.getString(R.string.notes_backup_memo_target, preview.memoFolder()));
            if (preview.checklistFolder() != null) text(owner.getString(R.string.notes_backup_todo_target, preview.checklistFolder()));
            if ((plan.sections() & ~DesktopSnapshot.NOTES) != 0) {
                text(owner.getText(R.string.snapshot_restore_notes_mixed));
            }
        }
        if (desired == null) return;
        if ((plan.sections() & DesktopSnapshot.BOTH) != 0) text(owner.getText(R.string.snapshot_confirm));
        if (desired.includes(DesktopSnapshot.HOME)) {
            text((plan.sections() & DesktopSnapshot.HOME) == 0
                    ? owner.getText(R.string.snapshot_nomatch)
                    : owner.getString(R.string.desktop_preview, plan.prior().count(desired),
                            desired.spots.size()));
            if (plan.needsWidgets()) text(owner.getText(R.string.widget_rebind));
        }
        if ((plan.sections() & DesktopSnapshot.SETTINGS) != 0) {
            text(owner.getText(R.string.snapshot_replace));
            for (int i = 0; i < DesktopTools.SNAPSHOT_SETTING_LABELS.length; i++) {
                text(((desired.flags & (1 << i)) == 0 ? "○ " : "● ")
                        + owner.getString(DesktopTools.SNAPSHOT_SETTING_LABELS[i]));
            }
            ClassicGridProfile grid = ClassicGridProfile.forId(desired.gridId);
            if (grid != null) {
                text(owner.getString(R.string.desktop_sizing_grid, grid.rows, grid.columns));
                text(owner.getText(R.string.desktop_grid_confirmation));
            }
            DesktopSnapshot.Options options = desired.options;
            int icon = options.value(DesktopSnapshot.Options.ICON, -1);
            int label = options.value(DesktopSnapshot.Options.LABEL, -1);
            int columns = options.value(DesktopSnapshot.Options.COLUMNS, -1);
            int effect = options.value(DesktopSnapshot.Options.EFFECT, -1);
            if (icon >= 0) text(owner.getString(R.string.desktop_sizing_summary,
                    owner.getText(R.string.desktop_sizing_icon), icon));
            if (label >= 0) text(owner.getString(R.string.desktop_sizing_summary,
                    owner.getText(R.string.desktop_sizing_labels), label));
            if (columns >= 0) text(owner.getString(R.string.snapshot_drawer_columns, columns));
            if (effect >= 0) text(owner.getString(R.string.snapshot_scroll_effect,
                    owner.getText(WorkspaceScrollSettings.effectLabel(effect))));
            option(options, DesktopSnapshot.Options.COMPANION_SCROLL, R.string.scroll_companion);
            option(options, DesktopSnapshot.Options.WALLPAPER_SCROLL, R.string.desktop_wallpaper_scroll);
            option(options, DesktopSnapshot.Options.LIGHT_WALLPAPER, R.string.desktop_wallpaper_adapt);
            int menu = options.value(DesktopSnapshot.Options.MENU_VERSION, -1);
            if (menu >= 0) text(owner.getString(R.string.snapshot_menu_choice,
                    owner.getText(R.string.home_menu_version), owner.getText(menu == 0
                            ? R.string.home_menu_old : R.string.home_menu_new)));
            int speed = options.value(DesktopSnapshot.Options.MENU_SPEED, -1);
            if (speed >= 0) {
                int[] names = {R.string.home_menu_speed_default, R.string.home_menu_speed_middle,
                        R.string.home_menu_speed_high};
                text(owner.getString(R.string.snapshot_menu_choice,
                        owner.getText(R.string.home_menu_speed), owner.getText(names[speed])));
            }
            option(options, DesktopSnapshot.Options.MENU_LABELS, R.string.home_menu_app_labels);
        }
    }

    private void option(DesktopSnapshot.Options options, int bit, int label) {
        int value = options.value(bit, -1);
        if (value >= 0) text((value == 0 ? "○ " : "● ") + owner.getText(label));
    }

    private CheckBox category(int label, int section) {
        CheckBox option = new CheckBox(owner);
        option.setText(label);
        option.setEnabled(section != 0 && (state.available() & section) != 0);
        option.setChecked(section != 0 && (state.selected() & section) != 0);
        textBody.addView(option);
        return option;
    }

    private TextView text(CharSequence label) {
        TextView view = new TextView(owner);
        view.setText(label);
        textBody.addView(view, wrapContent());
        return view;
    }

    private void busy(int label) {
        ProgressBar progress = new ProgressBar(owner);
        progress.setIndeterminate(true);
        textBody.addView(progress, wrapContent());
        status(label);
    }

    private void status(int label) {
        TextView view = text(owner.getText(label));
        view.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
    }

    private Button action(int label, Runnable run) {
        Button button = new Button(owner);
        int shown = renderEpoch;
        button.setText(label);
        button.setOnClickListener(v -> { if (owns(v, shown)) run.run(); });
        int wrap = LinearLayout.LayoutParams.WRAP_CONTENT;
        if (actions.getChildCount() == 0) {
            actions.addView(button, wrapContent());
        } else {
            // Two readable native targets even on a narrow or large-text screen.
            actions.getChildAt(0).setLayoutParams(new LinearLayout.LayoutParams(0, wrap, 1f));
            actions.addView(button, new LinearLayout.LayoutParams(0, wrap, 1f));
        }
        return button;
    }

    private static LinearLayout.LayoutParams wrapContent() {
        int wrap = LinearLayout.LayoutParams.WRAP_CONTENT;
        return new LinearLayout.LayoutParams(wrap, wrap);
    }

    private boolean owns(View view, int shown) {
        return shown == renderEpoch && view.isAttachedToWindow() && view.isShown()
                && view.hasWindowFocus() && !owner.isFinishing() && !owner.isDestroyed();
    }
}
