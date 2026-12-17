package org.mimikko.launcher.companion;

import android.content.Context;

import java.io.IOException;
import java.lang.reflect.Constructor;
import java.lang.reflect.Modifier;
import java.nio.file.Path;

/** A local source is a build capability, not an original playback receipt. */
final class ClassicRuntime {
    interface Provider {
        ClassicExport.ApprovedCatalog load(Path appFiles) throws IOException;
    }

    // The isolated offline debug build alone can stage this reviewed source file. No code
    // is loaded from the app-file snapshot, and checking capability must not initialize it.
    private static final String REVIEWED_PROVIDER =
            "org.mimikko.launcher.companion.LocalOriginalCatalog";
    private static final Constructor<? extends Provider> ORIGINAL_SOURCE = packagedSource();

    private ClassicRuntime() {}

    private static Constructor<? extends Provider> packagedSource() {
        try {
            Class<? extends Provider> type = Class.forName(REVIEWED_PROVIDER, false,
                    ClassicRuntime.class.getClassLoader()).asSubclass(Provider.class);
            Constructor<? extends Provider> factory = type.getDeclaredConstructor();
            if (Modifier.isAbstract(type.getModifiers()) || Modifier.isPrivate(factory.getModifiers())) {
                return null;
            }
            return factory;
        } catch (ReflectiveOperationException | ClassCastException | SecurityException | LinkageError absent) {
            return null;
        }
    }

    static boolean configured() { return ORIGINAL_SOURCE != null; }

    static ClassicReadiness.Prepared load(Context app) throws IOException {
        if (!configured()) return null;
        Path appFiles = app.getFilesDir().toPath();
        Provider source;
        try {
            source = ORIGINAL_SOURCE.newInstance();
        } catch (ReflectiveOperationException | LinkageError failure) {
            throw new IOException("Reviewed local catalog source could not start");
        }
        ClassicExport.ApprovedCatalog catalog = source.load(appFiles);
        if (catalog == null) throw new IOException("Reviewed local catalog source did not supply a catalog");
        return catalog.loadSelected(new ClassicSelectionStore(appFiles.resolve("classic-selection")));
    }
}
