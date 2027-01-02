package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import java.io.IOException;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.Executor;
import java.util.concurrent.ForkJoinPool;
import java.util.function.Consumer;
import java.util.function.IntConsumer;

/** M159 app-private records: tap to restore, long-press to manage the selected backup. */
final class BackupShelfView {
    private final Activity owner;
    private final LinearLayout rows;
    private final Map<String, RecordRow> displayed = new LinkedHashMap<>();
    private final ManagedBackupShelf shelf;
    private final Consumer<LocalBackupShelf.Entry> open;
    private final Executor worker;
    private boolean resumed;
    private boolean refreshOnResume;
    private AlertDialog actions;
    private int generation;
    private int action;

    private static final class RecordRow {
        final LocalBackupShelf.Entry entry;
        final Button button;

        RecordRow(LocalBackupShelf.Entry entry, Button button) {
            this.entry = entry;
            this.button = button;
        }
    }

    BackupShelfView(Activity owner, LinearLayout parent, Consumer<LocalBackupShelf.Entry> open) {
        this(owner, parent, open, ForkJoinPool.commonPool());
    }

    BackupShelfView(Activity owner, LinearLayout parent, Consumer<LocalBackupShelf.Entry> open, Executor worker) {
        this.owner = owner;
        this.open = open;
        this.worker = worker;
        shelf = new ManagedBackupShelf(owner.getFilesDir(), owner.getNoBackupFilesDir());

        TextView title = new TextView(owner);
        title.setText(R.string.snapshot_device_list);
        LauncherSettingsMenu.markHeading(title);
        parent.addView(title);
        rows = new LinearLayout(owner);
        rows.setOrientation(LinearLayout.VERTICAL);
        parent.addView(rows);
    }

    /** Returning from a translucent/short-lived child may only resume this Activity. */
    void resumeFromActivity() {
        resumed = true;
        // One fresh generation reconciles committed disk changes and any deferred
        // deletion together. Old queued records remain disabled until the new bind.
        refresh();
    }

    // Returning from an in-Activity review is not another Activity resume.
    void resume() {
        resumed = true;
        if (refreshOnResume) refresh();
    }

    void pause() {
        resumed = false;
        action++;
        dismissActions();
    }

    void refresh() {
        refreshOnResume = false;
        dismissActions();
        final int display = ++generation;
        if (displayed.isEmpty()) {
            rows.removeAllViews();
            notice(R.string.snapshot_device_loading);
        } else {
            // Keep the mounted shelf and its geometry, but retire its now-stale records.
            for (RecordRow row : displayed.values()) row.button.setEnabled(false);
        }
        worker.execute(() -> {
            List<LocalBackupShelf.Entry> records;
            int status;
            try {
                records = shelf.entries();
                status = R.string.snapshot_device_empty;
            } catch (IOException | SecurityException failure) {
                records = Collections.emptyList();
                status = R.string.snapshot_device_failed;
            }
            final List<LocalBackupShelf.Entry> entries = records;
            final int message = status;
            owner.runOnUiThread(() -> populate(display, entries, message));
        });
    }

    private void populate(int display, List<LocalBackupShelf.Entry> entries, int empty) {
        if (!current(display)) return;
        if (entries.isEmpty()) {
            displayed.clear();
            rows.removeAllViews();
            notice(empty);
            return;
        }
        // Drop only the previous loading/empty notice on the first successful bind.
        if (displayed.isEmpty()) rows.removeAllViews();
        Map<String, RecordRow> next = new LinkedHashMap<>();
        for (LocalBackupShelf.Entry entry : entries) {
            RecordRow previous = displayed.get(entry.listKey());
            Button row = previous != null && previous.entry.sameListedFile(entry)
                    ? previous.button : new Button(owner);
            next.put(entry.listKey(), new RecordRow(entry, row));
        }
        for (RecordRow previous : displayed.values()) {
            RecordRow current = next.get(previous.entry.listKey());
            if (current == null || previous.button != current.button) rows.removeView(previous.button);
        }
        int index = 0;
        for (RecordRow row : next.values()) {
            int currentIndex = rows.indexOfChild(row.button);
            if (currentIndex != index) {
                if (currentIndex >= 0) rows.removeView(row.button);
                rows.addView(row.button, index);
            }
            bind(display, row.button, row.entry);
            index++;
        }
        displayed.clear();
        displayed.putAll(next);
    }

    private void bind(int display, Button row, LocalBackupShelf.Entry entry) {
        StringBuilder label = new StringBuilder(entry.name);
        int categories = entry.declaredSections;
        if ((categories & DesktopSnapshot.HOME) != 0) label.append("\n").append(owner.getText(R.string.snapshot_home));
        if ((categories & DesktopSnapshot.SETTINGS) != 0) label.append("\n").append(owner.getText(R.string.snapshot_settings));
        if ((categories & DesktopSnapshot.WALLPAPER) != 0) label.append("\n").append(owner.getText(R.string.snapshot_wallpaper));
        if ((categories & DesktopSnapshot.NOTES) != 0) label.append("\n").append(owner.getText(R.string.snapshot_notes));
        if (!label.toString().contentEquals(row.getText())) row.setText(label);
        row.setAllCaps(false);
        row.setOnClickListener(v -> {
            if (v == row && ownsRow(display, row)) {
                action++;
                open.accept(entry);
            }
        });
        row.setOnLongClickListener(v -> {
            if (v == row && ownsRow(display, row)) inspectActions(display, row, entry);
            return true;
        });
        row.setEnabled(true);
    }

    private boolean current(int display) {
        return display == generation && !owner.isFinishing() && !owner.isDestroyed();
    }

    private boolean active(int display, int selected) {
        return resumed && current(display) && selected == action;
    }

    private boolean ownsRow(int display, View row) {
        return resumed && current(display) && (actions == null || !actions.isShowing())
                && row.getParent() == rows && focused(row);
    }

    private boolean ownsAction(AlertDialog dialog, View control, int display, int selected) {
        return active(display, selected) && actions == dialog && dialog.isShowing() && focused(control);
    }

    private static boolean focused(View control) {
        return control.isAttachedToWindow() && control.isShown()
                && control.isEnabled() && control.hasWindowFocus();
    }

    private void showActionDialog(AlertDialog dialog) {
        actions = dialog;
        dialog.setOnDismissListener(dismissed -> {
            if (actions == dismissed) actions = null;
        });
        dialog.show();
    }

    private void dismissActions() {
        AlertDialog previous = actions;
        actions = null;
        if (previous != null) previous.dismiss();
    }

    private void inspectActions(int display, View row, LocalBackupShelf.Entry entry) {
        final int selected = ++action;
        worker.execute(() -> {
            try {
                int sections = shelf.availableSections(entry);
                owner.runOnUiThread(() -> {
                    if (selected == action && ownsRow(display, row)) {
                        showActions(display, selected, entry, sections);
                    }
                });
            } catch (IOException | SecurityException unavailable) {
                owner.runOnUiThread(() -> {
                    if (ownsRow(display, row)) showFailure(display, selected);
                });
            }
        });
    }

    private void showActions(int display, int selected, LocalBackupShelf.Entry entry,
            int sections) {
        boolean restorable = sections != 0;
        boolean shareable = restorable && !entry.notesLocation
                && (sections & (DesktopSnapshot.WALLPAPER | DesktopSnapshot.NOTES)) == 0;
        View body = owner.getLayoutInflater().inflate(R.layout.backup_shelf_actions, null);
        TextView title = body.findViewById(R.id.backup_shelf_action_title);
        title.setText(restorable ? entry.name : owner.getText(R.string.snapshot_device_invalid));
        LauncherSettingsMenu.markHeading(title);
        View restore = body.findViewById(R.id.backup_shelf_action_restore);
        View share = body.findViewById(R.id.backup_shelf_action_share);
        View delete = body.findViewById(R.id.backup_shelf_action_delete);
        View divider = body.findViewById(R.id.backup_shelf_action_divider);
        restore.setVisibility(restorable ? View.VISIBLE : View.GONE);
        share.setVisibility(shareable ? View.VISIBLE : View.GONE);
        divider.setVisibility(restorable ? View.VISIBLE : View.GONE);

        AlertDialog sheet = new AlertDialog.Builder(owner).create();
        sheet.setView(body, 0, 0, 0, 0);
        bindSheetAction(restore, sheet, display, selected, () -> {
            action++;
            open.accept(entry);
        });
        bindSheetAction(share, sheet, display, selected, () -> confirmShare(display, selected, entry));
        bindSheetAction(delete, sheet, display, selected, () -> confirmRemoval(display, selected, entry));
        sheet.setCanceledOnTouchOutside(true);
        showActionDialog(sheet);
        Window window = sheet.getWindow();
        if (window != null) {
            window.setBackgroundDrawableResource(android.R.color.transparent);
            window.setGravity(Gravity.BOTTOM);
            window.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        }
    }

    private void bindSheetAction(View target, AlertDialog sheet, int display,
            int selected, Runnable handler) {
        target.setOnClickListener(control -> {
            if (target != control || !ownsAction(sheet, control, display, selected)) return;
            dismissActions();
            handler.run();
        });
    }

    private void confirmAction(int display, int selected, int title, int question,
            String name, IntConsumer admit) {
        AlertDialog confirmation = new AlertDialog.Builder(owner)
                .setTitle(title)
                .setMessage(owner.getString(question, name))
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(title, null)
                .create();
        showActionDialog(confirmation);
        Button yes = confirmation.getButton(AlertDialog.BUTTON_POSITIVE);
        Button no = confirmation.getButton(AlertDialog.BUTTON_NEGATIVE);
        no.setOnClickListener(control -> {
            if (no != control || !ownsAction(confirmation, control, display, selected)) return;
            action++;
            dismissActions();
        });
        yes.setOnClickListener(control -> {
            if (yes != control || !ownsAction(confirmation, control, display, selected)) return;
            final int admitted = ++action;
            dismissActions();
            admit.accept(admitted);
        });
    }

    private void confirmShare(int display, int selected, LocalBackupShelf.Entry entry) {
        confirmAction(display, selected, R.string.snapshot_device_share,
                R.string.snapshot_device_share_confirm, entry.name, sharing ->
            worker.execute(() -> {
                try {
                    BackupShare.Copy copy = BackupShare.prepare(owner.getCacheDir(), shelf.desktopShelf(), entry,
                            System.currentTimeMillis());
                    owner.runOnUiThread(() -> openChooser(display, sharing, copy));
                } catch (IOException | SecurityException unavailable) {
                    owner.runOnUiThread(() -> showShareFailure(display, sharing));
                }
            }));
    }

    private void openChooser(int display, int sharing, BackupShare.Copy copy) {
        if (active(display, sharing)) {
            try {
                Intent chooser = BackupShareProvider.chooser(owner, copy);
                owner.startActivity(chooser);
                return; // The chooser opens; this says nothing about what the user sends.
            } catch (RuntimeException unavailable) {
                showShareFailure(display, sharing);
            }
        }
        worker.execute(copy::discard);
    }

    private void showShareFailure(int display, int sharing) {
        if (!active(display, sharing)) return;
        Toast.makeText(owner, R.string.snapshot_device_share_failed, Toast.LENGTH_SHORT).show();
        refresh();
    }

    private void confirmRemoval(int display, int selected, LocalBackupShelf.Entry entry) {
        confirmAction(display, selected, R.string.snapshot_device_delete,
                entry.notesLocation ? R.string.snapshot_device_delete_notes_confirm
                        : R.string.snapshot_device_delete_confirm, entry.name, removal ->
            worker.execute(() -> {
                try {
                    shelf.remove(entry);
                    owner.runOnUiThread(this::removalCommitted);
                } catch (IOException | SecurityException unavailable) {
                    owner.runOnUiThread(() -> showFailure(display, removal));
                }
            }));
    }

    private void removalCommitted() {
        if (owner.isFinishing() || owner.isDestroyed()) return;
        // A confirmed delete has already changed disk. Refresh the list, not the action.
        if (resumed) refresh();
        else refreshOnResume = true;
    }

    private void showFailure(int display, int selected) {
        if (!active(display, selected)) return;
        Toast.makeText(owner, R.string.snapshot_device_action_failed, Toast.LENGTH_SHORT).show();
        refresh();
    }

    private void notice(int label) {
        TextView notice = new TextView(owner);
        notice.setText(label);
        rows.addView(notice);
    }
}
