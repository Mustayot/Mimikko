package com.android.launcher3;

import java.text.Normalizer;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

/** Label hints never stand in for the exact component/profile identity used by an action. */
final class HiddenAppPresentation {
    private final Map<String, Integer> titles = new HashMap<>();
    private final Map<String, Integer> components = new HashMap<>();

    void add(CharSequence title, String component) {
        titles.merge(normalizedTitle(title), 1, Integer::sum);
        components.merge(component, 1, Integer::sum);
    }

    boolean needsDetail(CharSequence title) {
        return normalizedTitle(title).isEmpty() || titles.getOrDefault(normalizedTitle(title), 0) > 1;
    }

    boolean needsProfile(String component) {
        return components.getOrDefault(component, 0) > 1;
    }

    static String profile(String exactKey) {
        int separator = exactKey.indexOf(':');
        return separator > 0 ? exactKey.substring(0, separator) : "";
    }

    /** With no measured width or room for two legible tiles, use an ordinary list. */
    static int pickerColumns(int preferredCount, int availableDp, float fontScale) {
        int minimum = Math.max(72, Math.round(72 * fontScale));
        return Math.max(1, Math.min(preferredCount, availableDp / minimum));
    }

    static int pickerMarkerLeft(int width, int icon, int badge, boolean rtl) {
        int usableIcon = Math.min(width, icon);
        int iconLeft = (width - usableIcon) / 2;
        int desired = rtl ? iconLeft : iconLeft + usableIcon - badge;
        return Math.max(0, Math.min(width - badge, desired));
    }

    /** Unknown measurements and multiline labels fail closed to the full-width row. */
    static boolean fitsCompact(CharSequence title, int widthPx, int heightPx,
            float shapedWidthPx, int lineHeightPx) {
        if (title == null || title.length() == 0 || widthPx <= 0 || heightPx <= 0
                || !Float.isFinite(shapedWidthPx) || shapedWidthPx <= 0 || lineHeightPx <= 0) {
            return false;
        }
        for (int i = 0; i < title.length(); i++) {
            char c = title.charAt(i);
            if (Character.isISOControl(c) || c == '\u2028' || c == '\u2029') return false;
        }
        return Math.ceil(shapedWidthPx) <= widthPx && lineHeightPx <= heightPx;
    }

    private static String normalizedTitle(CharSequence title) {
        if (title == null) return "";
        return Normalizer.normalize(title, Normalizer.Form.NFKC)
                .replaceAll("(?U)\\s+", " ").trim().toLowerCase(Locale.ROOT);
    }
}
