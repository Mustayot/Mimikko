package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ClipData;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Matrix;
import android.media.ExifInterface;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.provider.MediaStore;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.List;
import java.util.concurrent.ForkJoinPool;

import static com.android.launcher3.PhotoSession.Request.CAMERA;
import static com.android.launcher3.PhotoSession.Request.COPY;
import static com.android.launcher3.PhotoSession.Request.PICK;

/** One confirmed ephemeral image at a time, with an explicit gallery preview before editing. */
public final class PhotoActivity extends Activity {
    private static final String REQUEST = "photo.pending.request";
    private static final String CAPTURE = "photo.pending.capture";
    private File pending;
    private ImageView preview;
    private LinearLayout body;
    private final PhotoSession<Bitmap, Uri> session = new PhotoSession<>();
    private AlertDialog crop, gallery;
    private PhotoReviewDialog pickerReview;
    private PhotoAlbumDialog pickerAlbum;
    private boolean busy;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        if (state != null) {
            String name = state.getString(CAPTURE);
            int request = state.getInt(REQUEST);
            if (request == 0 && name != null) request = CAMERA.code; // Older in-flight capture.
            session.restorePending(request);
            if (request == CAMERA.code) {
                try {
                    if (name != null) pending = CameraProvider.restore(this, name);
                } catch (IOException | RuntimeException unavailable) {
                    // Never accept an alternative output supplied by a caller.
                }
                if (pending == null) {
                    session.finish(CAMERA.code);
                    if (name != null) CameraProvider.revokeMissing(this, name);
                    message(R.string.tool_failed);
                }
            }
        }
        CameraProvider.reap(getApplicationContext(), pending);
        ScrollView scroll = new ScrollView(this);
        scroll.setFitsSystemWindows(true);
        body = new LinearLayout(this);
        body.setOrientation(LinearLayout.VERTICAL);
        int gap = Math.round(20 * getResources().getDisplayMetrics().density);
        body.setPadding(gap, gap * 2, gap, gap * 2);
        scroll.addView(body);
        TextView hint = new TextView(this);
        hint.setText(R.string.photo_hint);
        body.addView(hint);
        preview = new ImageView(this);
        preview.setAdjustViewBounds(true);
        preview.setMaxHeight(gap * 13);
        preview.setContentDescription(getString(R.string.photo_title));
        body.addView(preview);
        if (Build.VERSION.SDK_INT >= 33) {
            button(R.string.photo_pick, () -> start(new Intent(MediaStore.ACTION_PICK_IMAGES)
                    .putExtra(MediaStore.EXTRA_PICK_IMAGES_MAX, PhotoReviewSelection.LIMIT)
                    .putExtra(Intent.EXTRA_LOCAL_ONLY, true).setType("image/*"), PICK));
        }
        button(R.string.photo_file, () -> start(new Intent(Intent.ACTION_OPEN_DOCUMENT)
                .addCategory(Intent.CATEGORY_OPENABLE).putExtra(Intent.EXTRA_LOCAL_ONLY, true)
                .putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true).setType("image/*"), PICK));
        button(R.string.photo_capture, this::capture);
        button(R.string.photo_square, () -> {
            Bitmap source = session.shown();
            if (source == null) {
                message(R.string.photo_empty);
                return;
            }
            crop = SquareCropView.open(this, source, result -> {
                if (session.crop(source, result)) display();
            }, dismissed -> {
                if (crop == dismissed) crop = null;
            });
        });
        button(R.string.photo_gray, () -> filter(false));
        button(R.string.photo_warm, () -> filter(true));
        button(R.string.photo_reset, () -> {
            session.reset();
            display();
        });
        button(R.string.photo_copy, () -> {
            if (session.shown() == null) {
                message(R.string.photo_empty);
                return;
            }
            start(new Intent(Intent.ACTION_CREATE_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE)
                    .putExtra(Intent.EXTRA_LOCAL_ONLY, true).putExtra(Intent.EXTRA_TITLE, "Mimikko-copy.png")
                    .setType("image/png"), COPY);
        });
        button(android.R.string.cancel, this::finish);
        setContentView(scroll);
    }

    @Override protected void onPause() {
        if (pickerAlbum != null) pickerAlbum.setOwnerForeground(false);
        super.onPause();
    }

    @Override protected void onResume() {
        super.onResume();
        if (pickerAlbum != null) pickerAlbum.setOwnerForeground(true);
    }

    @Override protected void onDestroy() {
        if (crop != null) crop.dismiss();
        if (gallery != null) gallery.dismiss();
        PhotoAlbumDialog oldAlbum = pickerAlbum;
        pickerAlbum = null; // A dismissed preview must not re-open a destroyed Activity's album.
        if (oldAlbum != null) oldAlbum.close();
        if (pickerReview != null) pickerReview.close();
        if (isFinishing()) CameraProvider.discard(this, pending);
        else CameraProvider.handoff(this, pending);
        pending = null;
        super.onDestroy();
    }

    @Override protected void onSaveInstanceState(Bundle state) {
        if (pending != null) state.putString(CAPTURE, pending.getName());
        state.putInt(REQUEST, session.pendingCode());
        super.onSaveInstanceState(state);
    }

    private void capture() {
        if (!session.begin(CAMERA)) return;
        try {
            pending = CaptureFile.create(getCacheDir());
            startActivityForResult(CameraProvider.request(this, pending), CAMERA.code);
        } catch (IOException | RuntimeException unavailable) {
            session.finish(CAMERA.code);
            CameraProvider.discard(this, pending);
            pending = null;
            message(R.string.tool_unavailable);
        }
    }

    private void captured(int result) {
        File file = pending;
        pending = null;
        if (file == null) return;
        if (result != RESULT_OK || isFinishing() || isDestroyed()) {
            CameraProvider.discard(this, file);
            return;
        }
        try {
            if (!CameraProvider.revoke(this, file.getName())) throw new IOException();
            if (!file.equals(CaptureFile.find(getCacheDir(), file.getName()))) throw new IOException();
            work(() -> {
                Bitmap image;
                try (InputStream input = new FileInputStream(file)) {
                    image = decode(input);
                } finally {
                    CameraProvider.finishRead(this, file);
                }
                runOnUiThread(() -> review(image, null));
            });
        } catch (IOException | RuntimeException | OutOfMemoryError failed) {
            CameraProvider.discard(this, file);
            message(R.string.tool_failed);
        }
    }

    private void button(int title, Runnable action) {
        Button button = new Button(this);
        button.setText(title);
        button.setOnClickListener(v -> {
            if (!busy && pending == null && crop == null && gallery == null
                    && pickerReview == null && pickerAlbum == null && session.available()) action.run();
        });
        body.addView(button);
    }

    private void start(Intent intent, PhotoSession.Request request) {
        if (!session.begin(request)) return;
        try {
            startActivityForResult(intent, request.code);
        } catch (RuntimeException unavailable) {
            session.finish(request.code);
            message(R.string.tool_unavailable);
        }
    }

    @Override protected void onActivityResult(int code, int result, Intent intent) {
        super.onActivityResult(code, result, intent);
        PhotoSession.Handoff<Bitmap, Uri> returned = session.finish(code);
        if (returned == null) return;
        if (returned.request == CAMERA) {
            captured(result);
            return;
        }
        if (result != RESULT_OK || isFinishing() || isDestroyed()) return;
        try {
            if (returned.request == PICK) {
                openPickerReview(intent);
            } else if (returned.request == COPY) {
                Uri uri = selectedUri(intent);
                if (!DesktopTools.external(uri)) throw new IllegalArgumentException();
                // A recreated picker has no write snapshot. Never write into the input URI.
                PhotoSession.Selection<Bitmap, Uri> copy = returned.copy;
                if (copy == null || uri.equals(copy.source)) throw new IllegalArgumentException();
                work(() -> {
                    try (OutputStream out = getContentResolver().openOutputStream(uri, "wt")) {
                        if (out == null || !copy.image.compress(Bitmap.CompressFormat.PNG, 100, out)) {
                            throw new IOException();
                        }
                    }
                    runOnUiThread(() -> message(R.string.tool_saved));
                });
            }
        } catch (RuntimeException | OutOfMemoryError unavailable) {
            message(R.string.tool_failed);
        }
    }

    private void openPickerReview(Intent result) {
        if (pickerAlbum != null || pickerReview != null || gallery != null || !session.available()) return;
        List<Uri> sources;
        try {
            sources = PhotoReviewSelection.read(result, getPackageName());
        } catch (RuntimeException invalid) {
            message(R.string.photo_review_rejected);
            return;
        }
        try {
            pickerAlbum = new PhotoAlbumDialog(this, sources, this::openAlbumReview, closed -> {
                if (pickerAlbum == closed) pickerAlbum = null;
            });
            pickerAlbum.show();
        } catch (RuntimeException | OutOfMemoryError unavailable) {
            if (pickerAlbum != null) pickerAlbum.close();
            message(R.string.tool_failed);
        }
    }

    private void openAlbumReview(List<Uri> sources) {
        final PhotoAlbumDialog album = pickerAlbum;
        if (album == null || pickerReview != null || !session.available()) return;
        try {
            pickerReview = new PhotoReviewDialog(this, sources, (source, image) -> {
                PhotoSession.Selection<Bitmap, Uri> selection = session.stage(image, source);
                if (selection != null && session.confirm(selection)) display();
            }, closed -> {
                if (pickerReview != closed) return;
                pickerReview = null;
                if (pickerAlbum != album) return;
                if (closed.accepted()) album.close();
                else album.resume();
            });
            pickerReview.show();
        } catch (RuntimeException | OutOfMemoryError unavailable) {
            if (pickerReview == null) album.resume();
            else pickerReview.close();
            message(R.string.tool_failed);
        }
    }

    private static Uri selectedUri(Intent intent) {
        if (intent == null) throw new IllegalArgumentException();
        ClipData clip = intent.getClipData();
        int count = clip == null ? 0 : clip.getItemCount();
        Uri item = count == 1 ? clip.getItemAt(0).getUri() : null;
        return PhotoSession.singleSource(intent.getData(), count, item);
    }

    private void review(Bitmap image, Uri source) {
        busy = false;
        if (isDestroyed() || isFinishing()) return;
        PhotoSession.Selection<Bitmap, Uri> candidate = session.stage(image, source);
        if (candidate == null) return;
        ImageView sample = new ImageView(this);
        sample.setAdjustViewBounds(true);
        sample.setMaxHeight(Math.round(360 * getResources().getDisplayMetrics().density));
        sample.setImageBitmap(candidate.image);
        sample.setContentDescription(getString(R.string.photo_review_title));
        AlertDialog dialog = new AlertDialog.Builder(this).setTitle(R.string.photo_review_title)
                .setView(sample).setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.photo_review_use, (owner, which) -> {
                    if (!isDestroyed() && !isFinishing() && gallery == owner && session.confirm(candidate)) {
                        display();
                    }
                }).create();
        gallery = dialog;
        try {
            dialog.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
            dialog.setOnDismissListener(closed -> {
                session.cancel(candidate);
                if (gallery == closed) gallery = null;
            });
            dialog.show();
        } catch (RuntimeException unavailable) {
            session.cancel(candidate);
            gallery = null;
            message(R.string.tool_failed);
        }
    }

    static Bitmap decode(InputStream in) throws IOException {
        // Bound the encoded bytes and decode the very same bytes checked for dimensions.
        byte[] data = new byte[12 * 1024 * 1024 + 1];
        int size = 0;
        if (in == null) throw new IOException();
        while (size < data.length) {
            int n = in.read(data, size, data.length - size);
            if (n < 0) break;
            if (n == 0) throw new IOException();
            size += n;
        }
        if (size == data.length) throw new IOException();
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inJustDecodeBounds = true;
        BitmapFactory.decodeByteArray(data, 0, size, options);
        options.inSampleSize = PhotoFilter.sample(options.outWidth, options.outHeight);
        options.inJustDecodeBounds = false;
        Bitmap image = BitmapFactory.decodeByteArray(data, 0, size, options);
        Bitmap result = null;
        try {
            if (image == null || PhotoFilter.sample(image.getWidth(), image.getHeight()) != 1) {
                throw new IOException();
            }
            result = oriented(image, data, size);
            return result;
        } finally {
            // The freshly decoded bitmap belongs to this call until returned.
            // A distinct oriented result, or a rejection, leaves it unowned.
            if (image != null && image != result) image.recycle();
        }
    }

    private static Bitmap oriented(Bitmap image, byte[] data, int size) {
        // L3 M304 reads JPEG APP1 before the crop view. Do not reopen an external URI.
        if (size < 2 || data[0] != (byte) 0xff || data[1] != (byte) 0xd8) return image;
        PhotoOrientation value;
        try {
            ExifInterface exif = new ExifInterface(new ByteArrayInputStream(data, 0, size));
            value = PhotoOrientation.fromExif(exif.getAttributeInt(ExifInterface.TAG_ORIENTATION, 1));
        } catch (IOException | RuntimeException unreadable) {
            return image;
        }
        if (value == PhotoOrientation.NORMAL) return image;
        Matrix matrix = new Matrix();
        matrix.preRotate(value.degrees);
        if (value.mirrorX) matrix.postScale(-1, 1);
        return Bitmap.createBitmap(image, 0, 0, image.getWidth(), image.getHeight(), matrix, true);
    }

    private void filter(boolean warm) {
        Bitmap source = session.base();
        if (source == null) {
            message(R.string.photo_empty);
            return;
        }
        work(() -> {
            int width = source.getWidth(), height = source.getHeight();
            int[] pixels = new int[width * height];
            source.getPixels(pixels, 0, width, 0, 0, width, height);
            for (int i = 0; i < pixels.length; i++) pixels[i] = PhotoFilter.apply(pixels[i], warm);
            Bitmap output = Bitmap.createBitmap(pixels, width, height, Bitmap.Config.ARGB_8888);
            runOnUiThread(() -> {
                if (isDestroyed() || isFinishing()) return;
                if (session.filter(source, output)) display();
                else busy = false;
            });
        });
    }

    private interface Job { void run() throws IOException; }

    private void work(Job job) {
        busy = true;
        ForkJoinPool.commonPool().execute(() -> {
            try {
                job.run();
            } catch (IOException | RuntimeException | OutOfMemoryError unavailable) {
                runOnUiThread(() -> message(R.string.tool_failed));
            }
        });
    }

    private void display() {
        busy = false;
        if (isDestroyed() || isFinishing()) return;
        Bitmap image = session.shown();
        preview.setImageBitmap(image);
        if (image == null) message(R.string.photo_empty);
    }

    private void message(int label) {
        busy = false;
        if (!isDestroyed() && !isFinishing()) {
            Toast.makeText(getApplicationContext(), label, Toast.LENGTH_LONG).show();
        }
    }
}
