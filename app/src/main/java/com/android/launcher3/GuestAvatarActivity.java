package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.KeyguardManager;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import org.mimikko.launcher.GuestAvatarDisplay;
import org.mimikko.launcher.GuestAvatarStore;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.Collections;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;

/** M213's avatar-photo/crop journey, with an explicit guest-only commit instead of upload. */
public final class GuestAvatarActivity extends Activity {
    private static final String INCOMPLETE = "guest_avatar_incomplete";
    private static final AtomicInteger NEXT_PICK = new AtomicInteger(0x7200);
    private static final ThreadPoolExecutor STORAGE = new ThreadPoolExecutor(1, 1, 20,
            TimeUnit.SECONDS, new ArrayBlockingQueue<>(2));

    static { STORAGE.allowCoreThreadTimeOut(true); }

    private enum Step { PICK, CAPTURE, REVIEW, CROP, PREVIEW, WRITE }

    private static final class Draft {
        final int request;
        final long expected;
        Step step;
        Uri awaitingReview;
        Draft(int request, long expected, Step step) {
            this.request = request;
            this.expected = expected;
            this.step = step;
        }
    }

    private final Handler main = new Handler(Looper.getMainLooper());
    private GuestAvatarStore files;
    private GuestAvatarStore.Snapshot stored;
    private TextView notice;
    private Button choose, takePhoto, remove;
    private final OwnedStillCapture capture = new OwnedStillCapture(this, this::captureForeground);
    private Draft draft;
    private PhotoReviewDialog review;
    private AlertDialog crop, confirmation;
    private AvatarWrite writing;
    private boolean readPending, returnOnResume;
    private volatile boolean resumed, retired;

    public static void open(Activity owner) {
        owner.startActivity(new Intent(owner, GuestAvatarActivity.class)
                .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP));
    }

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        capture.reapAbandoned();
        files = new GuestAvatarStore(getNoBackupFilesDir().toPath());
        setTitle(R.string.guest_avatar_title);
        LinearLayout page = new LinearLayout(this);
        page.setOrientation(LinearLayout.VERTICAL);
        page.setPadding(dp(16), dp(12), dp(16), dp(16));
        button(page, R.string.guest_avatar_back, this::onBackPressed);
        text(page, R.string.guest_avatar_title, 24);
        text(page, R.string.guest_avatar_scope, 14);
        ImageView picture = new ImageView(this);
        picture.setScaleType(ImageView.ScaleType.FIT_CENTER);
        picture.setImageResource(R.drawable.mine_default_avatar);
        picture.setContentDescription(getString(R.string.guest_avatar_current));
        page.addView(picture, -1, dp(120));
        GuestAvatarDisplay.observe(picture, R.drawable.mine_default_avatar);
        choose = button(page, R.string.guest_avatar_choose, this::choose);
        takePhoto = button(page, R.string.photo_capture, this::takePhoto);
        remove = button(page, R.string.guest_avatar_clear, this::clear);
        notice = text(page, saved != null && saved.getBoolean(INCOMPLETE)
                ? R.string.guest_avatar_interrupted : R.string.guest_avatar_loading, 14);
        notice.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
        ScrollView scroll = new ScrollView(this);
        scroll.addView(page);
        setContentView(scroll);
        load(saved != null && saved.getBoolean(INCOMPLETE)
                ? R.string.guest_avatar_interrupted : R.string.guest_avatar_idle);
    }

    @Override protected void onResume() {
        super.onResume();
        resumed = true;
        if (returnOnResume) { finish(); return; }
        openAwaitingReview();
        prepareCapture();
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (focused) {
            openAwaitingReview();
            prepareCapture();
        } else if (capture.cancelDecode()) closeDraft(R.string.guest_avatar_interrupted);
    }

    @Override protected void onPause() {
        resumed = false;
        if (writing != null) {
            writing.revoke(); // Keep the receipt owner, but never resume the effect.
        } else if (capture.cancelDecode()) {
            closeDraft(R.string.guest_avatar_interrupted);
        } else if (draft != null && draft.step != Step.PICK && draft.step != Step.CAPTURE
                && !(draft.step == Step.REVIEW && draft.awaitingReview != null)) {
            closeDraft(R.string.guest_avatar_interrupted);
        }
        super.onPause();
    }

    @Override protected void onSaveInstanceState(Bundle saved) {
        super.onSaveInstanceState(saved);
        // No URI, pixel bytes, selection identity or pending permission crosses recreation.
        saved.putBoolean(INCOMPLETE, draft != null);
    }

    @Override public void onBackPressed() {
        retire();
        finish();
    }

    @Override protected void onDestroy() {
        retire();
        super.onDestroy();
    }

    private boolean alive() { return !retired && !isFinishing() && !isDestroyed(); }
    private boolean owns(Draft owner, Step step) {
        return alive() && resumed && owner != null && draft == owner && owner.step == step;
    }

    private int dp(int v) { return Math.round(v * getResources().getDisplayMetrics().density); }

    private TextView text(LinearLayout group, int resource, int size) {
        TextView view = new TextView(this);
        view.setText(resource);
        view.setTextSize(size);
        group.addView(view);
        return view;
    }

    private Button button(LinearLayout group, int resource, Runnable action) {
        Button control = new Button(this);
        control.setAllCaps(false);
        control.setText(resource);
        control.setOnClickListener(v -> {
            if (alive() && v.hasWindowFocus()) action.run();
        });
        group.addView(control);
        return control;
    }

    private void controls() {
        choose.setEnabled(stored != null && !readPending && draft == null && !returnOnResume);
        takePhoto.setEnabled(choose.isEnabled());
        remove.setEnabled(choose.isEnabled() && stored.hasImage());
    }

    private void load(int readyMessage) {
        readPending = true;
        controls();
        try {
            STORAGE.execute(() -> {
                GuestAvatarStore.Snapshot snapshot = null;
                try { snapshot = files.read(); }
                catch (IOException | RuntimeException invalid) { }
                GuestAvatarStore.Snapshot result = snapshot;
                runOnUiThread(() -> {
                    if (!alive()) return;
                    readPending = false;
                    stored = result;
                    notice.setText(stored == null ? R.string.guest_avatar_store_error : readyMessage);
                    controls();
                });
            });
        } catch (RuntimeException unavailable) {
            readPending = false;
            notice.setText(R.string.guest_avatar_store_error);
            controls();
        }
    }

    private boolean canStart() {
        return alive() && resumed && !readPending && !returnOnResume && draft == null && stored != null;
    }

    private boolean unlocked() {
        KeyguardManager lock = getSystemService(KeyguardManager.class);
        return lock != null && !lock.isKeyguardLocked() && !lock.isDeviceLocked();
    }

    private void choose() {
        if (!canStart() || !unlocked()) return;
        int request = NEXT_PICK.getAndIncrement();
        if (request < 0x7200 || request >= 0x8000) {
            notice.setText(R.string.guest_avatar_picker_error);
            return;
        }
        draft = new Draft(request, stored.generation, Step.PICK);
        controls();
        try {
            startActivityForResult(GuestAvatarSelection.pick(), request);
        } catch (RuntimeException unavailable) {
            closeDraft(R.string.guest_avatar_picker_error);
        }
    }

    private boolean captureForeground() {
        return alive() && resumed && hasWindowFocus();
    }

    private void prepareCapture() {
        capture.deliver();
        if (captureForeground() && draft != null && draft.step == Step.CAPTURE && !capture.pending())
            closeDraft(R.string.guest_avatar_interrupted);
    }

    private void takePhoto() {
        if (!canStart() || !captureForeground() || !unlocked()) return;
        Draft owner = new Draft(0, stored.generation, Step.CAPTURE);
        draft = owner;
        controls();
        if (!capture.begin(bitmap -> {
            if (!owns(owner, Step.CAPTURE) || !captureForeground() || !unlocked()) {
                if (bitmap != null) bitmap.recycle();
                return;
            }
            if (bitmap == null) closeDraft(R.string.guest_avatar_picker_error);
            else openCrop(owner, bitmap);
        })) closeDraft(R.string.guest_avatar_picker_error);
    }

    @Override protected void onActivityResult(int request, int result, Intent receipt) {
        super.onActivityResult(request, result, receipt);
        if (capture.receive(request, result)) return;
        Draft owner = draft;
        if (!alive() || owner == null || owner.step != Step.PICK || owner.request != request) return;
        if (result != RESULT_OK) { closeDraft(R.string.guest_avatar_idle); return; }
        Uri chosen;
        try { chosen = GuestAvatarSelection.read(receipt, getPackageName()); }
        catch (RuntimeException malformed) { chosen = null; }
        if (chosen == null) { closeDraft(R.string.guest_avatar_picker_error); return; }
        owner.step = Step.REVIEW;
        owner.awaitingReview = chosen;
        openAwaitingReview(); // Some Android versions deliver the picker result before onResume.
    }

    private void openAwaitingReview() {
        Draft owner = draft;
        if (!owns(owner, Step.REVIEW) || !hasWindowFocus() || owner.awaitingReview == null || !unlocked()) return;
        Uri chosen = owner.awaitingReview;
        owner.awaitingReview = null;
        try {
            PhotoReviewDialog next = new PhotoReviewDialog(this, Collections.singletonList(chosen),
                    (source, bitmap) -> {
                        if (owns(owner, Step.REVIEW) && chosen.equals(source)) openCrop(owner, bitmap);
                    }, closed -> {
                        if (review == closed) review = null;
                        // The maintained review closes immediately before delivering its positive result.
                        main.post(() -> {
                            if (owns(owner, Step.REVIEW)) closeDraft(R.string.guest_avatar_idle);
                        });
                    });
            review = next;
            next.show();
        } catch (RuntimeException unavailable) {
            closeDraft(R.string.guest_avatar_picker_error);
        }
    }

    private void openCrop(Draft owner, Bitmap bitmap) {
        owner.step = Step.CROP;
        try {
            crop = SquareCropView.open(this, bitmap, cropped -> {
                if (!owns(owner, Step.CROP) || crop == null || crop.getWindow() == null
                        || !crop.getWindow().getDecorView().hasWindowFocus()) return;
                owner.step = Step.PREVIEW;
                main.post(() -> {
                    if (owns(owner, Step.PREVIEW)) present(owner, cropped);
                });
            }, dismissed -> {
                if (crop == dismissed) crop = null;
                if (owns(owner, Step.CROP)) closeDraft(R.string.guest_avatar_idle);
            });
        } catch (RuntimeException unavailable) {
            closeDraft(R.string.guest_avatar_picker_error);
        }
    }

    private void clear() {
        if (!canStart() || !unlocked() || !stored.hasImage()) return;
        Draft owner = new Draft(0, stored.generation, Step.PREVIEW);
        draft = owner;
        controls();
        present(owner, null);
    }

    private void present(Draft owner, Bitmap cropped) {
        AlertDialog.Builder builder = new AlertDialog.Builder(this)
                .setTitle(cropped == null ? R.string.guest_avatar_clear : R.string.guest_avatar_confirm);
        if (cropped == null) {
            builder.setMessage(R.string.guest_avatar_clear_prompt);
        } else {
            ImageView preview = new ImageView(this);
            preview.setImageBitmap(cropped);
            preview.setScaleType(ImageView.ScaleType.FIT_CENTER);
            preview.setContentDescription(getString(R.string.guest_avatar_preview));
            LinearLayout content = new LinearLayout(this);
            content.setOrientation(LinearLayout.VERTICAL);
            content.addView(preview, -1, dp(200));
            text(content, R.string.guest_avatar_scope, 14);
            builder.setView(content);
        }
        AlertDialog choice = builder.setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(cropped == null ? R.string.guest_avatar_clear : R.string.guest_avatar_save,
                        null).create();
        confirmation = choice;
        choice.setOnDismissListener(d -> {
            if (confirmation == choice) confirmation = null;
            if (owns(owner, Step.PREVIEW)) closeDraft(R.string.guest_avatar_idle);
        });
        try {
            choice.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
            choice.show();
            choice.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> {
                if (owns(owner, Step.PREVIEW) && confirmation == choice && choice.isShowing()
                        && v.hasWindowFocus()) write(owner, choice, cropped);
            });
        } catch (RuntimeException unavailable) {
            closeDraft(R.string.guest_avatar_picker_error);
        }
    }

    private void write(Draft owner, AlertDialog choice, Bitmap cropped) {
        Window window = choice.getWindow();
        View focusOwner = window == null ? null : window.getDecorView();
        if (focusOwner == null || !focusOwner.hasWindowFocus() || !focusOwner.isAttachedToWindow()) {
            closeDraft(R.string.guest_avatar_interrupted);
            return;
        }
        AvatarWrite lease = new AvatarWrite(focusOwner);
        owner.step = Step.WRITE;
        writing = lease;
        choice.setCancelable(false);
        choice.getButton(AlertDialog.BUTTON_NEGATIVE).setEnabled(false);
        choice.getButton(AlertDialog.BUTTON_POSITIVE).setEnabled(false);
        try {
            lease.watch();
            STORAGE.execute(() -> {
                int error = 0;
                try {
                    lease.check();
                    if (cropped == null) files.clear(owner.expected, lease);
                    else files.replace(owner.expected, png(cropped), lease);
                } catch (GuestAvatarStore.Stale stale) {
                    error = R.string.guest_avatar_stale;
                } catch (GuestAvatarStore.Interrupted interrupted) {
                    error = R.string.guest_avatar_interrupted;
                } catch (IOException | RuntimeException unavailable) {
                    error = R.string.guest_avatar_store_error;
                }
                int result = error;
                runOnUiThread(() -> completed(owner, lease, result));
            });
        } catch (RuntimeException unavailable) {
            completed(owner, lease, R.string.guest_avatar_store_error);
        }
    }

    private static byte[] png(Bitmap bitmap) throws IOException {
        if (bitmap.getWidth() < 1 || bitmap.getWidth() > GuestAvatarStore.SIZE
                || bitmap.getWidth() != bitmap.getHeight()) throw new IOException();
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        if (!bitmap.compress(Bitmap.CompressFormat.PNG, 100, bytes)) throw new IOException();
        return bytes.toByteArray();
    }

    private void completed(Draft owner, AvatarWrite lease, int result) {
        if (!alive() || writing != lease || draft != owner) return;
        lease.unwatch();
        writing = null;
        if (result == 0) {
            returnOnResume = true;
            closeDraft(R.string.guest_avatar_saved);
            if (resumed) finish();
        } else {
            closeDraft(result);
            if (result == R.string.guest_avatar_stale) {
                // A competing selection stays authoritative. Reload before offering a new decision.
                load(R.string.guest_avatar_stale);
            }
        }
    }

    private void closeDraft(int message) {
        capture.close();
        draft = null;
        PhotoReviewDialog oldReview = review;
        review = null;
        if (oldReview != null) oldReview.close();
        AlertDialog oldCrop = crop, oldConfirmation = confirmation;
        crop = null;
        confirmation = null;
        if (oldCrop != null) oldCrop.dismiss();
        if (oldConfirmation != null) oldConfirmation.dismiss();
        if (notice != null) notice.setText(message);
        if (choose != null) controls();
    }

    private void retire() {
        retired = true;
        AvatarWrite active = writing;
        writing = null;
        if (active != null) {
            active.revoke();
            active.unwatch();
        }
        closeDraft(R.string.guest_avatar_interrupted);
    }

    private final class AvatarWrite implements GuestAvatarStore.Fence {
        private final View focusOwner;
        private volatile boolean revoked;
        private ViewTreeObserver observer;
        private final ViewTreeObserver.OnWindowFocusChangeListener focus = focused -> {
            if (!focused) revoke();
        };
        private final View.OnAttachStateChangeListener attachment = new View.OnAttachStateChangeListener() {
            @Override public void onViewAttachedToWindow(View v) { }
            @Override public void onViewDetachedFromWindow(View v) { revoke(); }
        };

        AvatarWrite(View focusOwner) { this.focusOwner = focusOwner; }

        void watch() {
            observer = focusOwner.getViewTreeObserver();
            if (!observer.isAlive()) throw new IllegalStateException();
            observer.addOnWindowFocusChangeListener(focus);
            focusOwner.addOnAttachStateChangeListener(attachment);
            if (!focusOwner.isAttachedToWindow() || !focusOwner.hasWindowFocus()) revoke();
        }

        void unwatch() {
            if (observer != null) {
                if (observer.isAlive()) observer.removeOnWindowFocusChangeListener(focus);
                focusOwner.removeOnAttachStateChangeListener(attachment);
                observer = null;
            }
        }

        void revoke() { revoked = true; }

        @Override public void check() throws IOException {
            if (revoked || !resumed || retired) throw new GuestAvatarStore.Interrupted();
            if (!unlocked() || revoked || !resumed || retired) {
                throw new GuestAvatarStore.Interrupted();
            }
        }
    }
}
