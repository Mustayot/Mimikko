package org.mimikko.launcher.planner;

import android.content.ClipData;
import android.content.ContentResolver;
import android.content.Intent;
import android.net.Uri;
import android.os.CancellationSignal;
import android.os.ParcelFileDescriptor;
import android.system.Os;
import android.system.OsConstants;

import java.io.FilterInputStream;
import java.io.IOException;
import java.nio.channels.FileChannel;
import java.nio.channels.FileLock;
import java.util.Arrays;
import java.util.Locale;

/** Temporary use of one explicitly selected external document. No persist, delete, or share. */
final class NotebookBackupDocuments {
    static Uri selected(Intent result, boolean writing, String ownPackage) {
        if (result == null) return null;
        int needed = Intent.FLAG_GRANT_READ_URI_PERMISSION
                | (writing ? Intent.FLAG_GRANT_WRITE_URI_PERMISSION : 0);
        if ((result.getFlags() & needed) != needed) return null;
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

    static void create(ContentResolver resolver, Uri uri, byte[] bytes, CancellationSignal cancel) throws Exception {
        // CREATE_DOCUMENT is deliberately not a replace action. Never request a truncating descriptor.
        ParcelFileDescriptor output = resolver.openFileDescriptor(uri, "rw", cancel);
        if (output == null) throw new IOException("Cannot open Notes destination");
        try (ParcelFileDescriptor.AutoCloseOutputStream stream = new ParcelFileDescriptor.AutoCloseOutputStream(output)) {
            if (!OsConstants.S_ISREG(Os.fstat(output.getFileDescriptor()).st_mode)) {
                throw new IOException("Cannot verify empty Notes destination");
            }
            FileChannel channel = stream.getChannel();
            try (FileLock lock = channel.tryLock()) {
                if (lock == null || channel.size() != 0) throw new IOException("Notes destination is not empty");
                cancel.throwIfCanceled();
                channel.position(0);
                stream.write(bytes);
                stream.flush();
                stream.getFD().sync();
            }
        }
        if (!Arrays.equals(bytes, read(resolver, uri, cancel).encode())) {
            throw new IOException("Notes backup could not be verified");
        }
    }

    private NotebookBackupDocuments() { }
}
