package com.android.launcher3;

import android.content.Context;
import com.android.launcher3.DesktopSnapshot.Options;

/** The visual settings are independent of desktop grid and pin placement. */
final class DesktopIconPreferences {
    private DesktopIconPreferences() {}

    static DesktopIconSizing read(Context context) {
        Options values = DesktopStore.visual(context, Options.ICON | Options.LABEL);
        return new DesktopIconSizing(values.value(Options.ICON, 100), values.value(Options.LABEL, 100));
    }

    static void write(Context context, DesktopIconSizing before, DesktopIconSizing after) {
        Options edited = Options.EMPTY;
        if (before.iconPercent != after.iconPercent) edited = edited.with(Options.ICON, after.iconPercent);
        if (before.labelPercent != after.labelPercent) edited = edited.with(Options.LABEL, after.labelPercent);
        if (edited.mask != 0) DesktopStore.setOptions(context, edited);
    }
}
