package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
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

/** Review explicitly selected sources, then edit one ephemeral image. */
public final class PhotoActivity extends Activity {
    private static final int PICK = 1;
    private static final int CAMERA = 2;
    private static final int COPY = 3;
    private static final String PICKING = "photo.pending.picker";
    private static final String CAPTURE = "photo.pending.capture";
    private File pending;
    private ImageView preview;
    private LinearLayout body;
    private Bitmap original, base, shown;
    private AlertDialog crop;
    private PhotoReviewDialog review;
    private Uri selected;
    private boolean busy, picking;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        if (state != null) {
            picking = state.getBoolean(PICKING);
            String name = state.getString(CAPTURE);
            if (name != null) {
                try {
                    pending = CaptureFile.find(getCacheDir(), name);
                } catch (IOException | RuntimeException unavailable) {
                    // Never accept an alternative output supplied by a caller.
                }
                if (pending == null) {
                    CameraProvider.revoke(this, name);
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
                    .putExtra(Intent.EXTRA_LOCAL_ONLY, true)
                    .setType("image/*"), PICK));
        }
        button(R.string.photo_file, () -> start(new Intent(Intent.ACTION_OPEN_DOCUMENT)
                .addCategory(Intent.CATEGORY_OPENABLE).putExtra(Intent.EXTRA_LOCAL_ONLY, true)
                .putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true).setType("image/*"), PICK));
        button(R.string.photo_capture, this::capture);
        button(R.string.photo_square, () -> {
            if (shown == null) {
                message(R.string.photo_empty);
                return;
            }
            crop = SquareCropView.open(this, shown, result -> {
                base = result;
                display(result);
            }, dismissed -> {
                if (crop == dismissed) crop = null;
            });
        });
        button(R.string.photo_gray, () -> filter(false));
        button(R.string.photo_warm, () -> filter(true));
        button(R.string.photo_reset, () -> {
            base = original;
            display(original);
        });
        button(R.string.photo_copy, () -> {
            if (shown == null) {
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

    @Override protected void onDestroy() {
        if (crop != null) crop.dismiss();
        if (review != null) review.close();
        if (isFinishing()) CameraProvider.discard(this, pending);
        pending = null;
        super.onDestroy();
    }

    @Override protected void onSaveInstanceState(Bundle state) {
        if (picking) state.putBoolean(PICKING, true);
        if (pending != null) state.putString(CAPTURE, pending.getName());
        super.onSaveInstanceState(state);
    }

    private void capture() {
        try {
            pending = CaptureFile.create(getCacheDir());
            startActivityForResult(CameraProvider.request(this, pending), CAMERA);
        } catch (IOException | RuntimeException unavailable) {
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
                    file.delete();
                }
                runOnUiThread(() -> {
                    base = original = image;
                    selected = null;
                    display(image);
                });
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
            if (!busy && !picking && pending == null && review == null) action.run();
        });
        body.addView(button);
    }

    private void start(Intent intent, int code) {
        if (code == PICK) picking = true;
        try {
            startActivityForResult(intent, code);
        } catch (RuntimeException unavailable) {
            if (code == PICK) picking = false;
            message(R.string.tool_unavailable);
        }
    }

    @Override protected void onActivityResult(int code, int result, Intent intent) {
        super.onActivityResult(code, result, intent);
        if (code == CAMERA) {
            captured(result);
            return;
        }
        if (code == PICK) {
            boolean expected = picking;
            picking = false;
            if (expected && result == RESULT_OK && !busy && pending == null && review == null
                    && !isFinishing() && !isDestroyed()) openReview(intent);
            return;
        }
        if (code != COPY || result != RESULT_OK || pending != null) return;
        try {
            if (intent == null) throw new IllegalArgumentException();
            Uri uri = intent.getData();
            if (!DesktopTools.external(uri) || shown == null || uri.equals(selected)) {
                throw new IllegalArgumentException();
            }
            Bitmap copy = shown;
            work(() -> {
                try (OutputStream out = getContentResolver().openOutputStream(uri, "wt")) {
                    if (out == null || !copy.compress(Bitmap.CompressFormat.PNG, 100, out)) {
                        throw new IOException();
                    }
                }
                runOnUiThread(() -> message(R.string.tool_saved));
            });
        } catch (RuntimeException | OutOfMemoryError unavailable) {
            message(R.string.tool_failed);
        }
    }

    private void openReview(Intent result) {
        try {
            List<Uri> sources = PhotoReviewSelection.read(result);
            PhotoReviewDialog current = new PhotoReviewDialog(this, sources, source -> {
                try (InputStream input = getContentResolver().openInputStream(source)) {
                    return decode(input);
                }
            }, (source, image) -> {
                base = original = image;
                selected = source;
                display(image);
            }, dismissed -> {
                if (review == dismissed) review = null;
            });
            review = current;
            current.show();
        } catch (RuntimeException | OutOfMemoryError unavailable) {
            if (review != null) review.close();
            message(R.string.photo_review_rejected);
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
        if (image == null || PhotoFilter.sample(image.getWidth(), image.getHeight()) != 1) {
            throw new IOException();
        }
        return oriented(image, data, size);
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
        Bitmap source = base;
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
            runOnUiThread(() -> display(output));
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

    private void display(Bitmap image) {
        busy = false;
        if (isDestroyed() || isFinishing()) return;
        shown = image;
        preview.setImageBitmap(image);
        if (image == null) message(R.string.photo_empty);
    }

    private void message(int label) {
        busy = false;
        Toast.makeText(getApplicationContext(), label, Toast.LENGTH_LONG).show();
    }
}
