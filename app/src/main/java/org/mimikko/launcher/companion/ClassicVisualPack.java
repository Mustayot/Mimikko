package org.mimikko.launcher.companion;

import java.io.IOException;
import java.io.InputStream;
import java.util.Map;

/** Verified geometry for a backend. This type cannot provide voice, timing or readiness. */
final class ClassicVisualPack {
    private final ClassicVerifiedFiles files;
    // Identity only; a settled-paint receipt has no reference back to these files.
    final Object paintIdentity = new Object();
    final ClassicGeometry geometry;
    final ClassicPose.Definition pose;

    ClassicVisualPack(ClassicVerifiedFiles files, ClassicGeometry geometry) throws IOException {
        this.files = files;
        this.geometry = geometry;
        pose = loadPose(files, geometry.pose);
    }

    private static ClassicPose.Definition loadPose(ClassicVerifiedFiles files, String key)
            throws IOException {
        if (key == null) return null;
        if (files.size(key) > 512 * 1024) throw new IOException("Pose metadata exceeds supported size");
        try {
            return ClassicPose.Definition.parse(ClassicPack.decodeFile(files, key, new int[]{4096}));
        } catch (IllegalArgumentException invalid) {
            throw new IOException("Invalid declared pose", invalid);
        }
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
