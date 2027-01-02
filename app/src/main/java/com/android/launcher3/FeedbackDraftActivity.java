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
    private FeedbackAlbumVisit albumVisit;
    private FeedbackAlbumDialog albumDialog;
    private FeedbackAlbumVisit pickVisit;
    private FeedbackAlbumVisit pendingVisit;
    private FeedbackAlbumVisit previewVisit;
    private FeedbackAlbumVisit.Source queuedSource;
    private boolean albumTransition;
    private final OwnedStillCapture capture = new OwnedStillCapture(this, this::captureForeground);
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
        final FeedbackAlbumVisit visit;
        final Map<Uri, Long> videos = new LinkedHashMap<>();
        final CancellationSignal signal = new CancellationSignal();

        PhotoRead(FeedbackAlbumVisit visit) { this.visit = visit; }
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
            advanceAlbum();
            displayPhotos();
        }
        if (!focused && capture.cancelDecode() && attachments != null && alive()) displayPhotos();
        if (!focused && read != null) stopRead();
    }

    @Override protected void onResume() {
        super.onResume();
        resumed = true;
        pageSkin.resume();
        advanceAlbum();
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
        boolean interruptedCapture = capture.cancelDecode();
        if (pickRequest == 0 && (!capture.pending() || interruptedCapture)) cancelAlbum();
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
        cancelAlbum();
        capture.close();
        stopRead();
        if (dialog != null) dialog.dismiss();
        dialog = null;
        photos.clear();
        videoDurations.clear();
        capturedMedia.clear();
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
        if (albumVisit != null) cancelAlbum();
        else if (managing) toggleManagement();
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
        cancelAlbum();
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

    private void openAlbum() {
        if (!canShow() || albumVisit != null || !hasWindowFocus() || !captureUnlocked()
                || photos.size() >= PHOTO_LIMIT) return;
        albumVisit = new FeedbackAlbumVisit(PHOTO_LIMIT - photos.size());
        advanceAlbum();
    }

    boolean albumGrants(FeedbackAlbumVisit visit) {
        return visit != null && albumVisit == visit && captureUnlocked() && visit.allGranted(this::attachmentAvailable);
    }

    boolean ownsAlbum(FeedbackAlbumDialog sender) {
        return sender != null && alive() && albumDialog == sender && albumVisit == sender.visit
                && dialog == sender.window && sender.window.isShowing() && captureUnlocked();
    }

    void albumDenied(FeedbackAlbumDialog sender) {
        if (albumDialog == sender && albumVisit == sender.visit) {
            message(R.string.feedback_pick_failed);
            cancelAlbum();
        }
    }

    void albumCancel(FeedbackAlbumDialog sender) {
        if (ownsAlbum(sender)) cancelAlbum();
    }

    private void retireAlbumDialog() {
        FeedbackAlbumDialog old = albumDialog;
        albumDialog = null;
        if (old != null) {
            if (dialog == old.window) dialog = null;
            old.release();
            old.window.dismiss();
        }
    }

    private void cancelAlbum() {
        FeedbackAlbumVisit expired = albumVisit;
        albumVisit = pickVisit = pendingVisit = previewVisit = null;
        queuedSource = null;
        pickRequest = pickCapacity = 0;
        pendingPhotos = null;
        stopRead();
        capture.close();
        retireAlbumDialog();
        FeedbackMediaReview old = mediaReview;
        mediaReview = null;
        if (old != null) {
            if (dialog == old.window) dialog = null;
            old.release();
            old.window.dismiss();
        }
        if (expired != null) expired.retire();
        if (attachments != null && alive()) displayPhotos();
    }

    private void advanceAlbum() {
        if (albumTransition || albumVisit == null || !alive() || !hasWindowFocus() || !canShow()) return;
        if (!albumGrants(albumVisit)) {
            message(R.string.feedback_pick_failed);
            cancelAlbum();
            return;
        }
        if (pendingPhotos != null) preparePhotos();
        if (capture.pending()) capture.deliver();
        if (pickRequest != 0 || pendingPhotos != null || read != null || capture.pending()) return;
        FeedbackAlbumVisit.Source source = queuedSource;
        queuedSource = null;
        if (source != null) {
            if (source == FeedbackAlbumVisit.Source.DOCUMENTS) pick();
            else if (source == FeedbackAlbumVisit.Source.STILL) takePhoto();
            else takeVideo();
            if (pickRequest != 0 || capture.pending()) return;
        }
        if (albumVisit == null || albumDialog != null || mediaReview != null || !canShow()) return;
        try {
            FeedbackAlbumDialog next = new FeedbackAlbumDialog(this, albumVisit);
            albumDialog = next;
            dialog = next.window;
            next.window.setOnDismissListener(ignored -> {
                next.release();
                if (albumDialog == next) cancelAlbum();
            });
            next.show();
        } catch (RuntimeException | OutOfMemoryError unavailable) {
            cancelAlbum();
            message(R.string.feedback_pick_unavailable);
        }
    }

    void albumSource(FeedbackAlbumDialog sender, FeedbackAlbumVisit.Source source) {
        if (!ownsAlbum(sender) || queuedSource != null || albumVisit.remaining() <= 0) return;
        if (!albumGrants(albumVisit)) { albumDenied(sender); return; }
        queuedSource = source;
        // The explicit source click retires this presentation, not the Album visit.
        // Launch only after the underlying Activity owns the foreground again.
        retireAlbumDialog();
        advanceAlbum();
    }

    void albumPreview(FeedbackAlbumDialog sender, Uri target) {
        if (!ownsAlbum(sender) || !sender.window.getWindow().getDecorView().hasWindowFocus()) return;
        FeedbackAlbumVisit visit = albumVisit;
        if (!albumGrants(visit)) { albumDenied(sender); return; }
        List<Uri> pages = target == null ? visit.selected() : visit.order();
        int start = target == null ? 0 : pages.indexOf(target);
        if (pages.isEmpty() || start < 0) return;
        Map<Uri, Bitmap> offered = visit.snapshot(pages);
        Map<Uri, Long> durations = visit.durations(pages);
        albumTransition = true;
        retireAlbumDialog();
        try {
            FeedbackMediaReview review = new FeedbackMediaReview(this, offered, durations, visit.selected(),
                    (which, item) -> {
                        if (ownsReview(which) && previewVisit == visit && albumGrants(visit)) visit.toggle(item);
                    }, start, (which, selected) -> commitReview(which, selected, offered, durations));
            mediaReview = review;
            previewVisit = visit;
            dialog = review.window;
            review.window.setOnDismissListener(ignored -> {
                review.release();
                if (mediaReview != review) return;
                mediaReview = null;
                previewVisit = null;
                if (dialog == review.window) dialog = null;
                if (albumVisit == visit) {
                    if (!albumGrants(visit)) cancelAlbum();
                    else advanceAlbum();
                }
                if (alive()) displayPhotos();
            });
            review.window.show();
        } catch (RuntimeException unavailable) {
            FeedbackMediaReview failed = mediaReview;
            mediaReview = null;
            previewVisit = null;
            if (failed != null) {
                if (dialog == failed.window) dialog = null;
                failed.release();
                if (failed.window.isShowing()) failed.window.dismiss();
            }
            message(R.string.feedback_pick_unavailable);
        } finally {
            albumTransition = false;
            if (mediaReview == null) advanceAlbum();
        }
    }

    void albumFinish(FeedbackAlbumDialog sender) {
        if (!ownsAlbum(sender) || !sender.window.getWindow().getDecorView().hasWindowFocus()) return;
        if (!albumGrants(albumVisit)) { albumDenied(sender); return; }
        commitAlbum(albumVisit, albumVisit.selected());
    }

    private void commitAlbum(FeedbackAlbumVisit visit, List<Uri> selected) {
        if (!albumGrants(visit) || !alive() || !selected.equals(visit.selected())
                || selected.isEmpty() || selected.size() > PHOTO_LIMIT - photos.size()) return;
        for (Uri item : selected) if (!visit.contains(item) || photos.containsKey(item)) return;
        for (Uri item : selected) {
            photos.put(item, visit.frame(item));
            if (visit.captured(item)) capturedMedia.add(item);
            if (visit.duration(item) != null) videoDurations.put(item, visit.duration(item));
        }
        cancelAlbum();
    }

    private void pick() {
        int remaining = albumVisit == null ? 0 : albumVisit.remaining();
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
        pickVisit = albumVisit;
        try {
            startActivityForResult(intent, request);
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            pickRequest = pickCapacity = 0;
            pickVisit = null;
            message(R.string.feedback_pick_unavailable);
        }
        displayPhotos();
    }

    private boolean captureForeground() {
        return albumVisit != null && canShow() && hasWindowFocus();
    }

    private boolean captureUnlocked() {
        KeyguardManager lock = getSystemService(KeyguardManager.class);
        return lock != null && !lock.isKeyguardLocked() && !lock.isDeviceLocked();
    }

    private void takePhoto() {
        FeedbackAlbumVisit expected = albumVisit;
        if (!captureForeground() || pickRequest != 0 || read != null || pendingPhotos != null
                || capture.pending() || expected.remaining() == 0) return;
        if (!capture.begin(bitmap -> offerCapture(expected, bitmap, -1L))) message(R.string.feedback_pick_unavailable);
        displayPhotos();
    }

    private void takeVideo() {
        FeedbackAlbumVisit expected = albumVisit;
        if (!captureForeground() || pickRequest != 0 || read != null || pendingPhotos != null
                || capture.pending() || expected.remaining() == 0) return;
        final long[] duration = {-1L};
        if (!capture.beginVideo(input -> {
            FeedbackVideoPoster poster = FeedbackVideoPoster.capture(input, PREVIEW_EDGE);
            duration[0] = poster.durationMs;
            return poster.bitmap;
        }, bitmap -> offerCapture(expected, bitmap, duration[0]))) message(R.string.feedback_pick_unavailable);
        displayPhotos();
    }

    private void offerCapture(FeedbackAlbumVisit expected, Bitmap bitmap, long duration) {
        if (albumVisit != expected || !captureForeground() || !albumGrants(expected)
                || expected.remaining() <= 0) {
            recycleUnowned(bitmap);
            if (albumVisit == expected) advanceAlbum();
            return;
        }
        if (bitmap == null) {
            message(R.string.feedback_pick_failed);
            advanceAlbum();
            return;
        }
        Bitmap preview;
        try {
            preview = previewSize(bitmap);
        } catch (RuntimeException | OutOfMemoryError unavailable) {
            recycleUnowned(bitmap);
            message(R.string.feedback_pick_failed);
            advanceAlbum();
            return;
        }
        if (preview != bitmap) recycleUnowned(bitmap);
        Uri item = Uri.parse("urn:mimikko-capture:" + UUID.randomUUID());
        Map<Uri, Bitmap> offered = new LinkedHashMap<>();
        offered.put(item, preview);
        Map<Uri, Long> durations = new LinkedHashMap<>();
        if (duration >= 0L) durations.put(item, duration);
        if (!expected.append(offered, durations, true)) discardPhotos(offered);
        advanceAlbum();
    }

    // Only identities minted by the exact open or committed visit are admitted.
    boolean attachmentAvailable(Uri item) {
        if (item == null) return false;
        return capturedMedia.contains(item) || (albumVisit != null && albumVisit.captured(item))
                || ("content".equals(item.getScheme()) && PhotoAlbumInfo.granted(this, item));
    }

    @Override protected void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        if (capture.receive(request, result)) { advanceAlbum(); displayPhotos(); return; }
        if (pickRequest == 0 || request != pickRequest || pickVisit != albumVisit
                || albumVisit == null || isFinishing() || isDestroyed()) return;
        int limit = pickCapacity;
        // Consume this exact chooser once. It never crosses Activity recreation.
        pickRequest = pickCapacity = 0;
        pickVisit = null;
        if (result == RESULT_OK) {
            try {
                List<Uri> selected = selectedPhotos(data, limit);
                if (!selected.isEmpty()) { pendingPhotos = selected; pendingVisit = albumVisit; }
            } catch (TooManyPhotos invalid) {
                message(R.string.feedback_pick_limit);
            } catch (RuntimeException invalid) {
                message(R.string.feedback_pick_failed);
            }
        }
        advanceAlbum(); // Android can deliver the receipt before this owner resumes.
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
        if (photos.containsKey(source) || (albumVisit != null && albumVisit.contains(source)) || !batch.add(source)) throw new IllegalArgumentException();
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
        if (!alive() || !hasWindowFocus() || pendingPhotos == null || read != null
                || pendingVisit != albumVisit || albumVisit == null) return;
        List<Uri> sources = pendingPhotos;
        FeedbackAlbumVisit expected = pendingVisit;
        pendingPhotos = null;
        pendingVisit = null;
        if (sources.size() > expected.remaining()) return;
        PhotoRead job = new PhotoRead(expected);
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
        if (read != job || job.visit != albumVisit || !alive() || job.signal.isCanceled()) {
            discardPhotos(decoded);
            return;
        }
        read = null;
        if (decoded.isEmpty() || !albumGrants(job.visit)
                || !decoded.keySet().stream().allMatch(this::attachmentAvailable)
                || !job.visit.append(decoded, job.videos, false)) {
            discardPhotos(decoded);
            message(R.string.feedback_pick_failed);
        }
        advanceAlbum();
        displayPhotos();
    }

    boolean ownsReview(FeedbackMediaReview review) {
        return alive() && mediaReview == review && albumVisit != null && previewVisit == albumVisit
                && dialog == review.window && captureUnlocked();
    }

    boolean reviewAlbumGranted(FeedbackMediaReview review) {
        return ownsReview(review) && albumGrants(previewVisit);
    }

    private void commitReview(FeedbackMediaReview sender, List<Uri> selected, Map<Uri, Bitmap> offered,
            Map<Uri, Long> videos) {
        if (!ownsReview(sender) || !sender.window.isShowing() || !offered.keySet().containsAll(selected)) return;
        commitAlbum(albumVisit, selected);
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
        boolean canAdd = albumVisit == null && !capture.pending() && pickRequest == 0
                && read == null && pendingPhotos == null && index < PHOTO_LIMIT;
        add.setEnabled(canAdd);
        add.setOnClickListener(v -> openAlbum());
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
