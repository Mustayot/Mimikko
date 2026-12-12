package org.mimikko.launcher.discover;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.NoSuchFileException;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;

/** One app-private record. The Home UI serializes access, never a profile or a backup. */
final class WallpaperFile {
    private final Path file;

    WallpaperFile(Path directory) {
        file = directory.resolve("home-scene");
    }

    Catalog.History read() throws IOException {
        try {
            if (Files.size(file) > 256) throw new IllegalArgumentException("Unexpected history");
            return Catalog.History.read(new String(Files.readAllBytes(file), StandardCharsets.UTF_8));
        } catch (NoSuchFileException firstUse) {
            return Catalog.History.read(null);
        }
    }

    void save(Catalog.History history) throws IOException {
        // A process exit before rename leaves the previous selection intact.
        Path next = file.resolveSibling("home-scene.tmp");
        Files.write(next, history.encode().getBytes(StandardCharsets.UTF_8));
        Files.move(next, file, StandardCopyOption.ATOMIC_MOVE, StandardCopyOption.REPLACE_EXISTING);
    }
}
