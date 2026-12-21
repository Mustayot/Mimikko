package com.android.launcher3;

/** The M163 size factors, fitted inside the existing renderer's measured cell. */
final class DesktopIconSizing {
    static final int MIN = 75;
    static final int MAX = 125;
    static final DesktopIconSizing NORMAL = new DesktopIconSizing(100, 100);

    final int iconPercent;
    final int labelPercent;

    DesktopIconSizing(int iconPercent, int labelPercent) {
        this.iconPercent = normalize(iconPercent);
        this.labelPercent = normalize(labelPercent);
    }

    private static int normalize(int value) {
        return value >= MIN && value <= MAX ? value : 100;
    }

    static boolean hasTallGridOptions(int width, int height) {
        int small = Math.min(width, height);
        return small > 0 && Math.max(width, height) >= 2L * small;
    }

    int scaleIcon(int baseIcon) {
        return (int) (baseIcon * (iconPercent / 100f));
    }

    Metrics fit(int baseIcon, int baseLabel, int basePadding, int width, int height, float fontRatio) {
        int icon = scaleIcon(baseIcon);
        int label = (int) (baseLabel * (labelPercent / 100f));
        int padding = label == 0 ? 0 : Math.max(0, basePadding);
        double ratio = fontRatio > 0 && !Float.isNaN(fontRatio) && !Float.isInfinite(fontRatio) ? fontRatio : 1;
        double content = icon + padding + Math.ceil(label * ratio);
        double fit = Math.min(1, Math.min(Math.max(0, width) / (double) Math.max(1, icon),
                Math.max(0, height) / Math.max(1, content)));
        int size = (int) (icon * fit);
        int text = (int) (label * fit);
        int gap = text == 0 ? 0 : (int) (padding * fit);
        return new Metrics(size, text, gap);
    }

    @Override public boolean equals(Object other) {
        if (!(other instanceof DesktopIconSizing)) return false;
        DesktopIconSizing size = (DesktopIconSizing) other;
        return iconPercent == size.iconPercent && labelPercent == size.labelPercent;
    }

    @Override public int hashCode() {
        return 31 * iconPercent + labelPercent;
    }

    static final class Metrics {
        final int icon;
        final int label;
        final int padding;

        Metrics(int icon, int label, int padding) {
            this.icon = icon;
            this.label = label;
            this.padding = padding;
        }
    }
}
