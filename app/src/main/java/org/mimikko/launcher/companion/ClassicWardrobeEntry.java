package org.mimikko.launcher.companion;

import android.view.View;

/** A local character or apparel entry on the owning My Assistant page, not a second renderer or catalog. */
public interface ClassicWardrobeEntry {
    enum Row { OUTFIT, COLOR, ASSISTANT }

    interface Owner {
        View source();
        boolean current();
        boolean leaveForApply();
    }

    boolean openAppearance(Row row, Owner owner);
    void closeAppearance(Owner owner);
}
