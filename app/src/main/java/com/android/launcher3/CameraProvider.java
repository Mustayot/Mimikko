package com.android.launcher3;

import android.content.ClipData;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.provider.MediaStore;
import android.support.v4.content.FileProvider;

import java.io.File;
import java.io.IOException;
import java.util.concurrent.ForkJoinPool;

/** Private FileProvider with one cache subdirectory. No persistent or prefix grant. */
public final class CameraProvider extends FileProvider {
    static final String AUTHORITY = BuildConfig.APPLICATION_ID + ".capture";
    private static final int GRANTS = Intent.FLAG_GRANT_READ_URI_PERMISSION
            | Intent.FLAG_GRANT_WRITE_URI_PERMISSION;

    private static Uri uri(String name) {
        return new Uri.Builder().scheme("content").authority(AUTHORITY)
                .appendPath("shot").appendPath(name).build();
    }

    static Intent request(Context context, File file) {
        Uri output = getUriForFile(context, AUTHORITY, file);
        if (!output.equals(uri(file.getName()))) throw new IllegalArgumentException();
        Intent intent = new Intent(MediaStore.ACTION_IMAGE_CAPTURE)
                .putExtra(MediaStore.EXTRA_OUTPUT, output).addFlags(GRANTS);
        intent.setClipData(ClipData.newRawUri("", output));
        return intent;
    }

    static boolean revoke(Context context, String name) {
        if (!CaptureFile.valid(name)) return false;
        try {
            context.revokeUriPermission(uri(name), GRANTS);
            return true;
        } catch (RuntimeException denied) {
            return false;
        }
    }

    static void discard(Context context, File file) {
        if (file != null) {
            revoke(context, file.getName());
            file.delete(); // A later studio visit also reaps abandoned files.
        }
    }

    static void reap(Context app, File pending) {
        ForkJoinPool.commonPool().execute(() -> {
            try {
                for (File file : CaptureFile.expired(app.getCacheDir(), pending,
                        System.currentTimeMillis())) {
                    discard(app, file);
                }
            } catch (IOException | RuntimeException unavailable) {
                // Never broaden the search when the private cache is unavailable.
            }
        });
    }
}
