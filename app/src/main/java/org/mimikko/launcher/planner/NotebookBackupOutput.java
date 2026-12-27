package org.mimikko.launcher.planner;

import android.app.Activity;
import android.content.ClipData;
import android.content.ContentResolver;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.net.Uri;
import android.os.CancellationSignal;
import android.os.ParcelFileDescriptor;
import android.provider.DocumentsContract;

import java.io.IOException;
import java.io.OutputStream;
import java.util.List;
import java.util.Locale;

/** One user-selected, write-only SAF destination. The Notes import path remains read-only. */
final class NotebookBackupOutput {
    interface Admission { void verify() throws IOException; }

    static Intent picker(Activity owner) {
        Intent request = new Intent(Intent.ACTION_CREATE_DOCUMENT)
                .addCategory(Intent.CATEGORY_OPENABLE)
                .putExtra(Intent.EXTRA_LOCAL_ONLY, true)
                .putExtra(Intent.EXTRA_TITLE, "Notes.mnb")
                .setType("application/octet-stream")
                .addFlags(Intent.FLAG_GRANT_WRITE_URI_PERMISSION);
        ResolveInfo resolved = owner.getPackageManager().resolveActivity(request,
                PackageManager.MATCH_DEFAULT_ONLY | PackageManager.MATCH_SYSTEM_ONLY);
        ActivityInfo picker = resolved == null ? null : resolved.activityInfo;
        if (picker == null || !picker.exported || !picker.enabled || picker.applicationInfo == null
                || (picker.applicationInfo.flags
                        & (ApplicationInfo.FLAG_SYSTEM | ApplicationInfo.FLAG_UPDATED_SYSTEM_APP)) == 0) {
            return null;
        }
        return request.setClassName(picker.packageName, picker.name);
    }

    static Uri selected(Activity owner, Intent receipt) {
        if (receipt == null || (receipt.getFlags() & Intent.FLAG_GRANT_WRITE_URI_PERMISSION) == 0) return null;
        Uri uri = receipt.getData();
        if (uri == null || !"content".equals(uri.getScheme()) || uri.toString().length() > 2048
                || uri.getEncodedQuery() != null || uri.getEncodedFragment() != null) return null;
        ClipData clip = receipt.getClipData();
        if (clip != null && (clip.getItemCount() != 1 || !uri.equals(clip.getItemAt(0).getUri()))) return null;
        String authority = uri.getEncodedAuthority();
        if (authority == null || !authority.matches("[A-Za-z0-9._-]+")) return null;
        String lower = authority.toLowerCase(Locale.ROOT);
        String own = owner.getPackageName().toLowerCase(Locale.ROOT);
        if (lower.equals(own) || lower.startsWith(own + ".")) return null;
        List<String> path = uri.getPathSegments();
        if (path.size() != 2 || !"document".equals(path.get(0)) || path.get(1).isEmpty()
                || !DocumentsContract.isDocumentUri(owner, uri)) return null;
        return uri;
    }

    static void write(ContentResolver resolver, Uri uri, byte[] bytes, CancellationSignal cancel,
            Admission admission) throws IOException {
        if (bytes.length == 0 || bytes.length > NotebookArchive.MAX_BYTES) throw new IOException();
        cancel.throwIfCanceled();
        admission.verify();
        ParcelFileDescriptor descriptor = resolver.openFileDescriptor(uri, "wt", cancel);
        if (descriptor == null) throw new IOException("Cannot open Notes backup destination");
        try (OutputStream stream = new ParcelFileDescriptor.AutoCloseOutputStream(descriptor)) {
            // Resolution can block in a document provider. Do not let an old lock revision, or a
            // retired owner, disclose bytes when it returns. No provider call holds Planner's lock.
            for (int offset = 0; offset < bytes.length; ) {
                admission.verify();
                cancel.throwIfCanceled();
                int count = Math.min(8192, bytes.length - offset);
                stream.write(bytes, offset, count);
                offset += count;
            }
            cancel.throwIfCanceled();
        }
        admission.verify();
    }

    private NotebookBackupOutput() { }
}
