package org.mimikko.launcher.companion;

import android.content.Context;

import com.android.launcher3.BuildConfig;

import java.io.IOException;
import java.nio.file.Path;
import java.util.List;

/** Ordinary runtime entry; only the isolated reviewed catalog debug profile supplies a pin. */
final class ClassicRuntime {
    private ClassicRuntime() {}

    static boolean configured() {
        return BuildConfig.DEBUG && ClassicVerifiedFiles.validDigest(BuildConfig.CLASSIC_ORIGINAL_CATALOG_SHA256);
    }

    static ClassicReadiness.Prepared load(Context app) throws IOException {
        if (!configured()) return null;
        Path appFiles = app.getFilesDir().toPath();
        ClassicExport.ApprovedCatalog catalog = ClassicReviewedCatalog.load(appFiles,
                BuildConfig.CLASSIC_ORIGINAL_CATALOG_SHA256, ClassicRuntime::backend);
        return catalog == null ? null
                : catalog.loadSelected(new ClassicSelectionStore(appFiles.resolve("classic-selection")));
    }

    private static ClassicExport.Backend backend(List<ClassicActionTiming.Band> schedule) throws IOException {
        // The fixed class is compiled into the private debug profile, never selected by the catalog.
        try {
            Class<?> renderer = Class.forName("org.mimikko.launcher.companion.ClassicGles");
            Object built = renderer.getDeclaredMethod("exportBackend", List.class, boolean.class)
                    .invoke(null, schedule, true);
            if (built instanceof ClassicExport.Backend) return (ClassicExport.Backend) built;
        } catch (ReflectiveOperationException | LinkageError unavailable) {
            throw new IOException("Local Classic renderer unavailable", unavailable);
        }
        throw new IOException("Local Classic renderer unavailable");
    }
}
