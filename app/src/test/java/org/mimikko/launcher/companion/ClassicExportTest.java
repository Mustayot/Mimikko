package org.mimikko.launcher.companion;

import org.junit.Test;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Random;

import static org.junit.Assert.*;

public final class ClassicExportTest {
    // Public SHA-256 test vector, not character material.
    private static final String ABC =
            "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad";

    @Test public void trustsOnlyExactNamedFilesFromTheOwnerSnapshot() throws Exception {
        Path dir = Files.createTempDirectory("classic-approved-files-");
        Path approved = dir.resolve("readable");
        Path unrelated = dir.resolve("unrelated");
        try {
            Files.write(approved, new byte[] {97, 98, 99});
            Files.write(unrelated, new byte[] {1, 2, 3});
            Map<String, ClassicExport.FilePin> source = new LinkedHashMap<>();
            source.put("meta.json", new ClassicExport.FilePin(approved.toFile(), ABC));
            ClassicExport.Fileset files = new ClassicExport.Fileset(source);
            source.clear();
            assertEquals(Map.of("meta.json", approved.toFile()), files.verify());
        } finally {
            Files.deleteIfExists(approved);
            Files.deleteIfExists(unrelated);
            Files.deleteIfExists(dir);
        }
    }

    @Test public void rejectsChangedBytesBeforePreparingAndAllowsAnExplicitUnchangedRetry() throws Exception {
        Path approved = Files.createTempFile("classic-input-", ".tmp");
        try {
            ClassicExport.Fileset files = new ClassicExport.Fileset(Map.of("meta.json",
                    new ClassicExport.FilePin(approved.toFile(), ABC)));
            Files.write(approved, new byte[] {97, 98, 100});
            assertThrows(IOException.class, files::verify);
            Files.write(approved, new byte[] {97, 98, 99});
            assertEquals(approved.toFile(), files.verify().get("meta.json"));
            Files.delete(approved);
            assertThrows(IOException.class, files::verify);
        } finally {
            Files.deleteIfExists(approved);
        }
    }

    @Test public void rejectsUnpinnedOrOutsideLogicalKeys() throws Exception {
        Path path = Files.createTempFile("classic-input-", ".tmp");
        try {
            assertThrows(IllegalArgumentException.class,
                    () -> new ClassicExport.FilePin(path.toFile(), "not-a-fingerprint"));
            ClassicExport.FilePin file = new ClassicExport.FilePin(path.toFile(), ABC);
            for (String key : Arrays.asList("../meta.json", "/meta.json", "skins//x",
                    "skins\\x", "skins/./x", "skins/../x")) {
                assertThrows(IllegalArgumentException.class,
                        () -> new ClassicExport.Fileset(Map.of(key, file)));
            }
        } finally {
            Files.deleteIfExists(path);
        }
    }

    @Test public void samplesEligibleIdleAndVoicedTapWithoutAdvancingRandomOrJoiningRows() {
        ClassicSession.Order idle = new ClassicSession.Order(1, 500, null, null, "idle", 1, 1);
        ClassicSession.Order complete = new ClassicSession.Order(2, 500, "voice", "lip", "tap", 1, 1);
        ClassicSession.Order noLip = new ClassicSession.Order(2, 500, "voice", null, "tap", 1, 1);
        ClassicSession.Order noVoice = new ClassicSession.Order(2, 500, null, "lip", "tap", 1, 1);
        Random untouched = new Random() {
            @Override public int nextInt(int bound) { throw new AssertionError("Owner evidence must not consume a choice"); }
        };
        ClassicActions selected = new ClassicActions(Arrays.asList(
                row("idle", "zh", "name", idle), row("tap_face", "zh", "name", noLip),
                row("tap_face", "zh", "name", noVoice), row("tap_face", "ja", "name", complete),
                row("tap_face", "zh", "", complete), row("tap_hand", "zh", "name", complete)),
                "export", "zh", 1, "name", untouched);
        assertFalse(selected.hasQualificationTracks("tap_face"));
        assertTrue(selected.hasQualificationTracks("tap_hand"));
        assertFalse(selected.hasQualificationTracks("tap_missing"));
        assertFalse(selected.hasQualificationTracks("idle"));
        ClassicActions noIdle = new ClassicActions(Arrays.asList(row("tap_hand", "zh", "name", complete)),
                "export", "zh", 1, "name", untouched);
        assertFalse(noIdle.hasQualificationTracks("tap_hand"));
    }

    private static ClassicActions.Row row(String action, String language, String salutation,
            ClassicSession.Order tracks) {
        return new ClassicActions.Row(action, "export", language, 1, salutation, tracks);
    }
}
