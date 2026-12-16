package com.android.launcher3;

import android.content.ClipData;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.support.v4.content.FileProvider;

/** Only exact, staged backup copies; no path into the source shelf. */
public final class BackupShareProvider extends FileProvider {
    private static final String AUTHORITY = BuildConfig.APPLICATION_ID + ".backup_share";
    private static final String MIME = "application/octet-stream";

    static Intent chooser(Context context, BackupShare.Copy copy) {
        Uri uri = getUriForFile(context, AUTHORITY, copy.file());
        Intent send = new Intent(Intent.ACTION_SEND)
                .setType(MIME)
                .putExtra(Intent.EXTRA_STREAM, uri)
                .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
        send.setClipData(ClipData.newRawUri("", uri));
        return Intent.createChooser(send, context.getText(R.string.snapshot_device_share));
    }
}
