package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.app.KeyguardManager;
import android.content.ActivityNotFoundException;
import android.content.ClipData;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.AssetFileDescriptor;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.CancellationSignal;
import android.text.Editable;
import android.text.InputFilter;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.view.WindowManager;
import android.view.inputmethod.EditorInfo;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import android.window.OnBackInvokedDispatcher;

import java.io.FilterInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.HashSet;
import java.util.UUID;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicInteger;

/** Local-only M207 draft. The M211-style preview never navigates out of this private owner. */
public final class FeedbackDraftActivity extends Activity {
    private PrivatePageSkin pageSkin;
    private static final int FIRST_PICK = 0x6200;
    private static final int LAST_PICK = 0x7fff;
    private static final AtomicInteger NEXT_PICK = new AtomicInteger(FIRST_PICK);
    private static final int PHOTO_LIMIT = 5; // Keep the original add-footer slot inside six cells.
    private static final int PREVIEW_EDGE = 768;
    private static final Object INVALID = new Object();
    private static final Executor READS = Executors.newSingleThreadExecutor();
    private static final int[] TYPES = {R.string.feedback_bug, R.string.feedback_suggestion,
            R.string.feedback_thought};

    private final Map<Uri, Bitmap> photos = new LinkedHashMap<>();
    private final Map<Uri, Long> videoDurations = new LinkedHashMap<>();
    // Non-content identities only, for already decoded private stills. Never resolved as URIs.
    private final Set<Uri> capturedMedia = new HashSet<>();
    private Uri offeredCapture;
    private final OwnedStillCapture capture = new OwnedStillCapture(this, this::captureForeground);
    private Button takePhoto, takeVideo;
    private FeedbackMediaReview mediaReview;
    private Dialog inspection;
    private SharedPreferences prefs;
    private FeedbackDraftStore.Visit opened;
    private FeedbackDraftStore.Result checkpointResult;
    private boolean checkpointSuppressed;
    private int type, module;
    private String[] modules;
    private EditText text;
    private ViewParent editorGestureParent;
    private TextView counter;
    private Button moduleChoice, manage, leave;
    private LinearLayout attachments;
    private Dialog dialog;
    private boolean resumed, managing;
    private int pickRequest, pickCapacity;
    private List<Uri> pendingPhotos;
    private PhotoRead read;

    /** Moves an unpublished batch exactly once between decoder, cancel and UI. */
    private static final class PhotoRead {
        final Map<Uri, Long> videos = new LinkedHashMap<>();
        final CancellationSignal signal = new CancellationSignal();
        private Map<Uri, Bitmap> offered;

        synchronized boolean stage(Map<Uri, Bitmap> decoded) {
            if (signal.isCanceled()) return false;
            offered = decoded;
            return true;
        }

        synchronized Map<Uri, Bitmap> take() {
            Map<Uri, Bitmap> decoded = offered;
            offered = null;
            return decoded;
        }

        void cancel() {
            try {
                signal.cancel();
            } finally {
                Map<Uri, Bitmap> decoded = take();
                if (decoded != null) discardPhotos(decoded);
            }
        }
    }

    public static void open(Activity owner) {
        owner.startActivity(new Intent(owner, FeedbackDraftActivity.class)
                .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP));
    }

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        capture.reapAbandoned();
        prefs = getSharedPreferences(FeedbackDraftStore.FILE, MODE_PRIVATE);
        // Draft text stays in private preferences, not the framework's saved-state bundle.
        opened = FeedbackDraftStore.read(prefs);
        FeedbackDraft initial = opened.draft();
        modules = getResources().getStringArray(R.array.feedback_modules);
        if (modules.length != FeedbackDraft.MODULE_COUNT) throw new IllegalStateException();
        type = initial.type;
        module = initial.module;

        LinearLayout shell = column();
        shell.setSaveFromParentEnabled(false); // Restore only the current private draft.
        shell.setFitsSystemWindows(true);
        LinearLayout toolbar = new LinearLayout(this);
        toolbar.setGravity(Gravity.CENTER_VERTICAL);
        button(toolbar, R.string.launcher_about_back, this::backFromDraft);
        label(toolbar, R.string.feedback_title, 19).setLayoutParams(
                new LinearLayout.LayoutParams(0, -2, 1));
        shell.addView(toolbar, new LinearLayout.LayoutParams(-1, -2));
        ScrollView scroll = new ScrollView(this);
        LinearLayout body = column();
        int inset = dp(16);
        body.setPadding(inset, dp(6), inset, dp(20));
        scroll.addView(body);
        shell.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));
        setContentView(shell);
        label(body, R.string.feedback_local_only, 14);
        TextView kindHeading = label(body, R.string.feedback_kind, 15);
        FeedbackCategoryRow categories = new FeedbackCategoryRow(this);
        categories.setSaveEnabled(false);
        RadioButton[] categoryControls = new RadioButton[TYPES.length];
        for (int i = 0; i < TYPES.length; i++) {
            int index = i;
            RadioButton row = new RadioButton(this);
            categoryControls[i] = row;
            row.setId(View.generateViewId());
            row.setText(TYPES[i]);
            row.setMinimumHeight(dp(48));
            categories.addView(row);
            if (i == type) categories.check(row.getId());
            row.setOnClickListener(v -> {
                type = index;
                moduleLabel();
            });
        }
        body.addView(categories);
        TextView contentHeading = label(body, R.string.feedback_content, 15);
        text = new EditText(this);
        text.setSaveEnabled(false);
        text.setHint(R.string.feedback_hint);
        text.setInputType(android.text.InputType.TYPE_CLASS_TEXT
                | android.text.InputType.TYPE_TEXT_FLAG_MULTI_LINE);
        text.setImeOptions(EditorInfo.IME_FLAG_NO_PERSONALIZED_LEARNING | EditorInfo.IME_ACTION_DONE);
        text.setImportantForAutofill(View.IMPORTANT_FOR_AUTOFILL_NO);
        text.setGravity(Gravity.TOP | Gravity.START);
        text.setFilters(new InputFilter[]{(source, start, end, dest, dstart, dend) -> {
            if (start == end) return null; // A deletion must always be possible.
            int stop = FeedbackDraft.allowance(source, start, end,
                    FeedbackDraft.LIMIT - (dest.length() - (dend - dstart)));
            return stop == end ? null : source.subSequence(start, stop);
        }});
        text.setText(initial.text);
        // M207 aj: the multiline field scrolls within its own 140 dp viewport.
        body.addView(text, new LinearLayout.LayoutParams(-1, dp(140)));
        text.setOnTouchListener(this::ownEditorTouch);
        counter = label(body, R.string.feedback_counter, 13);
        counter.setGravity(Gravity.END);
        text.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence s, int start, int before, int count) {
                updateCounter();
            }
            @Override public void afterTextChanged(Editable value) {}
        });
        updateCounter();
        TextView attachmentsHeading = label(body, R.string.feedback_attachments, 15);
        label(body, R.string.feedback_temporary, 13);
        attachments = column();
        body.addView(attachments);
        takePhoto = button(body, R.string.photo_capture, this::takePhoto);
        takeVideo = button(body, R.string.feedback_capture_video, this::takeVideo);
        manage = button(body, R.string.feedback_manage, this::toggleManagement);
        displayPhotos();
        moduleChoice = button(body, R.string.feedback_module, this::chooseModule);
        moduleLabel();
        button(body, R.string.feedback_discard, this::confirmDiscard);
        // M207 aj keeps the commit below the scroller. This build retains only a local draft.
        LinearLayout footer = column();
        Button keep = button(footer, R.string.feedback_keep, () -> {
            if (canShow() && hasWindowFocus()) finishDraft(false);
        });
        shell.addView(footer, new LinearLayout.LayoutParams(-1, -2));
        leave = button(body, R.string.feedback_leave, this::returnToMine);
        leave.setVisibility(View.GONE);
        pageSkin = PrivatePageSkin.feedback(this, shell, toolbar,
                new TextView[]{kindHeading, contentHeading, attachmentsHeading}, categoryControls, keep);
        if (Build.VERSION.SDK_INT >= 33) {
            getOnBackInvokedDispatcher().registerOnBackInvokedCallback(
                    OnBackInvokedDispatcher.PRIORITY_DEFAULT, this::backFromDraft);
        }
    }

    private LinearLayout column() {
        LinearLayout body = new LinearLayout(this);
        body.setOrientation(LinearLayout.VERTICAL);
        return body;
    }

    private Button button(LinearLayout body, int name, Runnable action) {
        Button row = new Button(this);
        row.setAllCaps(false);
        row.setMinHeight(dp(48));
        row.setText(name);
        row.setOnClickListener(v -> action.run());
        body.addView(row);
        return row;
    }

    private TextView label(LinearLayout body, int name, int size) {
        TextView row = new TextView(this);
        row.setTextSize(size);
        row.setText(name);
        body.addView(row);
        return row;
    }

    private int dp(int size) {
        return Math.round(size * getResources().getDisplayMetrics().density);
    }

    private boolean alive() {
        return resumed && !isFinishing() && !isDestroyed();
    }

    private boolean ownEditorTouch(View field, MotionEvent event) {
        switch (event.getActionMasked()) {
            case MotionEvent.ACTION_DOWN:
                releaseEditorGesture();
                if (field == text && alive() && field.isAttachedToWindow() && field.hasWindowFocus()
                        && (text.canScrollVertically(-1) || text.canScrollVertically(1))) {
                    editorGestureParent = field.getParent();
                    if (editorGestureParent != null) {
                        editorGestureParent.requestDisallowInterceptTouchEvent(true);
                    }
                }
                break;
            case MotionEvent.ACTION_UP:
            case MotionEvent.ACTION_CANCEL:
                releaseEditorGesture();
                break;
            default:
                break;
        }
        // Observe only: EditText still places the caret, selects text and scrolls.
        return false;
    }

    private void releaseEditorGesture() {
        ViewParent parent = editorGestureParent;
        editorGestureParent = null;
        if (parent != null) parent.requestDisallowInterceptTouchEvent(false);
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (!focused) releaseEditorGesture();
        else if (attachments != null && alive()) {
            capture.deliver();
            displayPhotos();
        }
        if (!focused && capture.cancelDecode() && attachments != null && alive()) displayPhotos();
    }

    @Override protected void onResume() {
        super.onResume();
        resumed = true;
        pageSkin.resume();
        preparePhotos();
        capture.deliver();
        displayPhotos();
        if (checkpointResult != null) {
            reportDraftError(checkpointResult);
            checkpointResult = null;
        }
    }

    @Override protected void onPause() {
        resumed = false;
        pageSkin.pause();
        releaseEditorGesture();
        stopRead();
        capture.cancelDecode();
        if (mediaReview != null) mediaReview.window.dismiss();
        if (inspection != null && inspection.isShowing()) inspection.dismiss();
        super.onPause();
    }

    @Override protected void onStop() {
        super.onStop();
        // The original saves an unsent draft on destruction; checkpoint before Android may
        // reclaim a stopped screen without calling onDestroy. The draft stays text-only.
        checkpointDraft();
    }

    private void checkpointDraft() {
        if (checkpointSuppressed || isFinishing() || isDestroyed() || opened == null) return;
        checkpointResult = FeedbackDraftStore.commit(prefs, opened, draft());
        if (checkpointResult == FeedbackDraftStore.Result.UNCERTAIN) checkpointSuppressed = true;
    }

    @Override protected void onDestroy() {
        if (pageSkin != null) pageSkin.close();
        releaseEditorGesture();
        pickRequest = pickCapacity = 0;
        pendingPhotos = null;
        capture.close();
        stopRead();
        if (dialog != null) dialog.dismiss();
        dialog = null;
        photos.clear();
        videoDurations.clear();
        capturedMedia.clear();
        offeredCapture = null;
        super.onDestroy();
    }

    private FeedbackDraft draft() {
        return new FeedbackDraft(type, module, text.getText().toString());
    }

    private void updateCounter() {
        counter.setText(getString(R.string.feedback_counter, FeedbackDraft.LIMIT - text.length()));
    }

    @Override public void onBackPressed() {
        backFromDraft();
    }

    private void backFromDraft() {
        if (managing) toggleManagement();
        else finishDraft(false);
    }

    private void finishDraft(boolean discard) {
        if (!alive()) return;
        // Never implicitly save the edit a user asked to discard, even if that write failed.
        if (discard) checkpointSuppressed = true;
        FeedbackDraftStore.Result result = FeedbackDraftStore.commit(prefs, opened, discard ? null : draft());
        if (result == FeedbackDraftStore.Result.UNCERTAIN) checkpointSuppressed = true;
        if (result == FeedbackDraftStore.Result.SAVED || result == FeedbackDraftStore.Result.UNCHANGED) {
            returnToMine();
        } else {
            reportDraftError(result);
        }
    }

    private void reportDraftError(FeedbackDraftStore.Result result) {
        switch (result) {
            case SAVED:
            case UNCHANGED:
                return;
            case STALE: message(R.string.feedback_stale); break;
            case FAILED: message(R.string.feedback_save_failed); break;
            case UNCERTAIN: message(R.string.feedback_save_uncertain); break;
        }
        // The user must be able to leave without overwriting a newer or uncertain draft.
        leave.setVisibility(View.VISIBLE);
    }

    private void returnToMine() {
        if (!alive()) return;
        stopRead();
        capture.close();
        finish();
    }

    private void confirmDiscard() {
        if (!canShow()) return;
        show(new AlertDialog.Builder(this).setMessage(R.string.feedback_discard_confirm)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.feedback_discard, (d, i) -> finishDraft(true)).create());
    }

    private void moduleLabel() {
        moduleChoice.setVisibility(type == FeedbackDraft.THOUGHT ? View.GONE : View.VISIBLE);
        moduleChoice.setText(module < 0 ? getString(R.string.feedback_module)
                : getString(R.string.feedback_module_chosen, modules[module]));
    }

    private void chooseModule() {
        if (!canShow() || !draft().moduleVisible()) return;
        show(new AlertDialog.Builder(this).setTitle(R.string.feedback_module)
                .setSingleChoiceItems(modules, module, (d, i) -> {
                    if (!alive() || dialog != d || !dialog.isShowing() || !draft().moduleVisible()
                            || i < 0 || i >= modules.length) return;
                    module = i;
                    moduleLabel();
                    d.dismiss();
                })
                .setNegativeButton(android.R.string.cancel, null)
                .create());
    }

    private void pick() {
        int remaining = PHOTO_LIMIT - photos.size();
        if (!canShow() || capture.pending() || pickRequest != 0 || read != null || pendingPhotos != null || remaining <= 0) return;
        int request = NEXT_PICK.getAndIncrement();
        if (request < FIRST_PICK || request > LAST_PICK) {
            message(R.string.feedback_pick_unavailable);
            return;
        }
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT).setType("*/*")
                .putExtra(Intent.EXTRA_MIME_TYPES, new String[]{"image/*", "video/*"})
                .addCategory(Intent.CATEGORY_OPENABLE).putExtra(Intent.EXTRA_LOCAL_ONLY, true)
                .putExtra(Intent.EXTRA_ALLOW_MULTIPLE, remaining > 1);
        pickRequest = request;
        pickCapacity = remaining;
        try {
            startActivityForResult(intent, request);
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            pickRequest = pickCapacity = 0;
            message(R.string.feedback_pick_unavailable);
        }
        displayPhotos();
    }

    private boolean captureForeground() {
        return canShow() && hasWindowFocus();
    }

    private boolean captureUnlocked() {
        KeyguardManager lock = getSystemService(KeyguardManager.class);
        return lock != null && !lock.isKeyguardLocked() && !lock.isDeviceLocked();
    }

    private void takePhoto() {
        if (!captureForeground() || pickRequest != 0 || read != null || pendingPhotos != null
                || capture.pending() || photos.size() >= PHOTO_LIMIT) return;
        if (!capture.begin(this::offerCapture)) message(R.string.feedback_pick_unavailable);
        displayPhotos();
    }

    private void takeVideo() {
        if (!captureForeground() || pickRequest != 0 || read != null || pendingPhotos != null
                || capture.pending() || photos.size() >= PHOTO_LIMIT) return;
        // The shared camera owner returns only a bounded poster; video bytes are never a draft.
        final long[] duration = {-1L};
        if (!capture.beginVideo(input -> {
            FeedbackVideoPoster poster = FeedbackVideoPoster.capture(input, PREVIEW_EDGE);
            duration[0] = poster.durationMs;
            return poster.bitmap;
        }, bitmap -> offerCapture(bitmap, duration[0]))) message(R.string.feedback_pick_unavailable);
        displayPhotos();
    }

    private void offerCapture(Bitmap bitmap) {
        offerCapture(bitmap, -1L);
    }

    private void offerCapture(Bitmap bitmap, long duration) {
        if (bitmap == null) {
            message(R.string.feedback_pick_failed);
            displayPhotos();
            return;
        }
        if (!captureForeground() || !captureUnlocked() || photos.size() >= PHOTO_LIMIT) {
            recycleUnowned(bitmap);
            return;
        }
        Bitmap preview;
        try {
            preview = previewSize(bitmap);
        } catch (RuntimeException | OutOfMemoryError unavailable) {
            recycleUnowned(bitmap);
            message(R.string.feedback_pick_failed);
            displayPhotos();
            return;
        }
        if (preview != bitmap) recycleUnowned(bitmap);
        Uri item = Uri.parse("urn:mimikko-capture:" + UUID.randomUUID());
        offeredCapture = item;
        Map<Uri, Bitmap> offered = new LinkedHashMap<>();
        offered.put(item, preview);
        try {
            PhotoRead job = new PhotoRead();
            if (duration >= 0L) job.videos.put(item, duration);
            offerReview(job, offered);
        } catch (RuntimeException unavailable) {
            FeedbackMediaReview failed = mediaReview;
            if (failed != null) {
                mediaReview = null;
                if (dialog == failed.window) dialog = null;
                if (failed.window.isShowing()) failed.window.dismiss();
                else failed.release();
            } else discardPhotos(offered);
        } finally {
            if (mediaReview == null) offeredCapture = null;
        }
        displayPhotos();
    }

    // Only identities minted by this visit after a private capture are allowed. General URI
    // validation and all external grant checks remain unchanged.
    boolean attachmentAvailable(Uri item) {
        if (item == null) return false;
        return capturedMedia.contains(item) || item.equals(offeredCapture)
                || ("content".equals(item.getScheme()) && PhotoAlbumInfo.granted(this, item));
    }

    @Override protected void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        if (capture.receive(request, result)) { displayPhotos(); return; }
        if (pickRequest == 0 || request != pickRequest || isFinishing() || isDestroyed()) return;
        int limit = pickCapacity;
        // Consume this exact chooser once. It never crosses Activity recreation.
        pickRequest = pickCapacity = 0;
        if (result == RESULT_OK) {
            try {
                List<Uri> selected = selectedPhotos(data, limit);
                if (!selected.isEmpty()) pendingPhotos = selected;
            } catch (TooManyPhotos invalid) {
                message(R.string.feedback_pick_limit);
            } catch (RuntimeException invalid) {
                message(R.string.feedback_pick_failed);
            }
        }
        preparePhotos(); // Android can deliver the receipt before this owner resumes.
        displayPhotos();
    }

    private static final class TooManyPhotos extends IllegalArgumentException { }

    private List<Uri> selectedPhotos(Intent data, int limit) {
        if (data == null || limit < 1 || limit > PHOTO_LIMIT) throw new IllegalArgumentException();
        ClipData clip = data.getClipData();
        Uri direct = data.getData();
        LinkedHashSet<Uri> selected = new LinkedHashSet<>();
        if (clip == null) {
            addPhotoSource(selected, requirePhotoSource(direct));
        } else {
            int count = clip.getItemCount();
            if (count > limit) throw new TooManyPhotos();
            if (count <= 0) throw new IllegalArgumentException();
            for (int i = 0; i < count; i++) {
                Uri uri = requirePhotoSource(clip.getItemAt(i).getUri());
                // Some pickers duplicate the first item in the direct data field.
                if (i == 0 && direct != null && !direct.equals(uri)) throw new IllegalArgumentException();
                addPhotoSource(selected, uri);
            }
        }
        return new ArrayList<>(selected);
    }

    private void addPhotoSource(LinkedHashSet<Uri> batch, Uri source) {
        if (photos.containsKey(source) || !batch.add(source)) throw new IllegalArgumentException();
    }

    private Uri requirePhotoSource(Uri source) {
        if (source == null) throw new IllegalArgumentException();
        String authority = source.getAuthority();
        if (!"content".equals(source.getScheme()) || authority == null || authority.isEmpty()
                || authority.contains("@") || authority.equals(getPackageName())
                || authority.startsWith(getPackageName() + ".")) throw new IllegalArgumentException();
        return source;
    }

    private void preparePhotos() {
        if (!alive() || pendingPhotos == null || read != null) return;
        List<Uri> sources = pendingPhotos;
        pendingPhotos = null;
        if (sources.size() > PHOTO_LIMIT - photos.size()) return;
        PhotoRead job = new PhotoRead();
        read = job;
        READS.execute(() -> {
            Map<Uri, Bitmap> decoded = new LinkedHashMap<>();
            Bitmap pending = null;
            try {
                for (Uri source : sources) {
                    pending = readMedia(source, job);
                    decoded.put(source, pending);
                    pending = null;
                }
            } catch (IOException | RuntimeException | OutOfMemoryError unavailable) {
                // Offer all selected attachments together or leave the prior grid unchanged.
                // Do not disclose content URIs or provider errors in logs or diagnostics.
                recycleUnowned(pending);
                discardPhotos(decoded);
            }
            if (job.stage(decoded)) runOnUiThread(() -> acceptPhotos(job));
            else discardPhotos(decoded);
        });
        displayPhotos();
    }

    private Bitmap readMedia(Uri uri, PhotoRead job) throws IOException {
        job.signal.throwIfCanceled();
        if (!PhotoAlbumInfo.granted(this, uri)) throw new IOException();
        String type = getContentResolver().getType(uri);
        if (type != null && type.startsWith("image/")) return readPhoto(uri, job.signal);
        if (type == null || !type.startsWith("video/")) throw new IOException();
        FeedbackVideoPoster poster = FeedbackVideoPoster.read(getContentResolver(), uri, job.signal, PREVIEW_EDGE);
        job.videos.put(uri, poster.durationMs);
        return poster.bitmap;
    }

    private Bitmap readPhoto(Uri uri, CancellationSignal signal) throws IOException {
        signal.throwIfCanceled();
        Bitmap decoded = null;
        Bitmap preview = null;
        try {
            try (AssetFileDescriptor descriptor = getContentResolver().openAssetFileDescriptor(uri, "r", signal)) {
                if (descriptor == null) throw new IOException();
                signal.throwIfCanceled();
                try (InputStream input = new FilterInputStream(descriptor.createInputStream()) {
                    @Override public int read(byte[] bytes, int offset, int count) throws IOException {
                        signal.throwIfCanceled();
                        return super.read(bytes, offset, count);
                    }
                }) {
                    decoded = PhotoActivity.decode(input);
                    signal.throwIfCanceled();
                    preview = previewSize(decoded);
                }
            }
            signal.throwIfCanceled();
            Bitmap ready = preview;
            if (preview == decoded) decoded = null;
            preview = null;
            return ready;
        } finally {
            if (preview != decoded) recycleUnowned(preview);
            recycleUnowned(decoded);
        }
    }

    private void acceptPhotos(PhotoRead job) {
        Map<Uri, Bitmap> decoded = job.take();
        if (decoded == null) return;
        if (read != job || !alive() || job.signal.isCanceled()) {
            discardPhotos(decoded);
            return;
        }
        read = null;
        if (decoded.isEmpty()) {
            message(R.string.feedback_pick_failed);
        } else if (decoded.size() <= PHOTO_LIMIT - photos.size()) {
            offerReview(job, decoded);
        } else {
            discardPhotos(decoded);
        }
        displayPhotos();
    }

    private void offerReview(PhotoRead job, Map<Uri, Bitmap> decoded) {
        if (!canShow() || mediaReview != null
                || !decoded.keySet().stream().allMatch(this::attachmentAvailable)) {
            discardPhotos(decoded);
            return;
        }
        FeedbackMediaReview review = new FeedbackMediaReview(this, decoded, job.videos,
                (sender, selected) -> commitReview(sender, selected, decoded, job.videos));
        mediaReview = review;
        dialog = review.window;
        review.window.setOnDismissListener(ignored -> {
            if (mediaReview == review) {
                mediaReview = null;
                offeredCapture = null;
            }
            if (dialog == review.window) dialog = null;
            review.release();
            if (alive()) displayPhotos();
        });
        review.window.show();
    }

    boolean ownsReview(FeedbackMediaReview review) {
        return alive() && mediaReview == review && dialog == review.window
                && (offeredCapture == null || captureUnlocked());
    }

    private void commitReview(FeedbackMediaReview sender, List<Uri> selected, Map<Uri, Bitmap> offered, Map<Uri, Long> videos) {
        if (!ownsReview(sender) || !sender.window.isShowing()
                || selected.size() > PHOTO_LIMIT - photos.size() || selected.isEmpty()) return;
        for (Uri item : selected) if (!offered.containsKey(item) || photos.containsKey(item)
                || !attachmentAvailable(item)) return;
        for (Uri item : selected) {
            photos.put(item, offered.get(item));
            if (item.equals(offeredCapture)) capturedMedia.add(item);
            if (videos.containsKey(item)) videoDurations.put(item, videos.get(item));
        }
    }

    private void pruneRevoked() {
        photos.keySet().removeIf(item -> !attachmentAvailable(item));
        videoDurations.keySet().retainAll(photos.keySet());
    }

    private void addDuration(FrameLayout cell, Uri item) {
        Long duration = videoDurations.get(item);
        if (duration == null) return;
        TextView badge = new TextView(this);
        badge.setText(FeedbackVideoPoster.time(duration));
        badge.setTextColor(0xffffffff);
        badge.setBackgroundColor(0xb3000000);
        cell.addView(badge, new FrameLayout.LayoutParams(-2, -2, Gravity.BOTTOM | Gravity.END));
    }

    private static void discardPhotos(Map<Uri, Bitmap> unowned) {
        for (Bitmap bitmap : unowned.values()) recycleUnowned(bitmap);
        unowned.clear();
    }

    private static void recycleUnowned(Bitmap bitmap) {
        if (bitmap != null && !bitmap.isRecycled()) bitmap.recycle();
    }

    private void stopRead() {
        PhotoRead previous = read;
        read = null;
        if (previous != null) previous.cancel();
    }

    private static Bitmap previewSize(Bitmap decoded) {
        int width = decoded.getWidth(), height = decoded.getHeight();
        int edge = Math.max(width, height);
        if (edge <= PREVIEW_EDGE) return decoded;
        return Bitmap.createScaledBitmap(decoded, Math.max(1, width * PREVIEW_EDGE / edge),
                Math.max(1, height * PREVIEW_EDGE / edge), true);
    }

    private void toggleManagement() {
        if (!canShow() || photos.isEmpty()) return;
        managing = !managing;
        displayPhotos();
    }

    private void displayPhotos() {
        pruneRevoked();
        attachments.removeAllViews();
        if (photos.isEmpty()) managing = false;
        manage.setVisibility(photos.isEmpty() ? View.GONE : View.VISIBLE);
        manage.setText(managing ? R.string.feedback_done : R.string.feedback_manage);
        int index = 0;
        LinearLayout row = null;
        // M207 aj/fv/fw: three columns, including the permanent add footer.
        for (Map.Entry<Uri, Bitmap> photo : photos.entrySet()) {
            if (index % 3 == 0) row = photoRow();
            Uri uri = photo.getKey();
            Bitmap snapshot = photo.getValue();
            int position = ++index;
            FrameLayout cell = photoCell(row);
            ImageView thumbnail = new ImageView(this);
            thumbnail.setScaleType(ImageView.ScaleType.CENTER_CROP);
            thumbnail.setImageBitmap(snapshot);
            thumbnail.setContentDescription(getString(R.string.feedback_photo, position));
            thumbnail.setFocusable(true);
            thumbnail.setOnClickListener(v -> preview(uri, snapshot));
            thumbnail.setOnLongClickListener(v -> {
                if (photos.get(uri) != snapshot) return false;
                toggleManagement();
                return true;
            });
            cell.addView(thumbnail, new FrameLayout.LayoutParams(-1, -1));
            addDuration(cell, uri);
            if (managing) {
                ImageButton remove = new ImageButton(this);
                remove.setImageResource(android.R.drawable.ic_menu_close_clear_cancel);
                remove.setContentDescription(getString(R.string.feedback_remove_number, position));
                remove.setOnClickListener(v -> confirmRemove(uri, snapshot));
                cell.addView(remove, new FrameLayout.LayoutParams(dp(48), dp(48), Gravity.TOP | Gravity.END));
            }
        }
        if (index % 3 == 0) row = photoRow();
        Button add = new Button(this);
        add.setAllCaps(false);
        add.setText(R.string.feedback_add);
        add.setContentDescription(getString(R.string.feedback_add_count, index, PHOTO_LIMIT));
        boolean canAdd = !capture.pending() && pickRequest == 0 && read == null && pendingPhotos == null && index < PHOTO_LIMIT;
        add.setEnabled(canAdd);
        takePhoto.setEnabled(canAdd);
        takeVideo.setEnabled(canAdd);
        add.setOnClickListener(v -> pick());
        photoCell(row).addView(add, new FrameLayout.LayoutParams(-1, -1));
        for (int filled = index % 3 + 1; filled < 3; filled++) {
            row.addView(new View(this), new LinearLayout.LayoutParams(0, 0, 1));
        }
    }

    private LinearLayout photoRow() {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        attachments.addView(row, new LinearLayout.LayoutParams(-1, -2));
        return row;
    }

    private FrameLayout photoCell(LinearLayout row) {
        FrameLayout slot = new FrameLayout(this);
        row.addView(slot, new LinearLayout.LayoutParams(0, -2, 1));
        FrameLayout cell = new FrameLayout(this) {
            @Override protected void onMeasure(int width, int height) {
                int size = MeasureSpec.makeMeasureSpec(resolveSize(dp(96), width), MeasureSpec.EXACTLY);
                super.onMeasure(size, size);
            }
        };
        FrameLayout.LayoutParams box = new FrameLayout.LayoutParams(-2, -2, Gravity.CENTER);
        int inset = dp(8);
        box.setMargins(inset, inset, inset, inset);
        slot.addView(cell, box);
        return cell;
    }

    private void preview(Uri uri, Bitmap snapshot) {
        if (!canShow() || snapshot == null || photos.get(uri) != snapshot
                || (capturedMedia.contains(uri) && !captureUnlocked())) return;
        if (!attachmentAvailable(uri)) {
            displayPhotos();
            return;
        }
        PhotoReviewImage image = new PhotoReviewImage(this, ignored -> {}, .6f);
        image.setBackgroundColor(0x88000000);
        image.setContentDescription(getString(R.string.feedback_inspect));
        Dialog viewer = new Dialog(this, android.R.style.Theme_Translucent_NoTitleBar_Fullscreen);
        if (viewer.getWindow() == null) return;
        viewer.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        viewer.setContentView(image);
        View decor = viewer.getWindow().getDecorView();
        ViewTreeObserver.OnWindowFocusChangeListener focus = focused -> {
            if (!focused || !decor.hasWindowFocus()) {
                image.display(null);
                return;
            }
            if (dialog == viewer && inspection == viewer && viewer.isShowing() && alive()
                    && photos.get(uri) == snapshot && attachmentAvailable(uri)
                    && (!capturedMedia.contains(uri) || captureUnlocked())) {
                image.display(snapshot);
            } else {
                image.display(null);
                if (viewer.isShowing()) viewer.dismiss();
            }
        };
        decor.getViewTreeObserver().addOnWindowFocusChangeListener(focus);
        FeedbackInspection.bind(image, () -> {
            if (dialog == viewer && inspection == viewer && alive() && photos.get(uri) == snapshot) {
                viewer.dismiss();
            }
        });
        viewer.setOnDismissListener(closed -> {
            image.display(null);
            ViewTreeObserver observer = decor.getViewTreeObserver();
            if (observer.isAlive()) observer.removeOnWindowFocusChangeListener(focus);
            if (inspection == closed) inspection = null;
            if (dialog == closed) {
                dialog = null;
                if (alive()) displayPhotos();
            }
        });
        dialog = inspection = viewer;
        viewer.show();
        viewer.getWindow().setLayout(-1, -1);
    }

    private void confirmRemove(Uri uri, Bitmap snapshot) {
        if (!canShow() || !managing || photos.get(uri) != snapshot) return;
        show(new AlertDialog.Builder(this).setMessage(R.string.feedback_remove_confirm)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.feedback_remove, (d, i) -> {
                    if (dialog == d && managing) remove(uri, snapshot);
                }).create());
    }

    private void remove(Uri uri, Bitmap snapshot) {
        if (!alive() || photos.get(uri) != snapshot) return;
        photos.remove(uri);
        capturedMedia.remove(uri);
        videoDurations.remove(uri);
        displayPhotos();
    }

    private boolean canShow() {
        return alive() && (dialog == null || !dialog.isShowing());
    }

    private void show(Dialog owner) {
        if (owner.getWindow() == null) return;
        owner.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        dialog = owner;
        owner.setOnDismissListener(d -> { if (dialog == d) dialog = null; });
        owner.show();
    }

    private void message(int label) {
        Toast.makeText(this, label, Toast.LENGTH_LONG).show();
    }
}
