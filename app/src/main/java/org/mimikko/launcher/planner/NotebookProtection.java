package org.mimikko.launcher.planner;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Base64;

import java.security.GeneralSecurityException;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;

import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

/** Local Notebook UI credential. It is not encryption of the app's private journal. */
final class NotebookProtection {
    private static final String VERIFIER = "verifier-v1", SALT = "salt-v1", NEXT = "next-lock";
    private static final String TRIES = "failed-attempts", WAIT = "until";
    private static final String PREFIX = "lock:";
    private static final int ITERATIONS = 120_000;
    private final SharedPreferences settings;

    NotebookProtection(Context context) {
        settings = context.getSharedPreferences("notebook-protection", Context.MODE_PRIVATE);
    }

    long lockRevision() { return settings.getLong(NEXT, 0); }

    boolean configured() { return settings.contains(VERIFIER); }

    NotebookLockIndex index() {
        Map<String, Long> locks = new HashMap<>();
        for (Map.Entry<String, ?> row : settings.getAll().entrySet()) {
            if (!row.getKey().startsWith(PREFIX)) continue;
            if (!(row.getValue() instanceof Long) || (Long) row.getValue() <= 0) {
                throw new IllegalStateException("Invalid Notebook lock record");
            }
            locks.put(row.getKey().substring(PREFIX.length()), (Long) row.getValue());
        }
        return new NotebookLockIndex(locks);
    }

    void lock(String target, char[] setupPin) {
        if (index().contains(target)) throw new IllegalStateException();
        SharedPreferences.Editor editor = settings.edit();
        if (!configured()) {
            if (!valid(setupPin)) throw new IllegalArgumentException();
            byte[] salt = new byte[16];
            new SecureRandom().nextBytes(salt);
            byte[] verifier = derive(setupPin, salt);
            try {
                editor.putString(SALT, Base64.encodeToString(salt, Base64.NO_WRAP))
                        .putString(VERIFIER, Base64.encodeToString(verifier, Base64.NO_WRAP));
            } finally {
                Arrays.fill(verifier, (byte) 0);
            }
        } else if (setupPin != null) {
            throw new IllegalStateException("Notebook PIN already set");
        }
        long id = Math.addExact(lockRevision(), 1);
        commit(editor.putLong(NEXT, id).putLong(PREFIX + target, id));
    }

    void unlock(String target) {
        if (!index().contains(target)) throw new IllegalStateException();
        commit(settings.edit().remove(PREFIX + target));
    }

    boolean verify(char[] pin) {
        if (!valid(pin) || !configured()) return false;
        long now = System.currentTimeMillis();
        if (settings.getLong(WAIT, 0) > now) return false;
        byte[] salt = Base64.decode(settings.getString(SALT, ""), Base64.NO_WRAP);
        byte[] expected = Base64.decode(settings.getString(VERIFIER, ""), Base64.NO_WRAP);
        if (salt.length != 16 || expected.length != 32) throw new IllegalStateException("Invalid Notebook verifier");
        byte[] result = derive(pin, salt);
        boolean good = MessageDigest.isEqual(result, expected);
        Arrays.fill(expected, (byte) 0);
        Arrays.fill(result, (byte) 0);
        int attempts = good ? 0 : Math.min(5, settings.getInt(TRIES, 0) + 1);
        commit(settings.edit().putInt(TRIES, attempts).putLong(WAIT, attempts < 5 ? 0 : now + 30_000));
        return good;
    }

    static boolean valid(char[] pin) {
        if (pin == null || pin.length != 4) return false;
        for (char digit : pin) if (digit < '0' || digit > '9') return false;
        return true;
    }

    private static byte[] derive(char[] pin, byte[] salt) {
        PBEKeySpec input = new PBEKeySpec(pin, salt, ITERATIONS, 256);
        try {
            return SecretKeyFactory.getInstance("PBKDF2WithHmacSHA256").generateSecret(input).getEncoded();
        } catch (GeneralSecurityException failed) {
            throw new IllegalStateException(failed);
        } finally {
            input.clearPassword();
        }
    }

    private static void commit(SharedPreferences.Editor editor) {
        if (!editor.commit()) throw new IllegalStateException("Notebook lock write failed");
    }
}
