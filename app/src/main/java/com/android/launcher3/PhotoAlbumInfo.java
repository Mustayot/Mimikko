package com.android.launcher3;

import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.database.Cursor;
import android.net.Uri;
import android.os.CancellationSignal;
import android.os.Process;
import android.provider.MediaStore;
import android.provider.OpenableColumns;

/** Optional metadata on one specifically granted item; never a collection/folder query. */
final class PhotoAlbumInfo {
    final String name, folderKey, folderName;

    private PhotoAlbumInfo(String name, String folderKey, String folderName) {
        this.name = name;
        this.folderKey = folderKey;
        this.folderName = folderName;
    }

    static boolean granted(Activity owner, Uri item) {
        try {
            return owner.checkUriPermission(item, Process.myPid(), Process.myUid(),
                    Intent.FLAG_GRANT_READ_URI_PERMISSION) == PackageManager.PERMISSION_GRANTED;
        } catch (RuntimeException unavailable) {
            return false;
        }
    }

    static PhotoAlbumInfo read(Activity owner, Uri item, CancellationSignal signal) {
        if (signal.isCanceled() || !granted(owner, item)) return new PhotoAlbumInfo(null, null, null);
        // Documents and picker providers can expose only the single grant's display name.
        // MediaStore's image bucket columns are available before scoped storage (API 27/28).
        if (MediaStore.AUTHORITY.equals(item.getAuthority())) {
            PhotoAlbumInfo bucket = query(owner, item, true, signal);
            if (bucket != null) return bucket;
        }
        PhotoAlbumInfo label = query(owner, item, false, signal);
        return label == null ? new PhotoAlbumInfo(null, null, null) : label;
    }

    private static PhotoAlbumInfo query(Activity owner, Uri item, boolean media, CancellationSignal signal) {
        if (signal.isCanceled() || !granted(owner, item)) return null;
        String title = OpenableColumns.DISPLAY_NAME;
        String bucket = MediaStore.Images.ImageColumns.BUCKET_ID;
        String label = MediaStore.Images.ImageColumns.BUCKET_DISPLAY_NAME;
        String[] columns = media ? new String[]{title, bucket, label} : new String[]{title};
        try (Cursor cursor = owner.getContentResolver().query(item, columns, null, null, null, signal)) {
            if (cursor == null || !cursor.moveToFirst()) return null;
            String id = media ? value(cursor, bucket) : null;
            String folder = media ? value(cursor, label) : null;
            // Do not conflate an unlabelled or provider-anonymous bucket with a real folder.
            return new PhotoAlbumInfo(value(cursor, title), id != null && folder != null ? id : null,
                    id != null ? folder : null);
        } catch (RuntimeException unavailable) {
            return null;
        }
    }

    private static String value(Cursor cursor, String column) {
        int index = cursor.getColumnIndex(column);
        if (index < 0 || cursor.isNull(index)) return null;
        String text = cursor.getString(index);
        if (text == null) return null;
        // Names are display metadata, never a path, query argument, log entry or persisted value.
        text = text.replaceAll("\\p{C}", " ").trim();
        return text.isEmpty() ? null : text.substring(0, Math.min(text.length(), 120));
    }
}
