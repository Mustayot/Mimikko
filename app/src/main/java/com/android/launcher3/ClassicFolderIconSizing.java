package com.android.launcher3;

/** The held native M163 icon factor, fitted to the closed folder's available square. */
public final class ClassicFolderIconSizing {
    private ClassicFolderIconSizing() {}

    public static int preview(Launcher launcher, int width, int height) {
        int requested = launcher.desktopIconSizing().scaleIcon(launcher.getDeviceProfile().iconSizePx);
        // The create animation can ask before the FolderIcon receives its first measurement.
        int widthLimit = width > 0 ? width : requested;
        return Math.max(1, Math.min(requested, Math.min(widthLimit, height)));
    }
}
