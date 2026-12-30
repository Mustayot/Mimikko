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
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.io.IOException;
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
    private final CheckBox notes;
    private final LinearLayout notesReview;
    private final TextView notesCounts;
    private final Button notesConfirm, notesCancel;
    private final ScrollView scroll;
    private boolean resumed;
    private ManagedBackupCreate notesJob;
    private boolean notesSecure;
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
                    && (pendingMask & DesktopSnapshot.WALLPAPER) == 0) {
                awaiting = new LocalBackupRequest(pendingName, pendingMask);
                awaitingCode = pendingCode;
            }
        }

        if (sections != 0 && !LocalBackupRequest.validManagedSections(sections)) sections = DesktopSnapshot.BOTH;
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
        notes = category(body, R.string.snapshot_notes, sections, DesktopSnapshot.NOTES);
        text(body, R.string.snapshot_new_file_hint);
        text(body, R.string.snapshot_new_wallpaper_hint);
        text(body, R.string.snapshot_new_notes_hint);

        status = text(body, R.string.snapshot_new_writing);
        status.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
        status.setVisibility(View.GONE);
        local = button(body, R.string.snapshot_save_device, this::saveLocal);
        choose = button(body, R.string.snapshot_new_destination, this::openDestination);
        cancel = button(body, android.R.string.cancel, () -> {
            if (!busy()) activity.finish();
        });

        wallpaper.setOnCheckedChangeListener((ignored, checked) -> refreshControls());
        notes.setOnCheckedChangeListener((ignored, checked) -> refreshControls());
        notesReview = new LinearLayout(activity);
        notesReview.setOrientation(LinearLayout.VERTICAL);
        notesCounts = text(notesReview, R.string.notes_backup_preview);
        text(notesReview, R.string.snapshot_new_notes_review);
        notesConfirm = button(notesReview, R.string.notes_backup_save_here, () -> {});
        notesCancel = button(notesReview, android.R.string.cancel, () -> {});
        notesReview.setVisibility(View.GONE);
        body.addView(notesReview);

        scroll = new ScrollView(activity) {
            @Override protected void onWindowVisibilityChanged(int visibility) {
                super.onWindowVisibilityChanged(visibility);
                if (visibility != View.VISIBLE) interruptNotes();
            }
        };
        scroll.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            @Override public void onViewAttachedToWindow(View view) {}
            @Override public void onViewDetachedFromWindow(View view) { interruptNotes(); }
        });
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
        return (home.isChecked() ? DesktopSnapshot.HOME : 0)
                | (settings.isChecked() ? DesktopSnapshot.SETTINGS : 0)
                | (wallpaper.isChecked() ? DesktopSnapshot.WALLPAPER : 0)
                | (notes.isChecked() ? DesktopSnapshot.NOTES : 0);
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
        if (!LocalBackupRequest.validManagedSections(sections)) {
            showStatus(R.string.snapshot_new_empty);
            return null;
        }
        return LocalBackupRequest.managed(draft, sections);
    }

    private void saveLocal() {
        LocalBackupRequest request = confirmedRequest();
        if (request == null) return;
        if ((request.sections & DesktopSnapshot.NOTES) != 0) prepareNotes(request);
        else write(new ExportJob(0, request), null);
    }

    private void openDestination() {
        LocalBackupRequest request = confirmedRequest();
        if (request == null || (request.sections & (DesktopSnapshot.WALLPAPER | DesktopSnapshot.NOTES)) != 0) return;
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
        return awaiting != null || copying != null || notesJob != null;
    }

    private void refreshControls() {
        boolean editing = !busy();
        name.setEnabled(editing);
        home.setEnabled(editing);
        settings.setEnabled(editing);
        wallpaper.setEnabled(editing);
        notes.setEnabled(editing);
        choose.setEnabled(editing && !wallpaper.isChecked() && !notes.isChecked());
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
        state.putBoolean(COPYING, copying != null || notesJob != null);
    }

    void start() {
        started = true;
        if (copying != null) copying.bind(this);
    }

    void stop() {
        interruptNotes();
        started = false;
        if (copying != null) copying.unbind(this);
    }

    ExportJob retain() {
        return copying;
    }

    void resume() { resumed = true; }
    void pause() { resumed = false; interruptNotes(); }
    void focusChanged(boolean focused) { if (!focused) interruptNotes(); }
    void close() {
        if (notesJob != null) {
            notesJob.retire();
            notesJob = null;
            clearNotesSecure();
        }
    }

    private boolean liveNotes() {
        return started && resumed && !activity.isFinishing() && !activity.isDestroyed()
                && activity.hasWindowFocus() && scroll.isAttachedToWindow() && scroll.isShown()
                && scroll.getWindowVisibility() == View.VISIBLE
                && activity.getWindow() != null && scroll.getRootView() == activity.getWindow().getDecorView();
    }

    private void secureNotes() {
        Window window = activity.getWindow();
        if (window != null && (window.getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE) == 0) {
            window.addFlags(WindowManager.LayoutParams.FLAG_SECURE);
            notesSecure = true;
        }
    }

    private void clearNotesSecure() {
        if (notesSecure && activity.getWindow() != null) {
            activity.getWindow().clearFlags(WindowManager.LayoutParams.FLAG_SECURE);
        }
        notesSecure = false;
    }

    private void prepareNotes(LocalBackupRequest request) {
        if (!liveNotes()) return;
        ManagedBackupCreate job = new ManagedBackupCreate(request);
        notesJob = job;
        secureNotes();
        refreshControls();
        showStatus(R.string.notes_backup_busy);
        notesReview.setVisibility(View.VISIBLE);
        notesCounts.setVisibility(View.GONE);
        notesConfirm.setEnabled(false);
        notesCancel.setEnabled(true);
        notesCancel.setOnClickListener(v -> { if (notesJob == job) cancelNotes(); });
        Context app = activity.getApplicationContext();
        int scope = request.sections & DesktopSnapshot.BOTH;
        Runnable scan = () -> {
            try {
                job.owner.check();
                DesktopSnapshot desktop = scope == 0 ? null : new DesktopStore(app).scan(scope).local;
                ForkJoinPool.commonPool().execute(() -> {
                    try {
                        job.owner.check();
                        DesktopSnapshot copy = desktop;
                        if ((request.sections & DesktopSnapshot.WALLPAPER) != 0) {
                            try {
                                DesktopSnapshot image = DesktopWallpaperBackup.capture(app);
                                copy = desktop == null ? image : DesktopSnapshot.combine(desktop, image);
                            } catch (IOException | RuntimeException unavailable) {
                                activity.runOnUiThread(() -> notesFailed(job, R.string.snapshot_wallpaper_unavailable));
                                return;
                            }
                        }
                        ManagedBackupCreate.Prepared prepared = job.prepare(app, copy);
                        activity.runOnUiThread(() -> showNotesReview(job, prepared));
                    } catch (Exception unavailable) {
                        activity.runOnUiThread(() -> notesFailed(job, R.string.snapshot_new_notes_unavailable));
                    }
                });
            } catch (Exception unavailable) {
                activity.runOnUiThread(() -> notesFailed(job, R.string.tool_failed));
            }
        };
        try {
            if (scope == 0) ForkJoinPool.commonPool().execute(scan);
            else if (!new Handler(LauncherModel.getWorkerLooper()).post(scan)) {
                notesFailed(job, R.string.tool_failed);
            }
        } catch (RuntimeException unavailable) {
            notesFailed(job, R.string.tool_failed);
        }
    }

    private void showNotesReview(ManagedBackupCreate job, ManagedBackupCreate.Prepared prepared) {
        if (notesJob != job) return;
        if (!liveNotes() || !job.reviewed(prepared)) {
            interruptNotes();
            return;
        }
        status.setVisibility(View.GONE);
        notesCounts.setText(activity.getString(R.string.notes_backup_counts,
                prepared.folders(), prepared.memos(), prepared.checklists()));
        notesCounts.setVisibility(View.VISIBLE);
        notesConfirm.setOnClickListener(v -> confirmNotes(job));
        notesConfirm.setEnabled(true);
        notesConfirm.requestFocus();
        notesReview.post(() -> {
            if (notesJob == job && job.step() == ManagedBackupCreate.Step.REVIEW) {
                scroll.smoothScrollTo(0, notesReview.getTop());
            }
        });
    }

    private void confirmNotes(ManagedBackupCreate job) {
        if (notesJob != job || !liveNotes()) return;
        ManagedBackupCreate.Commit commit = job.authorize();
        if (commit == null) return;
        notesConfirm.setEnabled(false);
        notesCancel.setEnabled(false);
        showStatus(R.string.snapshot_new_writing);
        Context app = activity.getApplicationContext();
        ForkJoinPool.commonPool().execute(() -> {
            int outcome;
            try {
                commit.save(new ManagedBackupShelf(app.getFilesDir(), app.getNoBackupFilesDir()));
                outcome = R.string.tool_saved;
            } catch (java.nio.file.FileAlreadyExistsException duplicate) {
                outcome = R.string.snapshot_device_duplicate;
            } catch (Exception unavailable) {
                outcome = R.string.snapshot_new_notes_unavailable;
            }
            final int result = outcome;
            activity.runOnUiThread(() -> notesCompleted(job, result));
        });
    }

    private void notesFailed(ManagedBackupCreate job, int result) {
        if (notesJob != job) return;
        finishNotes(job);
        showStatus(result);
    }

    private void notesCompleted(ManagedBackupCreate job, int result) {
        if (notesJob != job || activity.isFinishing() || activity.isDestroyed()) return;
        boolean visible = liveNotes();
        finishNotes(job);
        if (result == R.string.tool_saved && visible) {
            Toast.makeText(activity.getApplicationContext(), result, Toast.LENGTH_LONG).show();
            activity.finish();
        } else {
            showStatus(result);
        }
    }

    private void cancelNotes() {
        ManagedBackupCreate job = notesJob;
        if (job == null || job.step() == ManagedBackupCreate.Step.SAVING) return;
        finishNotes(job);
        status.setVisibility(View.GONE);
    }

    boolean backNotes() {
        if (notesJob == null) return false;
        cancelNotes();
        return true;
    }

    private void interruptNotes() {
        ManagedBackupCreate job = notesJob;
        if (job == null) return;
        // A claimed atomic move may finish; keep its same-Activity receipt until completion.
        if (job.step() == ManagedBackupCreate.Step.SAVING) {
            job.owner.retire();
            return;
        }
        finishNotes(job);
        showStatus(R.string.notes_backup_interrupted);
    }

    private void finishNotes(ManagedBackupCreate job) {
        job.retire();
        notesJob = null;
        notesReview.setVisibility(View.GONE);
        notesConfirm.setOnClickListener(null);
        notesCancel.setOnClickListener(null);
        clearNotesSecure();
        refreshControls();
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
            boolean picture = (request.sections & DesktopSnapshot.WALLPAPER) != 0;
            int desktop = request.sections & DesktopSnapshot.BOTH;
            if ((request.sections & DesktopSnapshot.NOTES) != 0 || picture && destination != null) {
                finish(R.string.tool_failed);
                return;
            }
            if (desktop == 0) {
                save(app, destination, null, picture, main);
                return;
            }
            try {
                Handler model = new Handler(LauncherModel.getWorkerLooper());
                if (!model.post(() -> {
                    try {
                        save(app, destination, new DesktopStore(app).scan(desktop).local, picture, main);
                    } catch (Exception unavailable) {
                        main.post(() -> finish(R.string.tool_failed));
                    }
                })) finish(R.string.tool_failed);
            } catch (RuntimeException unavailable) {
                finish(R.string.tool_failed);
            }
        }

        private void save(Context app, Uri destination, DesktopSnapshot desktop, boolean picture,
                Handler main) {
            ForkJoinPool.commonPool().execute(() -> {
                DesktopSnapshot copy = desktop;
                if (picture) {
                    try {
                        DesktopSnapshot image = DesktopWallpaperBackup.capture(app);
                        copy = desktop == null ? image : DesktopSnapshot.combine(desktop, image);
                    } catch (Exception unavailable) {
                        main.post(() -> finish(R.string.snapshot_wallpaper_unavailable));
                        return;
                    }
                }
                int result;
                try {
                    if (destination == null) {
                        new LocalBackupShelf(app.getFilesDir()).saveWithNotesNameFence(app.getNoBackupFilesDir(), request, copy);
                    } else {
                        LocalBackupRequest.export(copy,
                                () -> app.getContentResolver().openOutputStream(destination, "wt"),
                                () -> app.getContentResolver().openInputStream(destination));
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
        }

        private void finish(int report) {
            if (outcome != null) return;
            outcome = report;
            if (owner != null) owner.completed(this, report);
        }
    }
}
