package org.mimikko.launcher;

/** Normalized contours of the guide's kd, k_ and f1 control frames. */
enum GuideSurfaceGeometry {
    FIELD(392, 88, 3, 390, 0, 0),
    CHECKED(392, 88, 3, 389, 6, 8),
    SUMMARY(534, 364, 2, 532, 4, 10);

    static final int CONTROL_DP = 129;
    static final int ROUND = 8;
    static final int FILL_ALPHA = 61; // Round 255 times the donor's 0.24 fill alpha.

    final int width, height, left, right, rail, cap;

    GuideSurfaceGeometry(int width, int height, int left, int right, int rail, int cap) {
        this.width = width;
        this.height = height;
        this.left = left;
        this.right = right;
        this.rail = rail;
        this.cap = cap;
    }

    static boolean fixedSelectorWidth(float fontScale, float measuredLabel, int referenceWidth) {
        return fontScale <= 1f && measuredLabel <= referenceWidth;
    }
}
