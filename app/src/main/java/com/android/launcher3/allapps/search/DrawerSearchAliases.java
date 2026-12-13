package com.android.launcher3.allapps.search;

import android.annotation.TargetApi;
import android.os.Build;

import java.util.Locale;
import java.util.function.Function;
import java.util.function.Supplier;

/** Phonetic aliases for visible Han titles, independent of the direct title matcher. */
final class DrawerSearchAliases {
    private static final int FIRST_ICU_SDK = 29;
    private final int sdk;
    private final Supplier<Function<String, String>> open;
    private Function<String, String> romanize;
    private boolean attempted;

    DrawerSearchAliases() {
        this(Build.VERSION.SDK_INT, DrawerSearchAliases::openAndroidRomanizer);
    }

    DrawerSearchAliases(int sdk, Supplier<Function<String, String>> open) {
        this.sdk = sdk;
        this.open = open;
    }

    boolean supportsAliases() {
        return sdk >= FIRST_ICU_SDK && (!attempted || romanize != null);
    }

    String alias(String title) {
        if (!supportsAliases() || !containsHan(title)) return "";
        try {
            if (!attempted) {
                attempted = true;
                romanize = open.get();
            }
            if (romanize == null) return "";
            String value = romanize.apply(title);
            return value == null ? "" : compact(value);
        } catch (IllegalArgumentException unavailable) {
            return "";
        }
    }

    static String query(String typed) {
        if (typed == null) return "";
        for (int i = 0; i < typed.length(); i++) {
            char c = typed.charAt(i);
            // Check before case conversion: even non-ASCII lookalikes stay direct-only.
            if (c != ' ' && (c < '!' || c > '~')) return "";
        }
        return compact(typed);
    }

    static boolean matches(String query, String alias) {
        if (query.isEmpty() || alias.length() < query.length()) return false;
        if (alias.contains(query)) return true;
        int found = 0;
        for (int i = 0; i < alias.length(); i++) {
            if (alias.charAt(i) == query.charAt(found) && ++found == query.length()) return true;
        }
        return false;
    }

    static boolean containsHan(String title) {
        if (title == null) return false;
        for (int i = 0; i < title.length();) {
            int cp = title.codePointAt(i);
            if (Character.UnicodeScript.of(cp) == Character.UnicodeScript.HAN) return true;
            i += Character.charCount(cp);
        }
        return false;
    }

    private static String compact(String text) {
        return text.replace(" ", "").toLowerCase(Locale.ROOT);
    }

    private static Function<String, String> openAndroidRomanizer() {
        return Build.VERSION.SDK_INT >= FIRST_ICU_SDK ? Api29.open() : null;
    }

    @TargetApi(FIRST_ICU_SDK)
    private static final class Api29 {
        static Function<String, String> open() {
            android.icu.text.Transliterator icu =
                    android.icu.text.Transliterator.getInstance("Han-Latin; Latin-ASCII");
            return icu::transliterate;
        }
    }
}
