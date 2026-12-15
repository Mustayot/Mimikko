package org.mimikko.launcher.companion;

import android.content.Context;

import java.io.IOException;
import java.nio.file.Path;

/** The ordinary build has no qualified original pair. A fixture is never one. */
final class ClassicRuntime {
    private ClassicRuntime() {}

    static ClassicReadiness.Prepared load(Context app) throws IOException {
        Path appFiles = app.getFilesDir().toPath();
        ClassicExport.ApprovedCatalog catalog = qualifiedCatalog(appFiles);
        if (catalog == null) return null;
        return catalog.loadSelected(new ClassicSelectionStore(appFiles.resolve("classic-selection")));
    }

    private static ClassicExport.ApprovedCatalog qualifiedCatalog(Path appFiles) throws IOException {
        // Wire only a separately reviewed ClassicExport.catalog and its guarded opt-in backend.
        // No approved matched original export has passed preparation and playback here.
        return null;
    }
}
