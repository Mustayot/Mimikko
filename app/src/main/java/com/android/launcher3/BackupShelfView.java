package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import java.io.IOException;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.ForkJoinPool;
import java.util.function.Consumer;

/** M159 app-private records: tap to restore, long-press to manage the selected backup. */
final class BackupShelfView {
    private final Activity owner;
    private final LinearLayout rows;
    private final LocalBackupShelf shelf;
    private final Consumer<String> open;
    private int generation;
    private int action;

    BackupShelfView(Activity owner, LinearLayout parent, Consumer<String> open) {
        this.owner = owner;
        this.open = open;
        shelf = new LocalBackupShelf(owner.getFilesDir());

        TextView title = new TextView(owner);
        title.setText(R.string.snapshot_device_list);
        LauncherSettingsMenu.markHeading(title);
        parent.addView(title);
        rows = new LinearLayout(owner);
        rows.setOrientation(LinearLayout.VERTICAL);
        parent.addView(rows);
    }

    void refresh() {
        final int display = ++generation;
        rows.removeAllViews();
        notice(R.string.snapshot_device_loading);
        ForkJoinPool.commonPool().execute(() -> {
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
        rows.removeAllViews();
        if (entries.isEmpty()) notice(empty);
        for (LocalBackupShelf.Entry entry : entries) {
            Button row = new Button(owner);
            row.setText(entry.name);
            row.setAllCaps(false);
            row.setOnClickListener(v -> {
                if (current(display)) {
                    action++;
                    open.accept(entry.name);
                }
            });
            row.setOnLongClickListener(v -> {
                if (current(display)) inspectActions(display, entry);
                return true;
            });
            rows.addView(row);
        }
    }

    private boolean current(int display) {
        return display == generation && !owner.isFinishing() && !owner.isDestroyed();
    }

    private void inspectActions(int display, LocalBackupShelf.Entry entry) {
        final int selected = ++action;
        ForkJoinPool.commonPool().execute(() -> {
            try {
                boolean restorable = shelf.isRestorable(entry);
                owner.runOnUiThread(() -> {
                    if (current(display) && selected == action) showActions(display, selected,
                            entry, restorable);
                });
            } catch (IOException | SecurityException unavailable) {
                owner.runOnUiThread(() -> showFailure(display, selected));
            }
        });
    }

    private void showActions(int display, int selected, LocalBackupShelf.Entry entry,
            boolean restorable) {
        CharSequence delete = owner.getText(R.string.snapshot_device_delete);
        CharSequence[] choices = restorable
                ? new CharSequence[]{owner.getText(R.string.snapshot_device_restore), delete}
                : new CharSequence[]{delete};
        new AlertDialog.Builder(owner).setTitle(entry.name)
                .setItems(choices, (dialog, which) -> {
                    if (!current(display) || selected != action) return;
                    if (restorable && which == 0) {
                        action++;
                        open.accept(entry.name);
                    } else {
                        confirmRemoval(display, selected, entry);
                    }
                })
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private void confirmRemoval(int display, int selected, LocalBackupShelf.Entry entry) {
        new AlertDialog.Builder(owner)
                .setTitle(R.string.snapshot_device_delete)
                .setMessage(owner.getString(R.string.snapshot_device_delete_confirm, entry.name))
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.snapshot_device_delete, (dialog, which) -> {
                    if (!current(display) || selected != action) return;
                    final int removal = ++action;
                    ForkJoinPool.commonPool().execute(() -> {
                        try {
                            shelf.remove(entry);
                            owner.runOnUiThread(() -> {
                                if (current(display) && removal == action) refresh();
                            });
                        } catch (IOException | SecurityException unavailable) {
                            owner.runOnUiThread(() -> showFailure(display, removal));
                        }
                    });
                })
                .show();
    }

    private void showFailure(int display, int selected) {
        if (!current(display) || selected != action) return;
        Toast.makeText(owner, R.string.snapshot_device_action_failed, Toast.LENGTH_SHORT).show();
        refresh();
    }

    private void notice(int label) {
        TextView notice = new TextView(owner);
        notice.setText(label);
        rows.addView(notice);
    }
}
