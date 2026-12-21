package com.android.launcher3;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.InputFilter;
import android.view.View;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.util.Date;
import java.util.concurrent.ForkJoinPool;

/** M161 local document adaptation. No URI grant or drafts are saved to application storage. */
final class NewBackupForm {
    private static final int FIRST_CREATE = 0x200;
    private static final int LAST_CREATE = 0x7fff;
    private static final String NAME = "backup.new.name";
    private static final String MASK = "backup.new.sections";
    private static final String PENDING_NAME = "backup.picker.name";
    private static final String PENDING_MASK = "backup.picker.sections";
    private static final String PENDING_CODE = "backup.picker.code";
    private static final String NEXT_CODE = "backup.picker.next";
    private static final String COPYING = "backup.new.copying";
    private final Activity activity;
    private final EditText name;
    private final CheckBox home;
    private final CheckBox settings;
    private final CheckBox wallpaper;
    private final Button choose;
    private final Button local;
    private final Button cancel;
    private final TextView status;
    private boolean started;
    private LocalBackupRequest awaiting;
    private int awaitingCode;
    private int nextCode = FIRST_CREATE;
    private ExportJob copying;

    NewBackupForm(Activity activity, Bundle saved, ExportJob retained) {
        this.activity = activity;
        copying = retained;
        int sections = saved == null ? DesktopSnapshot.BOTH : saved.getInt(MASK, DesktopSnapshot.BOTH);
        String suggested = LocalBackupRequest.suggestedName(new Date());
        String draft = saved == null ? suggested : saved.getString(NAME, suggested);
        if (saved != null) {
            int next = saved.getInt(NEXT_CODE, FIRST_CREATE);
            if (next >= FIRST_CREATE && next <= LAST_CREATE + 1) nextCode = next;
        }
        // The state Bundle can predate delivery of a picker result. A retained job has
        // already consumed it; a lost job must never reconstruct or reissue that picker.
        if (retained != null) {
            nextCode = Math.max(nextCode, retained.requestCode + 1);
            sections = retained.request.sections;
            draft = retained.request.name;
        } else if (saved != null && !saved.getBoolean(COPYING)) {
            String pendingName = saved.getString(PENDING_NAME);
            int pendingMask = saved.getInt(PENDING_MASK);
            int pendingCode = saved.getInt(PENDING_CODE);
            if (pendingCode >= FIRST_CREATE && pendingCode < nextCode
                    && LocalBackupRequest.validName(pendingName)
                    && LocalBackupRequest.validSections(pendingMask)
                    && pendingMask != DesktopSnapshot.WALLPAPER) {
                awaiting = new LocalBackupRequest(pendingName, pendingMask);
                awaitingCode = pendingCode;
            }
        }

        if (sections != 0 && !LocalBackupRequest.validSections(sections)) sections = DesktopSnapshot.BOTH;
        LinearLayout body = new LinearLayout(activity);
        body.setOrientation(LinearLayout.VERTICAL);
        int gap = Math.round(16 * activity.getResources().getDisplayMetrics().density);
        body.setPadding(gap, gap, gap, gap);
        TextView heading = text(body, R.string.snapshot_new_title);
        heading.setTextSize(24);
        LauncherSettingsMenu.markHeading(heading);
        TextView field = text(body, R.string.snapshot_new_name);
        field.setLabelFor(R.id.snapshot_new_name);

        name = new EditText(activity);
        name.setId(R.id.snapshot_new_name);
        name.setSaveEnabled(false); // Only this form owns draft recreation.
        name.setSingleLine(true);
        name.setFilters(new InputFilter[]{new InputFilter.LengthFilter(4096)});
        name.setText(draft);
        name.setSelection(name.length());
        body.addView(name);

        text(body, R.string.snapshot_new_scope);
        home = category(body, R.string.snapshot_home, sections, DesktopSnapshot.HOME);
        settings = category(body, R.string.snapshot_settings, sections, DesktopSnapshot.SETTINGS);
        wallpaper = category(body, R.string.snapshot_wallpaper, sections, DesktopSnapshot.WALLPAPER);
        category(body, R.string.snapshot_notes, 0, 0);
        text(body, R.string.snapshot_new_file_hint);
        text(body, R.string.snapshot_new_wallpaper_hint);

        status = text(body, R.string.snapshot_new_writing);
        status.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
        status.setVisibility(View.GONE);
        local = button(body, R.string.snapshot_save_device, this::saveLocal);
        choose = button(body, R.string.snapshot_new_destination, this::openDestination);
        cancel = button(body, android.R.string.cancel, () -> {
            if (!busy()) activity.finish();
        });

        wallpaper.setOnCheckedChangeListener((ignored, checked) -> {
            if (checked) {
                home.setChecked(false);
                settings.setChecked(false);
            }
            refreshControls();
        });
        home.setOnCheckedChangeListener((ignored, checked) -> {
            if (checked) wallpaper.setChecked(false);
        });
        settings.setOnCheckedChangeListener((ignored, checked) -> {
            if (checked) wallpaper.setChecked(false);
        });

        ScrollView scroll = new ScrollView(activity);
        scroll.setFitsSystemWindows(true);
        scroll.addView(body);
        activity.setContentView(scroll);
        refreshControls();
        if (copying != null) showStatus(R.string.snapshot_new_writing);
        else if (saved != null && saved.getBoolean(COPYING)) {
            showStatus(R.string.snapshot_new_interrupted);
        }
    }

    private TextView text(LinearLayout body, int label) {
        TextView view = new TextView(activity);
        view.setText(label);
        body.addView(view);
        return view;
    }

    private CheckBox category(LinearLayout body, int label, int source, int bit) {
        CheckBox view = new CheckBox(activity);
        view.setText(label);
        view.setEnabled(bit != 0);
        view.setChecked((source & bit) != 0);
        body.addView(view);
        return view;
    }

    private Button button(LinearLayout body, int label, Runnable onClick) {
        Button view = new Button(activity);
        view.setText(label);
        view.setOnClickListener(v -> onClick.run());
        body.addView(view);
        return view;
    }

    private int mask() {
        if (wallpaper.isChecked()) return DesktopSnapshot.WALLPAPER;
        return (home.isChecked() ? DesktopSnapshot.HOME : 0)
                | (settings.isChecked() ? DesktopSnapshot.SETTINGS : 0);
    }

    private LocalBackupRequest confirmedRequest() {
        if (busy() || activity.isFinishing() || activity.isDestroyed()) return null;
        String draft = name.getText().toString();
        if (!LocalBackupRequest.validName(draft)) {
            name.setError(activity.getString(R.string.snapshot_new_invalid_name));
            name.requestFocus();
            return null;
        }
        int sections = mask();
        if (!LocalBackupRequest.validSections(sections)) {
            showStatus(R.string.snapshot_new_empty);
            return null;
        }
        return new LocalBackupRequest(draft, sections);
    }

    private void saveLocal() {
        LocalBackupRequest request = confirmedRequest();
        if (request != null) write(new ExportJob(0, request), null);
    }

    private void openDestination() {
        LocalBackupRequest request = confirmedRequest();
        if (request == null || request.sections == DesktopSnapshot.WALLPAPER) return;
        if (nextCode > LAST_CREATE) {
            showStatus(R.string.tool_unavailable);
            return;
        }
        awaiting = request;
        awaitingCode = nextCode++;
        refreshControls();
        status.setVisibility(View.GONE);
        Intent intent = new Intent(Intent.ACTION_CREATE_DOCUMENT)
                .addCategory(Intent.CATEGORY_OPENABLE).setType("application/octet-stream")
                .putExtra(Intent.EXTRA_LOCAL_ONLY, true)
                .putExtra(Intent.EXTRA_TITLE, awaiting.documentTitle);
        try {
            activity.startActivityForResult(intent, awaitingCode);
        } catch (RuntimeException unavailable) {
            clearAwaiting();
            refreshControls();
            showStatus(R.string.tool_unavailable);
        }
    }

    void onResult(int code, int result, Intent data) {
        if (code != awaitingCode || awaiting == null || copying != null) return;
        LocalBackupRequest captured = awaiting;
        clearAwaiting();
        refreshControls();
        if (result != Activity.RESULT_OK || activity.isFinishing() || activity.isDestroyed()) return;
        Uri destination = data == null ? null : data.getData();
        if (!DesktopTools.external(destination)) {
            showStatus(R.string.tool_failed);
            return;
        }
        write(new ExportJob(code, captured), destination);
    }

    private void write(ExportJob job, Uri destination) {
        copying = job;
        refreshControls();
        showStatus(R.string.snapshot_new_writing);
        if (started) job.bind(this);
        job.start(activity.getApplicationContext(), destination);
    }

    private void clearAwaiting() {
        awaiting = null;
        awaitingCode = 0;
    }

    boolean busy() {
        return awaiting != null || copying != null;
    }

    private void refreshControls() {
        boolean editing = !busy();
        name.setEnabled(editing);
        home.setEnabled(editing);
        settings.setEnabled(editing);
        wallpaper.setEnabled(editing);
        choose.setEnabled(editing && !wallpaper.isChecked());
        local.setEnabled(editing);
        cancel.setEnabled(editing);
    }

    private void showStatus(int id) {
        status.setText(id);
        status.setVisibility(View.VISIBLE);
    }

    void save(Bundle state) {
        state.putString(NAME, name.getText().toString());
        state.putInt(MASK, mask());
        state.putInt(NEXT_CODE, nextCode);
        if (awaiting != null) {
            state.putString(PENDING_NAME, awaiting.name);
            state.putInt(PENDING_MASK, awaiting.sections);
            state.putInt(PENDING_CODE, awaitingCode);
        }
        state.putBoolean(COPYING, copying != null);
    }

    void start() {
        started = true;
        if (copying != null) copying.bind(this);
    }

    void stop() {
        started = false;
        if (copying != null) copying.unbind(this);
    }

    ExportJob retain() {
        return copying;
    }

    private void completed(ExportJob job, int result) {
        if (copying != job || !started || activity.isFinishing() || activity.isDestroyed()) return;
        job.unbind(this);
        copying = null;
        clearAwaiting();
        refreshControls();
        if (result == R.string.tool_saved) {
            Toast.makeText(activity.getApplicationContext(), R.string.tool_saved, Toast.LENGTH_LONG).show();
            activity.finish();
        } else {
            showStatus(result);
        }
    }

    /** Application context only for I/O; a stopped frame never owns the completion callback. */
    static final class ExportJob {
        private final int requestCode;
        private final LocalBackupRequest request;
        private NewBackupForm owner;
        private Integer outcome;

        private ExportJob(int requestCode, LocalBackupRequest request) {
            this.requestCode = requestCode;
            this.request = request;
        }

        void bind(NewBackupForm newOwner) {
            owner = newOwner;
            if (outcome != null) newOwner.completed(this, outcome);
        }

        void unbind(NewBackupForm oldOwner) {
            if (owner == oldOwner) owner = null;
        }

        void start(Context app, Uri destination) {
            Handler main = new Handler(Looper.getMainLooper());
            if (request.sections == DesktopSnapshot.WALLPAPER) {
                if (destination != null) {
                    finish(R.string.tool_failed);
                    return;
                }
                ForkJoinPool.commonPool().execute(() -> {
                    int result;
                    try {
                        DesktopSnapshot image = DesktopWallpaperBackup.capture(app);
                        new LocalBackupShelf(app.getFilesDir()).save(request, image);
                        result = R.string.tool_saved;
                    } catch (java.nio.file.FileAlreadyExistsException duplicate) {
                        result = R.string.snapshot_device_duplicate;
                    } catch (Exception unavailable) {
                        result = R.string.snapshot_wallpaper_unavailable;
                    }
                    final int report = result;
                    main.post(() -> finish(report));
                });
                return;
            }
            try {
                Handler model = new Handler(LauncherModel.getWorkerLooper());
                if (!model.post(() -> {
                    try {
                        DesktopSnapshot snapshot = new DesktopStore(app).scan(request.sections).local;
                        ForkJoinPool.commonPool().execute(() -> {
                            int result;
                            try {
                                if (destination == null) {
                                    new LocalBackupShelf(app.getFilesDir()).save(request, snapshot);
                                } else {
                                    LocalBackupRequest.export(snapshot,
                                            () -> app.getContentResolver()
                                                    .openOutputStream(destination, "wt"),
                                            () -> app.getContentResolver()
                                                    .openInputStream(destination));
                                }
                                result = R.string.tool_saved;
                            } catch (java.nio.file.FileAlreadyExistsException duplicate) {
                                result = R.string.snapshot_device_duplicate;
                            } catch (Exception unavailable) {
                                result = R.string.tool_failed;
                            }
                            final int report = result;
                            main.post(() -> finish(report));
                        });
                    } catch (Exception unavailable) {
                        main.post(() -> finish(R.string.tool_failed));
                    }
                })) finish(R.string.tool_failed);
            } catch (RuntimeException unavailable) {
                finish(R.string.tool_failed);
            }
        }

        private void finish(int report) {
            if (outcome != null) return;
            outcome = report;
            if (owner != null) owner.completed(this, report);
        }
    }
}
