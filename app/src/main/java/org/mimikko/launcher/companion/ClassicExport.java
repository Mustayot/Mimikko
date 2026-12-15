package org.mimikko.launcher.companion;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.LinkOption;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.Random;
import java.util.regex.Pattern;

/** Explicit handoff of a qualified, immutable original export from the opt-in owner. */
final class ClassicExport {
    private static final Pattern KEY_PART = Pattern.compile("[a-zA-Z0-9_.-]+");
    private static final Pattern SHA256 = Pattern.compile("[a-f0-9]{64}");

    static final class FilePin {
        final File file;
        final String digest;

        FilePin(File file, String sha256) {
            this.file = Objects.requireNonNull(file);
            if (sha256 == null || !SHA256.matcher(sha256).matches()) {
                throw new IllegalArgumentException("Missing SHA-256");
            }
            digest = sha256;
        }
    }

    static final class Fileset {
        private final Map<String, FilePin> files;

        Fileset(Map<String, FilePin> files) {
            Map<String, FilePin> snapshot = new LinkedHashMap<>();
            for (Map.Entry<String, FilePin> entry : files.entrySet()) {
                for (String part : entry.getKey().split("/", -1)) {
                    if (!KEY_PART.matcher(part).matches() || part.equals(".") || part.equals("..")) {
                        throw new IllegalArgumentException("Invalid export key");
                    }
                }
                snapshot.put(entry.getKey(), Objects.requireNonNull(entry.getValue()));
            }
            if (snapshot.isEmpty()) throw new IllegalArgumentException("Empty export");
            this.files = Collections.unmodifiableMap(snapshot);
        }

        // On the worker before parsing. The owner keeps these bytes immutable through release;
        // digests detect the wrong export, not mutations by another writer after verification.
        Map<String, File> verify() throws IOException {
            Map<String, File> verified = new LinkedHashMap<>();
            for (Map.Entry<String, FilePin> entry : files.entrySet()) {
                FilePin declared = entry.getValue();
                Path path = declared.file.toPath();
                if (!Files.isRegularFile(path, LinkOption.NOFOLLOW_LINKS)
                        || !declared.digest.equals(sha256(path))) {
                    throw new IOException("Original export integrity check failed");
                }
                verified.put(entry.getKey(), declared.file);
            }
            return Collections.unmodifiableMap(verified);
        }
    }

    interface Backend {
        ClassicReadiness.Prepared bind(ClassicPack pack, String witnessedTap);
    }

    static final class Variant {
        final ClassicAppearance look;
        final String outfit;
        final String color;
        final Fileset files;
        final String witnessedTap;
        final Backend backend;

        Variant(ClassicAppearance look, String outfit, String color, Fileset files,
                String witnessedTap, Backend backend) {
            this.look = Objects.requireNonNull(look);
            this.outfit = outfit;
            this.color = color;
            this.files = Objects.requireNonNull(files);
            this.witnessedTap = ClassicAppearance.checkedId(witnessedTap);
            if (!this.witnessedTap.startsWith("tap_")) throw new IllegalArgumentException("Expected tap action");
            this.backend = Objects.requireNonNull(backend);
        }
    }

    private ClassicExport() {}

    /**
     * Assemble the exact release, source order and shared voice profile. This does not qualify a
     * pack or register it. Only the isolated owner with independent provenance and playback
     * evidence may supply this catalog to ClassicRuntime. There is no discovery or user importer.
     */
    static ClassicWardrobe catalog(String release, ClassicAppearance originalDefault,
            ClassicVoiceProfile profile, List<Variant> variants) {
        Objects.requireNonNull(profile);
        List<ClassicWardrobe.Choice> choices = new ArrayList<>();
        for (Variant variant : variants) {
            choices.add(new ClassicWardrobe.Choice(variant.look, variant.outfit, variant.color, () -> {
                ClassicPack pack = new ClassicPack(variant.files.verify(), variant.look.skin,
                        variant.look.color, profile.language, profile.level, profile.salutation, new Random());
                if (!variant.look.equals(pack.variant.appearance)
                        || !pack.actions.hasQualificationTracks(variant.witnessedTap)) {
                    throw new IOException("Original export does not match its appearance and action evidence");
                }
                ClassicReadiness.Prepared prepared = variant.backend.bind(pack, variant.witnessedTap);
                if (prepared == null || !profile.equals(prepared.voiceProfile())) {
                    throw new IOException("Runtime did not bind the original profile");
                }
                return prepared;
            }));
        }
        return new ClassicWardrobe(release, choices, originalDefault);
    }

    private static String sha256(Path path) throws IOException {
        MessageDigest digest;
        try {
            digest = MessageDigest.getInstance("SHA-256");
        } catch (NoSuchAlgorithmException unavailable) {
            throw new IOException("SHA-256 unavailable", unavailable);
        }
        byte[] buffer = new byte[8192];
        try (InputStream input = Files.newInputStream(path, LinkOption.NOFOLLOW_LINKS)) {
            for (int n; (n = input.read(buffer)) != -1;) digest.update(buffer, 0, n);
        }
        char[] hex = new char[64];
        char[] digits = "0123456789abcdef".toCharArray();
        int index = 0;
        for (byte value : digest.digest()) {
            hex[index++] = digits[(value >>> 4) & 15];
            hex[index++] = digits[value & 15];
        }
        return new String(hex);
    }
}
