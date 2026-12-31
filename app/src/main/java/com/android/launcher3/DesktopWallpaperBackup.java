package com.android.launcher3;

import android.app.KeyguardManager;
import android.content.Context;
import android.graphics.Bitmap;
import java.io.IOException;

/** M159–M161 current app-applied image only. No legacy backup, system pixels or deck state. */
final class DesktopWallpaperBackup {
    private DesktopWallpaperBackup() {}

    private static WallpaperSlotStore store(Context context) {
        return new WallpaperSlotStore(context.getNoBackupFilesDir().toPath());
    }

    static DesktopSnapshot capture(Context context) throws IOException {
        return DesktopSnapshot.wallpaper(store(context).backupCurrent(
                () -> WallpaperSlotsPlatform.currentSystemId(context)));
    }

    static int review(Context context, DesktopSnapshot snapshot) throws IOException {
        Bitmap image = WallpaperSlotsPlatform.preview(snapshot.wallpaperBytes());
        try {
            if (image.getWidth() <= 0 || image.getHeight() <= 0
                    || Math.max(image.getWidth(), image.getHeight()) > 1024) {
                throw new IOException("Unsupported backed wallpaper");
            }
        } finally {
            image.recycle();
        }
        return WallpaperSlotsPlatform.currentSystemId(context);
    }

    static void apply(Context context, DesktopSnapshot snapshot, int reviewedId,
            WallpaperSlotStore.MutationFence live) throws IOException {
        WallpaperSlotStore.MutationFence foreground = () -> {
            live.check();
            KeyguardManager lock = context.getSystemService(KeyguardManager.class);
            if (lock == null || lock.isDeviceLocked()) throw new WallpaperSlotStore.Interrupted();
            live.check();
        };
        store(context).applyBackup(snapshot.wallpaperBytes(), reviewedId,
                () -> WallpaperSlotsPlatform.currentSystemId(context), foreground,
                (imageBytes, edge) -> WallpaperSlotsPlatform.applyHome(context, imageBytes, edge));
    }
}
