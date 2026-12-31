package com.android.launcher3;

import android.content.ContentResolver;
import android.content.res.AssetFileDescriptor;
import android.graphics.Bitmap;
import android.media.MediaMetadataRetriever;
import android.net.Uri;
import android.os.CancellationSignal;

import java.io.IOException;
import java.io.FileDescriptor;
import java.io.FileInputStream;
import java.util.Locale;

/** Read a bounded poster from the granted file descriptor, never a URL or playback session. */
final class FeedbackVideoPoster {
    final Bitmap bitmap;
    final long durationMs;

    private FeedbackVideoPoster(Bitmap bitmap, long durationMs) {
        this.bitmap = bitmap;
        this.durationMs = durationMs;
    }

    static FeedbackVideoPoster read(ContentResolver resolver, Uri uri, CancellationSignal signal,
            int edge) throws IOException {
        FeedbackVideoPoster pending = null;
        try {
            try (AssetFileDescriptor fd = resolver.openAssetFileDescriptor(uri, "r", signal)) {
                if (fd == null || fd.getLength() <= 0) throw new IOException();
                pending = inspect(fd.getFileDescriptor(), fd.getStartOffset(), fd.getLength(), signal, edge, false);
            }
            signal.throwIfCanceled();
            FeedbackVideoPoster accepted = pending;
            pending = null;
            return accepted;
        } finally {
            if (pending != null) pending.bitmap.recycle();
        }
    }

    static FeedbackVideoPoster capture(FileInputStream input, int edge) throws IOException {
        long length = input.getChannel().size();
        if (length <= 0 || length > CaptureFile.MAX_VIDEO_BYTES) throw new IOException();
        return inspect(input.getFD(), 0, length, new CancellationSignal(), edge, true);
    }

    private static FeedbackVideoPoster inspect(FileDescriptor fd, long offset, long length,
            CancellationSignal signal, int edge, boolean captured) throws IOException {
        Bitmap frame = null;
        try {
            long duration;
            MediaMetadataRetriever reader = new MediaMetadataRetriever();
            try {
                signal.throwIfCanceled();
                reader.setDataSource(fd, offset, length);
                if (!"yes".equals(reader.extractMetadata(MediaMetadataRetriever.METADATA_KEY_HAS_VIDEO))) {
                    throw new IOException();
                }
                duration = Long.parseLong(reader.extractMetadata(MediaMetadataRetriever.METADATA_KEY_DURATION));
                int width = Integer.parseInt(reader.extractMetadata(MediaMetadataRetriever.METADATA_KEY_VIDEO_WIDTH));
                int height = Integer.parseInt(reader.extractMetadata(MediaMetadataRetriever.METADATA_KEY_VIDEO_HEIGHT));
                if (duration < 0 || width <= 0 || height <= 0 || (captured
                        && (duration == 0 || duration > CaptureFile.MAX_VIDEO_SECONDS * 1000L
                        || width > 4096 || height > 4096))) throw new IOException();
                int max = Math.max(edge, Math.max(width, height));
                signal.throwIfCanceled();
                frame = reader.getScaledFrameAtTime(0, MediaMetadataRetriever.OPTION_CLOSEST_SYNC,
                        Math.max(1, (int) ((long) edge * width / max)),
                        Math.max(1, (int) ((long) edge * height / max)));
                if (frame == null || frame.getWidth() > edge || frame.getHeight() > edge) throw new IOException();
            } finally {
                reader.release();
            }
            signal.throwIfCanceled();
            FeedbackVideoPoster result = new FeedbackVideoPoster(frame, duration);
            frame = null;
            return result;
        } finally {
            if (frame != null) frame.recycle();
        }
    }

    static String time(long millis) {
        long seconds = millis / 1000;
        return (seconds >= 3600 ? String.format(Locale.ROOT, "%02d:", seconds / 3600) : "")
                + String.format(Locale.ROOT, "%02d:%02d", (seconds / 60) % 60, seconds % 60);
    }
}
