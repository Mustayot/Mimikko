package com.mimikko.recovery;

/**
 * New Java written against the archived application.
 *
 * It exists to answer one question at the dex level: can a class compiled here in 2026
 * live next to the archived dex and call into it? The class touches no Android API, so it
 * compiles on a host without an SDK, and it references exactly one archived class by the
 * descriptor that class has in the archived dex.
 *
 * The reference is compiled against a compile-only stub generated from the smali index
 * (`java-recovery.py stub`), which is never packaged: at run time `def/ath` resolves to
 * the archived class, not to the stub.
 */
public final class RecoveryProbe {

    /** Mirrors the archived constant so a mismatch is visible instead of silent. */
    public static final String EXPECTED_BASE_URL = "https://api3.mimikko.cn";

    private RecoveryProbe() {
    }

    /** Reads an archived `public static final String` field through the real descriptor. */
    public static String archivedBaseUrl() {
        return def.ath.bIW;
    }

    /** Reads an archived `public static` boolean field. */
    public static boolean archivedDebugFlag() {
        return def.ath.bIT;
    }

    /** Pure local logic, so the dex carries code that is provably not a stub. */
    public static String describe(String baseUrl, boolean debug) {
        StringBuilder out = new StringBuilder("base=").append(baseUrl)
                .append(" debug=").append(debug)
                .append(" expected=").append(EXPECTED_BASE_URL);
        return out.toString();
    }

    public static String report() {
        return describe(archivedBaseUrl(), archivedDebugFlag());
    }
}
