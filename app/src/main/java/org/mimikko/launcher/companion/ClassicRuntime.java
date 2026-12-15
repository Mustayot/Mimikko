package org.mimikko.launcher.companion;

import android.content.Context;

import java.io.IOException;

/** The ordinary build has no qualified original pair. A fixture is never one. */
final class ClassicRuntime {
    private ClassicRuntime() {}

    static ClassicReadiness.Prepared load(Context app) throws IOException {
        ClassicWardrobe catalog = qualifiedCatalog();
        if (catalog == null) return null;
        return catalog.loadSelected(new ClassicSelectionStore(
                app.getFilesDir().toPath().resolve("classic-selection")));
    }

    private static ClassicWardrobe qualifiedCatalog() {
        // Wire only a revision-pinned ClassicExport.catalog and its guarded opt-in backend.
        // No approved matched original export has passed preparation and playback here.
        return null;
    }
}
