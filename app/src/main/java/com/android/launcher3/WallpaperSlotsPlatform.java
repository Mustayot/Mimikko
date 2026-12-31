package com.android.launcher3;

import android.app.WallpaperManager;
import android.content.ClipData;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import android.os.CancellationSignal;
import android.os.ParcelFileDescriptor;

import java.io.ByteArrayInputStream;
import java.io.OutputStream;
import java.util.Arrays;
import java.io.IOException;
import java.util.Locale;

/** Explicit, read-only Android picker and explicit HOME-only platform effect. */
final class WallpaperSlotsPlatform {
    private WallpaperSlotsPlatform() { }

    static Intent pick() {
        return new Intent(Intent.ACTION_OPEN_DOCUMENT).addCategory(Intent.CATEGORY_OPENABLE)
                .setType("image/*").putExtra(Intent.EXTRA_LOCAL_ONLY, true)
                .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
    }

    static Intent gallery() {
        return new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_APP_GALLERY);
    }

    static Uri selected(Intent receipt, String ownPackage) {
        if (receipt == null || (receipt.getFlags() & Intent.FLAG_GRANT_READ_URI_PERMISSION) == 0) return null;
        Uri uri = receipt.getData();
        ClipData clip = receipt.getClipData();
        if (clip != null) {
            if (clip.getItemCount() != 1) return null;
            Uri one = clip.getItemAt(0).getUri();
            if (one == null || (uri != null && !uri.equals(one))) return null;
            uri = one;
        }
        if (uri == null || uri.toString().length() > 2048 || !"content".equals(uri.getScheme())
                || uri.getEncodedQuery() != null || uri.getEncodedFragment() != null) return null;
        String authority = uri.getEncodedAuthority();
        if (authority == null || !authority.matches("[A-Za-z0-9._-]+")) return null;
        String lower = authority.toLowerCase(Locale.ROOT);
        String own = ownPackage.toLowerCase(Locale.ROOT);
        return lower.equals(own) || lower.startsWith(own + ".") ? null : uri;
    }

    static Bitmap read(ContentResolver resolver, Uri uri, CancellationSignal cancel,
            WallpaperCenterCrop target) throws IOException {
        ParcelFileDescriptor source = resolver.openFileDescriptor(uri, "r", cancel);
        if (source == null) throw new IOException();
        try (ParcelFileDescriptor.AutoCloseInputStream stream =
                     new ParcelFileDescriptor.AutoCloseInputStream(source)) {
            return WallpaperImportDecode.decode(stream, target);
        }
    }

    // Match the original API: quality 100 is lossy before Android Q, lossless from Q.
    @SuppressWarnings("deprecation")
    static byte[] normalize(Bitmap image) throws IOException {
        CappedOutput output = new CappedOutput();
        boolean encoded = image.compress(Bitmap.CompressFormat.WEBP, 100, output);
        if (output.overflow) throw new TooLarge();
        if (!encoded || output.used == 0) throw new IOException("Wallpaper encoding failed");
        return Arrays.copyOf(output.bytes, output.used);
    }

    /** Also detect overflow if the native encoder catches a stream exception. */
    static final class TooLarge extends IOException { }

    private static final class CappedOutput extends OutputStream {
        final byte[] bytes = new byte[WallpaperSlotStore.MAX_IMAGE];
        int used;
        boolean overflow;

        private void reserve(int count) throws IOException {
            if (overflow || count > bytes.length - used) {
                overflow = true;
                throw new TooLarge();
            }
        }

        @Override public void write(int value) throws IOException {
            reserve(1);
            bytes[used++] = (byte) value;
        }

        @Override public void write(byte[] data, int offset, int length) throws IOException {
            if (offset < 0 || length < 0 || offset > data.length - length) throw new IndexOutOfBoundsException();
            reserve(length);
            System.arraycopy(data, offset, bytes, used, length);
            used += length;
        }
    }

    static Bitmap preview(byte[] imageBytes) throws IOException {
        return PhotoActivity.decode(new ByteArrayInputStream(imageBytes));
    }

    static int currentSystemId(Context context) {
        WallpaperManager manager = WallpaperManager.getInstance(context);
        if (manager == null) throw new IllegalStateException("Wallpaper unavailable");
        return manager.getWallpaperId(WallpaperManager.FLAG_SYSTEM);
    }

    static int applyHome(Context context, byte[] imageBytes, WallpaperSlotStore.MutationFence fence)
            throws IOException {
        WallpaperManager manager = WallpaperManager.getInstance(context);
        if (manager == null || !manager.isWallpaperSupported() || !manager.isSetWallpaperAllowed()) {
            throw new IOException("Android policy does not allow changing wallpaper");
        }
        // No FLAG_LOCK request, OS backup permission, readback or fallback.
        try (ByteArrayInputStream input = new ByteArrayInputStream(imageBytes)) {
            // Policy queries cross Binder; recheck the live owner after them, at the actual OS edge.
            fence.check();
            return manager.setStream(input, null, false, WallpaperManager.FLAG_SYSTEM);
        }
    }
}
