package org.mimikko.launcher.companion;

import java.io.IOException;
import java.io.InputStream;
import java.util.Map;

/** Verified geometry for a backend. This type cannot provide voice, timing or readiness. */
final class ClassicVisualPack {
    private final ClassicVerifiedFiles files;
    final ClassicGeometry geometry;

    ClassicVisualPack(ClassicVerifiedFiles files, ClassicGeometry geometry) {
        this.files = files;
        this.geometry = geometry;
    }

    static ClassicVisualPack prepare(ClassicVerifiedFiles files, String skin, String color)
            throws IOException {
        String descriptor = ClassicGeometry.settingKey(skin, color);
        Map<String, Object> index = ClassicPack.decodeIndex(files, descriptor::equals);
        return new ClassicVisualPack(files, new ClassicGeometry(index, skin, color));
    }

    InputStream open(String key) { return files.open(key); }
    int size(String key) { return files.size(key); }
    int readAt(String key, long position, byte[] buffer, int offset, int length) {
        return files.readAt(key, position, buffer, offset, length);
    }
}
