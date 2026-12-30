package com.android.launcher3;

import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.Arrays;
import java.util.Date;
import java.util.Locale;

/** Immutable M161 choices made before asking Android for a local output document. */
final class LocalBackupRequest {
    private static final String SUFFIX = ".mmd";
    private static final int MAX_NAME_BYTES = 240;

    final String name;
    final String documentTitle;
    final int sections;

    LocalBackupRequest(String name, int sections) {
        this(name, sections, false);
    }

    static LocalBackupRequest managed(String name, int sections) {
        return new LocalBackupRequest(name, sections, true);
    }

    private LocalBackupRequest(String name, int sections, boolean managed) {
        if (!validName(name) || !(managed ? validManagedSections(sections) : validSections(sections))) {
            throw new IllegalArgumentException();
        }
        this.name = name;
        this.sections = sections;
        int start = name.length() - SUFFIX.length();
        documentTitle = start >= 0 && name.regionMatches(true, start, SUFFIX, 0, SUFFIX.length())
                ? name : name + SUFFIX;
    }

    static String suggestedName(Date localTime) {
        return new SimpleDateFormat("yyyy-MM-dd HH.mm.ss", Locale.CHINA).format(localTime);
    }

    static boolean validSections(int sections) {
        return sections != 0 && (sections & ~(DesktopSnapshot.BOTH | DesktopSnapshot.WALLPAPER)) == 0;
    }

    static boolean validManagedSections(int sections) {
        return sections != 0 && (sections & ~(DesktopSnapshot.BOTH | DesktopSnapshot.WALLPAPER
                | DesktopSnapshot.NOTES)) == 0;
    }

    static boolean validName(String name) {
        if (name == null || name.isEmpty() || name.length() > MAX_NAME_BYTES
                || ".".equals(name) || "..".equals(name)
                || name.getBytes(StandardCharsets.UTF_8).length > MAX_NAME_BYTES) return false;
        boolean visible = false;
        for (int i = 0; i < name.length();) {
            int c = name.codePointAt(i);
            if (Character.isISOControl(c) || c == '/' || c == '\\'
                    || (c >= Character.MIN_SURROGATE && c <= Character.MAX_SURROGATE)) return false;
            visible |= !Character.isWhitespace(c) && !Character.isSpaceChar(c)
                    && Character.getType(c) != Character.FORMAT;
            i += Character.charCount(c);
        }
        return visible;
    }

    interface Stream<T> {
        T open() throws IOException;
    }

    static void export(DesktopSnapshot snapshot, Stream<OutputStream> destination,
            Stream<InputStream> readback) throws IOException {
        byte[] expected = snapshot.encode();
        try (OutputStream out = destination.open()) {
            if (out == null) throw new IOException();
            out.write(expected);
        }
        try (InputStream in = readback.open()) {
            if (in == null || !Arrays.equals(expected, DesktopSnapshot.read(in).encode())) {
                throw new IOException();
            }
        }
    }
}
