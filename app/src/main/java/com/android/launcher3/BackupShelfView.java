package com.android.launcher3;

import android.app.Activity;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.io.IOException;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.ForkJoinPool;
import java.util.function.Consumer;

/** M159 private device records; a tap enters the existing M160 confirmation flow. */
final class BackupShelfView {
    private final Activity owner;
    private final LinearLayout rows;
    private final LocalBackupShelf shelf;
    private final Consumer<String> open;
    private int generation;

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
            List<String> records;
            int status;
            try {
                records = shelf.list();
                status = R.string.snapshot_device_empty;
            } catch (IOException | SecurityException failure) {
                records = Collections.emptyList();
                status = R.string.snapshot_device_failed;
            }
            final List<String> titles = records;
            final int message = status;
            owner.runOnUiThread(() -> populate(display, titles, message));
        });
    }

    private void populate(int display, List<String> titles, int empty) {
        if (display != generation || owner.isFinishing() || owner.isDestroyed()) return;
        rows.removeAllViews();
        if (titles.isEmpty()) notice(empty);
        for (String name : titles) {
            Button row = new Button(owner);
            row.setText(name);
            row.setAllCaps(false);
            row.setOnClickListener(v -> {
                if (display == generation) open.accept(name);
            });
            rows.addView(row);
        }
    }

    private void notice(int label) {
        TextView notice = new TextView(owner);
        notice.setText(label);
        rows.addView(notice);
    }
}
