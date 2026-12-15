package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.ClipData;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.AssetFileDescriptor;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.CancellationSignal;
import android.text.Editable;
import android.text.InputFilter;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;
import android.view.inputmethod.EditorInfo;
import android.widget.Button;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import android.window.OnBackInvokedDispatcher;

import java.io.FilterInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;

/** Local-only M207 draft. The M211-style preview never navigates out of this private owner. */
public final class FeedbackDraftActivity extends Activity {
    private static final int PICK = 207;
    private static final int PHOTO_LIMIT = 5; // Keep the original add-footer slot inside six cells.
    private static final int PREVIEW_EDGE = 768;
    private static final Object INVALID = new Object();
    private static final Executor READS = Executors.newSingleThreadExecutor();
    private static final int[] TYPES = {R.string.feedback_bug, R.string.feedback_suggestion,
            R.string.feedback_thought};

    private final Map<Uri, Bitmap> photos = new LinkedHashMap<>();
    private SharedPreferences prefs;
    private Object opened;
    private int type, module;
    private String[] modules;
    private EditText text;
    private TextView counter;
    private Button moduleChoice, add, leave;
    private LinearLayout attachments;
    private AlertDialog dialog;
    private boolean resumed, picking;
    private Uri pendingPhoto;
    private CancellationSignal read;

    public static void open(Activity owner) {
        owner.startActivity(new Intent(owner, FeedbackDraftActivity.class)
                .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP));
    }

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        prefs = getSharedPreferences(FeedbackDraftStore.FILE, MODE_PRIVATE);
        opened = saved == null ? FeedbackDraftStore.read(prefs)
                : saved.getBoolean("opening_valid") ? saved.getString("opening") : INVALID;
        FeedbackDraft initial = FeedbackDraft.from(saved == null ? opened : saved.getString("editing"));
        picking = saved != null && saved.getBoolean("picking");
        modules = getResources().getStringArray(R.array.feedback_modules);
        if (modules.length != FeedbackDraft.MODULE_COUNT) throw new IllegalStateException();
        type = initial.type;
        module = initial.module;

        LinearLayout shell = column();
        shell.setFitsSystemWindows(true);
        button(shell, R.string.launcher_about_back, () -> finishDraft(false));
        ScrollView scroll = new ScrollView(this);
        LinearLayout body = column();
        int inset = dp(16);
        body.setPadding(inset, dp(6), inset, dp(20));
        scroll.addView(body);
        shell.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));
        setContentView(shell);
        label(body, R.string.feedback_title, 19);
        label(body, R.string.feedback_local_only, 14);
        label(body, R.string.feedback_kind, 15);
        RadioGroup categories = new RadioGroup(this);
        categories.setSaveEnabled(false);
        for (int i = 0; i < TYPES.length; i++) {
            int index = i;
            RadioButton row = new RadioButton(this);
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
        label(body, R.string.feedback_content, 15);
        text = new EditText(this);
        text.setSaveEnabled(false);
        text.setHint(R.string.feedback_hint);
        text.setInputType(android.text.InputType.TYPE_CLASS_TEXT
                | android.text.InputType.TYPE_TEXT_FLAG_MULTI_LINE);
        text.setImeOptions(EditorInfo.IME_FLAG_NO_PERSONALIZED_LEARNING | EditorInfo.IME_ACTION_DONE);
        text.setImportantForAutofill(View.IMPORTANT_FOR_AUTOFILL_NO);
        text.setGravity(Gravity.TOP | Gravity.START);
        text.setMinimumHeight(dp(140));
        text.setFilters(new InputFilter[]{(source, start, end, dest, dstart, dend) -> {
            if (start == end) return null; // A deletion must always be possible.
            int stop = FeedbackDraft.allowance(source, start, end,
                    FeedbackDraft.LIMIT - (dest.length() - (dend - dstart)));
            return stop == end ? null : source.subSequence(start, stop);
        }});
        text.setText(initial.text);
        body.addView(text);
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
        label(body, R.string.feedback_attachments, 15);
        label(body, R.string.feedback_temporary, 13);
        attachments = column();
        body.addView(attachments);
        add = button(body, R.string.feedback_add, this::pick);
        displayPhotos();
        moduleChoice = button(body, R.string.feedback_module, this::chooseModule);
        moduleLabel();
        button(body, R.string.feedback_keep, () -> finishDraft(false));
        button(body, R.string.feedback_discard, this::confirmDiscard);
        leave = button(body, R.string.feedback_leave, this::returnToMine);
        leave.setVisibility(View.GONE);
        if (Build.VERSION.SDK_INT >= 33) {
            getOnBackInvokedDispatcher().registerOnBackInvokedCallback(
                    OnBackInvokedDispatcher.PRIORITY_DEFAULT, () -> finishDraft(false));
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

    @Override protected void onResume() {
        super.onResume();
        resumed = true;
        preparePhoto();
        displayPhotos();
    }

    @Override protected void onPause() {
        resumed = false;
        stopRead();
        super.onPause();
    }

    @Override protected void onDestroy() {
        pendingPhoto = null;
        if (dialog != null) dialog.dismiss();
        dialog = null;
        photos.clear();
        super.onDestroy();
    }

    @Override protected void onSaveInstanceState(Bundle out) {
        super.onSaveInstanceState(out);
        out.putBoolean("opening_valid", opened == null || opened instanceof String);
        if (opened instanceof String) out.putString("opening", (String) opened);
        out.putString("editing", draft().encode());
        out.putBoolean("picking", picking);
    }

    private FeedbackDraft draft() {
        return new FeedbackDraft(type, module, text.getText().toString());
    }

    private void updateCounter() {
        counter.setText(getString(R.string.feedback_counter, FeedbackDraft.LIMIT - text.length()));
    }

    @Override public void onBackPressed() {
        finishDraft(false);
    }

    private void finishDraft(boolean discard) {
        if (!alive()) return;
        FeedbackDraftStore.Result result = FeedbackDraftStore.commit(prefs, opened, discard ? null : draft());
        switch (result) {
            case SAVED:
            case UNCHANGED:
                returnToMine();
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
        final int[] preview = {module};
        show(new AlertDialog.Builder(this).setTitle(R.string.feedback_module)
                .setSingleChoiceItems(modules, module, (d, i) -> preview[0] = i)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(android.R.string.ok, (d, i) -> {
                    if (!alive() || dialog != d) return;
                    module = preview[0];
                    moduleLabel();
                }).create());
    }

    private void pick() {
        if (!canShow() || picking || read != null || pendingPhoto != null || photos.size() == PHOTO_LIMIT) return;
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT).setType("image/*")
                .addCategory(Intent.CATEGORY_OPENABLE).putExtra(Intent.EXTRA_LOCAL_ONLY, true);
        picking = true;
        try {
            startActivityForResult(intent, PICK);
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            picking = false;
            message(R.string.feedback_pick_unavailable);
        }
        displayPhotos();
    }

    @Override protected void onActivityResult(int request, int result, Intent data) {
        super.onActivityResult(request, result, data);
        if (request != PICK || !picking || isFinishing() || isDestroyed()) return;
        picking = false;
        if (result == RESULT_OK) {
            try {
                Uri uri = selectedPhoto(data);
                if (!photos.containsKey(uri)) pendingPhoto = uri;
            } catch (RuntimeException invalid) {
                message(R.string.feedback_pick_failed);
            }
        }
        preparePhoto(); // If not resumed, the receipt is consumed in onResume.
        displayPhotos();
    }

    private Uri selectedPhoto(Intent data) {
        if (data == null) throw new IllegalArgumentException();
        ClipData clip = data.getClipData();
        int count = clip == null ? 0 : clip.getItemCount();
        Uri item = count == 1 ? clip.getItemAt(0).getUri() : null;
        Uri source = PhotoSession.singleSource(data.getData(), count, item);
        String authority = source.getAuthority();
        if (!"content".equals(source.getScheme()) || authority == null || authority.isEmpty()
                || authority.contains("@") || authority.equals(getPackageName())
                || authority.startsWith(getPackageName() + ".")) throw new IllegalArgumentException();
        return source;
    }

    private void preparePhoto() {
        if (!alive() || pendingPhoto == null || read != null) return;
        Uri uri = pendingPhoto;
        pendingPhoto = null;
        if (photos.size() == PHOTO_LIMIT) return;
        CancellationSignal signal = new CancellationSignal();
        read = signal;
        READS.execute(() -> {
            Bitmap bitmap = null;
            try {
                signal.throwIfCanceled();
                try (AssetFileDescriptor descriptor = getContentResolver().openAssetFileDescriptor(uri, "r", signal)) {
                    if (descriptor == null) throw new IOException();
                    try (InputStream input = new FilterInputStream(descriptor.createInputStream()) {
                        @Override public int read(byte[] bytes, int offset, int count) throws IOException {
                            signal.throwIfCanceled();
                            return super.read(bytes, offset, count);
                        }
                    }) {
                        Bitmap decoded = PhotoActivity.decode(input);
                        signal.throwIfCanceled();
                        bitmap = previewSize(decoded);
                    }
                }
            } catch (IOException | RuntimeException | OutOfMemoryError unavailable) {
                // Do not disclose content URIs or provider errors in logs or diagnostics.
            }
            Bitmap result = bitmap;
            runOnUiThread(() -> acceptPhoto(uri, signal, result));
        });
        displayPhotos();
    }

    private void acceptPhoto(Uri uri, CancellationSignal signal, Bitmap image) {
        if (read != signal || !alive()) return;
        read = null;
        if (image == null) message(R.string.feedback_pick_failed);
        else if (photos.size() < PHOTO_LIMIT) photos.put(uri, image);
        displayPhotos();
    }

    private void stopRead() {
        CancellationSignal previous = read;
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

    private void displayPhotos() {
        attachments.removeAllViews();
        int index = 0;
        for (Map.Entry<Uri, Bitmap> photo : photos.entrySet()) {
            Uri uri = photo.getKey();
            int position = ++index;
            Button row = button(attachments, R.string.feedback_preview, () -> preview(uri));
            row.setText(getString(R.string.feedback_photo, position));
            BitmapDrawable thumbnail = new BitmapDrawable(getResources(), photo.getValue());
            int width = photo.getValue().getWidth(), height = photo.getValue().getHeight();
            int edge = Math.max(width, height), size = dp(44);
            thumbnail.setBounds(0, 0, Math.max(1, width * size / edge), Math.max(1, height * size / edge));
            row.setCompoundDrawablePadding(dp(8));
            row.setCompoundDrawablesRelative(thumbnail, null, null, null);
            row.setOnLongClickListener(v -> {
                confirmRemove(uri);
                return true;
            });
        }
        add.setText(getString(R.string.feedback_add_count, photos.size(), PHOTO_LIMIT));
        add.setEnabled(!picking && read == null && pendingPhoto == null && photos.size() < PHOTO_LIMIT);
    }

    private void preview(Uri uri) {
        if (!canShow() || !photos.containsKey(uri)) return;
        ImageView image = new ImageView(this);
        image.setAdjustViewBounds(true);
        image.setMinimumHeight(dp(160));
        image.setScaleType(ImageView.ScaleType.FIT_CENTER);
        image.setImageBitmap(photos.get(uri));
        image.setContentDescription(getString(R.string.feedback_preview));
        show(new AlertDialog.Builder(this).setTitle(R.string.feedback_preview).setView(image)
                .setNegativeButton(android.R.string.cancel, null)
                .setNeutralButton(R.string.feedback_remove, (d, i) -> remove(uri)).create());
    }

    private void confirmRemove(Uri uri) {
        if (!canShow() || !photos.containsKey(uri)) return;
        show(new AlertDialog.Builder(this).setMessage(R.string.feedback_remove_confirm)
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.feedback_remove, (d, i) -> remove(uri)).create());
    }

    private void remove(Uri uri) {
        if (!alive()) return;
        photos.remove(uri);
        displayPhotos();
    }

    private boolean canShow() {
        return alive() && (dialog == null || !dialog.isShowing());
    }

    private void show(AlertDialog owner) {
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
