package org.mimikko.launcher.companion;

import android.content.Context;

import java.io.IOException;
import java.nio.file.Path;

/** The ordinary build has no qualified original pair. A fixture is never one. */
final class ClassicRuntime {
    private interface Provider {
        ClassicExport.ApprovedCatalog load(Path appFiles) throws IOException;
    }

    // Wire only a separately reviewed ClassicExport.catalog using a guarded opt-in backend.
    // No approved matched original export has passed preparation and playback here.
    private static final Provider ORIGINAL_SOURCE = null;

    private ClassicRuntime() {}

    static boolean configured() { return ORIGINAL_SOURCE != null; }

    static ClassicReadiness.Prepared load(Context app) throws IOException {
        Path appFiles = app.getFilesDir().toPath();
        ClassicExport.ApprovedCatalog catalog = qualifiedCatalog(appFiles);
        if (catalog == null) return null;
        return catalog.loadSelected(new ClassicSelectionStore(appFiles.resolve("classic-selection")));
    }

    private static ClassicExport.ApprovedCatalog qualifiedCatalog(Path appFiles) throws IOException {
        return ORIGINAL_SOURCE == null ? null : ORIGINAL_SOURCE.load(appFiles);
    }
}
