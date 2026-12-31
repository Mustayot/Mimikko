package com.android.launcher3;

import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

/** Only app-generated names immediately inside this cache directory, never caller paths. */
final class CaptureFile {
    private static final String NAME =
            "[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}\\.(jpg|mp4)";
    static final long MAX_VIDEO_BYTES = 32L * 1024 * 1024;
    static final int MAX_VIDEO_SECONDS = 60;

    private CaptureFile() {}

    private static File directory(File cache) throws IOException {
        if (cache == null) throw new IOException();
        File root = new File(cache.getCanonicalFile(), "camera-capture");
        if (!root.equals(root.getCanonicalFile())) throw new IOException();
        return root;
    }

    static File create(File cache) throws IOException {
        return create(cache, ".jpg");
    }

    static File createVideo(File cache) throws IOException {
        return create(cache, ".mp4");
    }

    private static File create(File cache, String extension) throws IOException {
        File root = directory(cache);
        if (!root.isDirectory() && !root.mkdir() && !root.isDirectory()) throw new IOException();
        File file = new File(root, UUID.randomUUID() + extension);
        if (!file.createNewFile()) throw new IOException();
        return file;
    }

    static boolean valid(String name) {
        return name != null && name.matches(NAME);
    }

    static boolean validStill(String name) {
        return valid(name) && name.endsWith(".jpg");
    }

    static boolean validVideo(String name) {
        return valid(name) && name.endsWith(".mp4");
    }

    static File find(File cache, String name) throws IOException {
        if (!valid(name)) return null;
        File file = new File(directory(cache), name);
        return file.isFile() && file.equals(file.getCanonicalFile()) ? file : null;
    }

    static List<File> expired(File cache, File pending, long now) throws IOException {
        List<File> abandoned = new ArrayList<>();
        String[] names = directory(cache).list();
        if (names != null) {
            for (String name : names) {
                File file = find(cache, name);
                if (file != null && !file.equals(pending) && now - file.lastModified() > 86400000L) {
                    abandoned.add(file);
                }
            }
        }
        return abandoned;
    }
}
