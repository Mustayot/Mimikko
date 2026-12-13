package com.android.launcher3;

import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.NoSuchFileException;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.security.GeneralSecurityException;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Arrays;

import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

/** Private candidate credential, not a legacy secret or an Android app lock. */
final class HiddenAppCredential {
    enum Mode { GESTURE, PIN }

    private static final byte VERSION = 1;
    private static final int SALT_BYTES = 16;
    private static final int HASH_BYTES = 32;
    private static final int LENGTH = 2 + SALT_BYTES + HASH_BYTES;
    private static final int ROUNDS = 600_000;
    private static final SecureRandom RANDOM = new SecureRandom();

    final Mode mode;
    private final byte[] record;

    private HiddenAppCredential(byte[] record) {
        this.record = record;
        mode = record[1] == 0 ? Mode.GESTURE : Mode.PIN;
    }

    static boolean valid(Mode mode, char[] code) {
        if (mode == Mode.PIN) {
            if (code.length != 4) return false;
            for (char c : code) if (c < '0' || c > '9') return false;
        } else {
            if (code.length < 3 || code.length > 9) return false;
            int used = 0;
            for (char c : code) {
                if (c < '1' || c > '9') return false;
                int bit = 1 << (c - '1');
                if ((used & bit) != 0) return false;
                used |= bit;
            }
        }
        return true;
    }

    static HiddenAppCredential create(Mode mode, char[] code) throws GeneralSecurityException {
        byte[] record = new byte[LENGTH];
        byte[] salt = new byte[SALT_BYTES];
        RANDOM.nextBytes(salt);
        byte[] hash = derive(salt, code);
        record[0] = VERSION;
        record[1] = (byte) (mode == Mode.PIN ? 1 : 0);
        System.arraycopy(salt, 0, record, 2, SALT_BYTES);
        System.arraycopy(hash, 0, record, 2 + SALT_BYTES, HASH_BYTES);
        Arrays.fill(hash, (byte) 0);
        return new HiddenAppCredential(record);
    }

    boolean matches(Mode attempt, char[] code) throws GeneralSecurityException {
        if (mode != attempt || !valid(attempt, code)) return false;
        byte[] hash = derive(Arrays.copyOfRange(record, 2, 2 + SALT_BYTES), code);
        try {
            return MessageDigest.isEqual(Arrays.copyOfRange(record, 2 + SALT_BYTES, LENGTH), hash);
        } finally {
            Arrays.fill(hash, (byte) 0);
        }
    }

    private static byte[] derive(byte[] salt, char[] code) throws GeneralSecurityException {
        PBEKeySpec spec = new PBEKeySpec(code, salt, ROUNDS, HASH_BYTES * 8);
        try {
            return SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256")
                    .generateSecret(spec).getEncoded();
        } finally {
            spec.clearPassword();
        }
    }

    static boolean same(HiddenAppCredential first, HiddenAppCredential second) {
        return first == second || (first != null && second != null
                && MessageDigest.isEqual(first.record, second.record));
    }

    static final class Store {
        private final Path path;

        Store(Path path) {
            this.path = path;
        }

        HiddenAppCredential read() throws IOException {
            try (InputStream input = Files.newInputStream(path)) {
                byte[] record = new byte[LENGTH];
                for (int i = 0; i < LENGTH; i++) {
                    int b = input.read();
                    if (b < 0) throw new IOException("Incomplete credential");
                    record[i] = (byte) b;
                }
                if (input.read() != -1 || record[0] != VERSION || record[1] < 0 || record[1] > 1) {
                    throw new IOException("Unknown credential record");
                }
                return new HiddenAppCredential(record);
            } catch (NoSuchFileException missing) {
                return null;
            }
        }

        boolean replace(HiddenAppCredential expected, HiddenAppCredential next) throws IOException {
            // The app has one process. Serialize rechecks across overlapping screen instances.
            synchronized (Store.class) {
                if (!same(expected, read())) return false;
                Path staging = Files.createTempFile(path.getParent(), "hidden-apps-", ".tmp");
                try {
                    try (FileOutputStream output = new FileOutputStream(staging.toFile())) {
                        output.write(next.record);
                        output.getFD().sync();
                    }
                    Files.move(staging, path, StandardCopyOption.ATOMIC_MOVE,
                            StandardCopyOption.REPLACE_EXISTING);
                    return true;
                } finally {
                    Files.deleteIfExists(staging);
                }
            }
        }
    }
}
