package org.mimikko.launcher.planner;

import android.content.ClipData;
import android.content.ContentResolver;
import android.content.Intent;
import android.net.Uri;
import android.os.CancellationSignal;
import android.os.ParcelFileDescriptor;

import java.io.FilterInputStream;
import java.io.IOException;
import java.util.Locale;

/** Read-only use of one explicitly selected external document. No persist, write, or delete. */
final class NotebookBackupDocuments {
    static Uri selected(Intent result, String ownPackage) {
        if (result == null) return null;
        if ((result.getFlags() & Intent.FLAG_GRANT_READ_URI_PERMISSION) == 0) return null;
        Uri uri = result.getData();
        ClipData clip = result.getClipData();
        if (clip != null) {
            if (clip.getItemCount() != 1) return null;
            Uri item = clip.getItemAt(0).getUri();
            if (item == null || (uri != null && !uri.equals(item))) return null;
            uri = item;
        }
        if (uri == null || uri.toString().length() > 2048 || !"content".equals(uri.getScheme())
                || uri.getEncodedQuery() != null || uri.getEncodedFragment() != null) return null;
        String authority = uri.getEncodedAuthority();
        if (authority == null || !authority.matches("[A-Za-z0-9._-]+")) return null;
        String lower = authority.toLowerCase(Locale.ROOT);
        String own = ownPackage.toLowerCase(Locale.ROOT);
        return lower.equals(own) || lower.startsWith(own + ".") ? null : uri;
    }

    static NotebookArchive read(ContentResolver resolver, Uri uri, CancellationSignal cancel) throws IOException {
        ParcelFileDescriptor input = resolver.openFileDescriptor(uri, "r", cancel);
        if (input == null) throw new IOException("Cannot open Notes backup");
        try (FilterInputStream stream = new FilterInputStream(new ParcelFileDescriptor.AutoCloseInputStream(input)) {
            @Override public int read(byte[] buffer, int start, int length) throws IOException {
                cancel.throwIfCanceled();
                return super.read(buffer, start, length);
            }
        }) {
            return NotebookArchive.read(stream);
        }
    }

    private NotebookBackupDocuments() { }
}
