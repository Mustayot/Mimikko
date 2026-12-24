package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;

import java.io.IOException;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.Executor;
import java.util.concurrent.ForkJoinPool;
import java.util.function.Consumer;

/** M159 app-private records: tap to restore, long-press to manage the selected backup. */
final class BackupShelfView {
    private final Activity owner;
    private final LinearLayout rows;
    private final LocalBackupShelf shelf;
    private final Consumer<LocalBackupShelf.Entry> open;
    private final Executor worker;
    private boolean resumed;
    private boolean refreshOnResume;
    private AlertDialog actions;
    private int generation;
    private int action;

    BackupShelfView(Activity owner, LinearLayout parent, Consumer<LocalBackupShelf.Entry> open) {
        this(owner, parent, open, ForkJoinPool.commonPool());
    }

    BackupShelfView(Activity owner, LinearLayout parent, Consumer<LocalBackupShelf.Entry> open, Executor worker) {
        this.owner = owner;
        this.open = open;
        this.worker = worker;
        shelf = new LocalBackupShelf(owner.getFilesDir());

        TextView title = new TextView(owner);
        title.setText(R.string.snapshot_device_list);
        LauncherSettingsMenu.markHeading(title);
        parent.addView(title);
        rows = new LinearLayout(owner);
        rows.setOrientation(LinearLayout.VERTICAL);
        parent.addView(rows);
    }

    void resume() {
        resumed = true;
        if (refreshOnResume) refresh();
    }

    void pause() {
        resumed = false;
        action++;
        if (actions != null) actions.dismiss();
        actions = null;
    }

    void refresh() {
        refreshOnResume = false;
        final int display = ++generation;
        rows.removeAllViews();
        notice(R.string.snapshot_device_loading);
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
        rows.removeAllViews();
        if (entries.isEmpty()) notice(empty);
        for (LocalBackupShelf.Entry entry : entries) {
            Button row = new Button(owner);
            StringBuilder label = new StringBuilder(entry.name);
            int categories = entry.declaredSections;
            if ((categories & DesktopSnapshot.HOME) != 0) label.append("\n").append(owner.getText(R.string.snapshot_home));
            if ((categories & DesktopSnapshot.SETTINGS) != 0) label.append("\n").append(owner.getText(R.string.snapshot_settings));
            if ((categories & DesktopSnapshot.WALLPAPER) != 0) label.append("\n").append(owner.getText(R.string.snapshot_wallpaper));
            row.setText(label.toString());
            row.setAllCaps(false);
            row.setOnClickListener(v -> {
                if (resumed && current(display)) {
                    action++;
                    open.accept(entry);
                }
            });
            row.setOnLongClickListener(v -> {
                if (resumed && current(display)) inspectActions(display, entry);
                return true;
            });
            rows.addView(row);
        }
    }

    private boolean current(int display) {
        return display == generation && !owner.isFinishing() && !owner.isDestroyed();
    }

    private boolean active(int display, int selected) {
        return resumed && current(display) && selected == action;
    }

    private void inspectActions(int display, LocalBackupShelf.Entry entry) {
        final int selected = ++action;
        worker.execute(() -> {
            try {
                int sections = shelf.availableSections(entry);
                owner.runOnUiThread(() -> {
                    if (active(display, selected)) showActions(display, selected,
                            entry, sections);
                });
            } catch (IOException | SecurityException unavailable) {
                owner.runOnUiThread(() -> showFailure(display, selected));
            }
        });
    }

    private void showActions(int display, int selected, LocalBackupShelf.Entry entry,
            int sections) {
        boolean restorable = sections != 0;
        boolean shareable = restorable && (sections & DesktopSnapshot.WALLPAPER) == 0;
        CharSequence delete = owner.getText(R.string.snapshot_device_delete);
        CharSequence restore = owner.getText(R.string.snapshot_device_restore);
        CharSequence[] choices = shareable
                ? new CharSequence[]{restore, owner.getText(R.string.snapshot_device_share), delete}
                : restorable ? new CharSequence[]{restore, delete} : new CharSequence[]{delete};
        actions = new AlertDialog.Builder(owner).setTitle(entry.name)
                .setItems(choices, (dialog, which) -> {
                    if (!active(display, selected)) return;
                    if (restorable && which == 0) {
                        action++;
                        open.accept(entry);
                    } else if (shareable && which == 1) {
                        confirmShare(display, selected, entry);
                    } else {
                        confirmRemoval(display, selected, entry);
                    }
                })
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private void confirmShare(int display, int selected, LocalBackupShelf.Entry entry) {
        actions = new AlertDialog.Builder(owner)
                .setTitle(R.string.snapshot_device_share)
                .setMessage(owner.getString(R.string.snapshot_device_share_confirm, entry.name))
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.snapshot_device_share, (dialog, which) -> {
                    if (!active(display, selected)) return;
                    final int sharing = ++action;
                    worker.execute(() -> {
                        try {
                            BackupShare.Copy copy = BackupShare.prepare(owner.getCacheDir(), shelf, entry,
                                    System.currentTimeMillis());
                            owner.runOnUiThread(() -> openChooser(display, sharing, copy));
                        } catch (IOException | SecurityException unavailable) {
                            owner.runOnUiThread(() -> showShareFailure(display, sharing));
                        }
                    });
                })
                .show();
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
        actions = new AlertDialog.Builder(owner)
                .setTitle(R.string.snapshot_device_delete)
                .setMessage(owner.getString(R.string.snapshot_device_delete_confirm, entry.name))
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.snapshot_device_delete, (dialog, which) -> {
                    if (!active(display, selected)) return;
                    final int removal = ++action;
                    worker.execute(() -> {
                        try {
                            shelf.remove(entry);
                            owner.runOnUiThread(this::removalCommitted);
                        } catch (IOException | SecurityException unavailable) {
                            owner.runOnUiThread(() -> showFailure(display, removal));
                        }
                    });
                })
                .show();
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
