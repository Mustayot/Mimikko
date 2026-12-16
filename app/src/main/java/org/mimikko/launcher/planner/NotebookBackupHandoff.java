package org.mimikko.launcher.planner;

import android.content.ClipData;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;

import com.android.launcher3.BackupShareProvider;
import com.android.launcher3.R;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;

import static java.nio.file.LinkOption.NOFOLLOW_LINKS;

/** The same private share-provider root as device backup, with only a read grant to one staged copy. */
final class NotebookBackupHandoff {
    static Intent chooser(Context context, File copy) throws IOException {
        Path root = context.getCacheDir().getCanonicalFile().toPath().resolve("backup-share");
        Path file = copy.getCanonicalFile().toPath();
        Path slot = file.getParent();
        if (slot == null || !root.equals(slot.getParent()) || !slot.getFileName().toString().matches("notes-[A-Za-z0-9_-]{1,64}")
                || !"Notes.mnb".equals(file.getFileName().toString())
                || !Files.isDirectory(root, NOFOLLOW_LINKS) || !Files.isDirectory(slot, NOFOLLOW_LINKS)
                || !Files.isRegularFile(copy.toPath(), NOFOLLOW_LINKS)) throw new IOException();
        Uri uri = BackupShareProvider.getUriForFile(context, context.getPackageName() + ".backup_share", copy);
        Intent send = new Intent(Intent.ACTION_SEND).setType("application/octet-stream")
                .putExtra(Intent.EXTRA_STREAM, uri).addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
        send.setClipData(ClipData.newRawUri("", uri));
        return Intent.createChooser(send, context.getText(R.string.notes_backup_share));
    }

    private NotebookBackupHandoff() { }
}
