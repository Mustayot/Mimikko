package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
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

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.concurrent.ForkJoinPool;

/** One ephemeral image. No gallery scan, persisted grant or write to the input URI. */
public final class PhotoActivity extends Activity {
    private static final int PICK = 1;
    private static final int CAMERA = 2;
    private static final int COPY = 3;
    private ImageView preview;
    private LinearLayout body;
    private Bitmap original, base, shown;
    private AlertDialog crop;
    private Uri selected;
    private boolean busy;

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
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
                    .setType("image/*"), PICK));
        }
        button(R.string.photo_file, () -> start(new Intent(Intent.ACTION_OPEN_DOCUMENT)
                .addCategory(Intent.CATEGORY_OPENABLE).putExtra(Intent.EXTRA_LOCAL_ONLY, true)
                .setType("image/*"), PICK));
        button(R.string.photo_capture, () -> start(new Intent(MediaStore.ACTION_IMAGE_CAPTURE), CAMERA));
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
        super.onDestroy();
    }

    private void button(int title, Runnable action) {
        Button button = new Button(this);
        button.setText(title);
        button.setOnClickListener(v -> { if (!busy) action.run(); });
        body.addView(button);
    }

    private void start(Intent intent, int code) {
        try {
            startActivityForResult(intent, code);
        } catch (RuntimeException unavailable) {
            message(R.string.tool_unavailable);
        }
    }

    @Override protected void onActivityResult(int code, int result, Intent intent) {
        super.onActivityResult(code, result, intent);
        if (result != RESULT_OK) return;
        try {
            if (intent == null) throw new IllegalArgumentException();
            if (code == CAMERA) {
                Object data = intent.getParcelableExtra("data");
                if (!(data instanceof Bitmap)) throw new IllegalArgumentException();
                Bitmap image = (Bitmap) data;
                if (PhotoFilter.sample(image.getWidth(), image.getHeight()) != 1) {
                    throw new IllegalArgumentException();
                }
                base = original = image.copy(Bitmap.Config.ARGB_8888, false);
                selected = null;
                display(original);
                return;
            }
            Uri uri = intent.getData();
            if (!DesktopTools.external(uri)) throw new IllegalArgumentException();
            if (code == PICK) {
                work(() -> {
                    Bitmap image = decode(uri);
                    runOnUiThread(() -> {
                        base = original = image;
                        selected = uri;
                        display(image);
                    });
                });
            } else if (code == COPY) {
                if (shown == null || uri.equals(selected)) throw new IllegalArgumentException();
                Bitmap copy = shown;
                work(() -> {
                    try (OutputStream out = getContentResolver().openOutputStream(uri, "wt")) {
                        if (out == null || !copy.compress(Bitmap.CompressFormat.PNG, 100, out)) {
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

    private Bitmap decode(Uri uri) throws IOException {
        // Bound the encoded bytes and decode the very same bytes checked for dimensions.
        byte[] data = new byte[12 * 1024 * 1024 + 1];
        int size = 0;
        try (InputStream in = getContentResolver().openInputStream(uri)) {
            if (in == null) throw new IOException();
            while (size < data.length) {
                int n = in.read(data, size, data.length - size);
                if (n < 0) break;
                if (n == 0) throw new IOException();
                size += n;
            }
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
        return image;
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
