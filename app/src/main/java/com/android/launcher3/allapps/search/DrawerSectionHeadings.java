package com.android.launcher3.allapps.search;

import android.icu.text.AlphabeticIndex;

import java.util.Locale;
import java.util.function.Function;
import java.util.function.Supplier;

/** The localized P4 rail. This changes section labels, never the app or profile identity. */
public final class DrawerSectionHeadings {
    private AlphabeticIndex.ImmutableIndex<Object> mandarin;

    public static boolean usesPinyin(Locale locale) {
        if (locale == null) return false;
        switch (locale.getCountry()) {
            case "CN":
            case "HK":
            case "TW":
            case "MO":
                return true;
            default:
                return false;
        }
    }

    public String heading(String trimmedTitle, Locale locale, Supplier<String> nativeHeading) {
        if (!trimmedTitle.isEmpty()) {
            char first = trimmedTitle.charAt(0);
            char letter = first == '\u3007' ? 'L'
                    : first >= '\u4E00' && first <= '\u9FA5' ? hanInitial(first) : 0;
            if (letter != 0) return usesPinyin(locale) ? String.valueOf(letter) : "#";
        }
        String label = nativeHeading.get();
        return "\u2026".equals(label) || "\u2219".equals(label) ? "#" : label;
    }

    private char hanInitial(char first) {
        String leading = String.valueOf(first);
        Function<String, String> original = ClassicDrawerPinyin.open();
        if (original != null) {
            // A qualified map is authoritative, including a character it maps to itself.
            return initial(original.apply(leading));
        }
        // API 24+ public ICU index, only as a local fallback for a leading BMP Han character.
        if (mandarin == null) {
            mandarin = new AlphabeticIndex<Object>(Locale.SIMPLIFIED_CHINESE)
                    .addLabels(Locale.ENGLISH).buildImmutableIndex();
        }
        AlphabeticIndex.Bucket<Object> bucket = mandarin.getBucket(mandarin.getBucketIndex(leading));
        return bucket == null ? 0 : initial(bucket.getLabel());
    }

    private static char initial(String value) {
        if (value == null || value.isEmpty()) return 0;
        char first = value.charAt(0);
        if (first >= 'a' && first <= 'z') first -= 'a' - 'A';
        return first >= 'A' && first <= 'Z' ? first : 0;
    }
}
