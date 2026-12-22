package org.mimikko.launcher.companion;

import org.junit.Test;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.Map;

import static org.junit.Assert.*;

public final class ClassicVerifiedFilesTest {
    static final String ABC = "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad";
    private static final ClassicVerifiedFiles.Pin PIN = new ClassicVerifiedFiles.Pin(3, ABC);

    @Test public void rejectsMissingWrongAndChangedBytesButSnapshotIsNotReopened() throws Exception {
        Path app = Files.createTempDirectory("classic-verified-");
        Path area = Files.createDirectory(app.resolve("classic-verified-work"));
        Path release = Files.createDirectory(area.resolve("test"));
        Path file = release.resolve("meta.json");
        try {
            Map<String, ClassicVerifiedFiles.Pin> pins = Collections.singletonMap("meta.json", PIN);
            assertThrows(IOException.class, () -> ClassicVerifiedFiles.read(app, "test", pins));
            Files.write(file, new byte[] {97, 98, 100});
            assertThrows(IOException.class, () -> ClassicVerifiedFiles.read(app, "test", pins));
            Files.write(file, new byte[] {97, 98, 99, 0});
            assertThrows(IOException.class, () -> ClassicVerifiedFiles.read(app, "test", pins));
            Files.write(file, new byte[] {97, 98, 99});
            ClassicVerifiedFiles snapshot = ClassicVerifiedFiles.read(app, "test", pins);
            Files.write(file, new byte[] {97, 98, 100});
            byte[] target = new byte[4];
            assertEquals(2, snapshot.readAt("meta.json", 1, target, 1, 3));
            assertEquals(98, target[1]);
            assertEquals(99, target[2]);
            assertEquals(-1, snapshot.readAt("meta.json", 3, target, 0, 2));
            assertEquals(97, snapshot.open("meta.json").read());
        } finally {
            Files.deleteIfExists(file);
            Files.delete(release);
            Files.delete(area);
            Files.delete(app);
        }
    }

    @Test public void signedHistoricalProfilesDoNotInterchangeOrAcceptUnknownRelease() throws Exception {
        Map<String, ClassicVerifiedFiles.Pin> pins = new LinkedHashMap<>();
        for (String key : new String[]{"a.moc", "a.physics.json", "a.hitarea.json",
                "b/b.model.json", "b/textures/c.png", "b/textures/a.png", "b/textures/d.png"}) {
            pins.put("skins/a/" + key, PIN);
        }
        String formula = "historical-formula-geometry-v1";
        String four = "historical-four-atlas-geometry-v1";
        ClassicVerifiedFiles.OpenGeometry bytes = key -> new java.io.ByteArrayInputStream(new byte[]{97,98,99});
        assertEquals(7, ClassicVerifiedFiles.historicalGeometry(formula, pins, bytes).keys().size());
        assertThrows(IOException.class, () -> ClassicVerifiedFiles.historicalGeometry(four, pins, bytes));
        pins.put("skins/a/b/textures/b.png", PIN);
        assertEquals(8, ClassicVerifiedFiles.historicalGeometry(four, pins, bytes).keys().size());
        assertThrows(IOException.class, () -> ClassicVerifiedFiles.historicalGeometry(formula, pins, bytes));
        assertThrows(IOException.class, () -> ClassicVerifiedFiles.historicalGeometry("other", pins, bytes));
        assertThrows(IOException.class, () -> ClassicVerifiedFiles.historicalGeometry(four, pins,
                key -> new java.io.ByteArrayInputStream(new byte[]{97,98,100})));
    }

    @Test public void refusesUnscopedKeysAndUnsupportedPayloadKinds() {
        for (String key : new String[] {"../meta.json", "/meta.json", "skins//x.png", "skins/./x.png",
                "skins/../x.png", "skins\\x.png", "anything.zip", "nested/a/b/c/d/x.png"}) {
            assertThrows(IllegalArgumentException.class,
                    () -> ClassicVerifiedFiles.pins(Collections.singletonMap(key, PIN)));
        }
    }

    @Test public void boundsIndividualFilesManifestCountAndCombinedMemoryBeforeOpeningAnything() {
        assertThrows(IllegalArgumentException.class, () -> ClassicVerifiedFiles.pins(
                Collections.singletonMap("meta.json", new ClassicVerifiedFiles.Pin(2_000_000, ABC))));
        Map<String, ClassicVerifiedFiles.Pin> manifest = new LinkedHashMap<>();
        for (int i = 0; i < 801; i++) manifest.put("x" + i + ".mtn", PIN);
        assertThrows(IllegalArgumentException.class, () -> ClassicVerifiedFiles.pins(manifest));
        manifest.clear();
        for (int i = 0; i < 10; i++) manifest.put("x" + i + ".png",
                new ClassicVerifiedFiles.Pin(8 * 1024 * 1024, ABC));
        assertThrows(IllegalArgumentException.class, () -> ClassicVerifiedFiles.pins(manifest));
    }
}
