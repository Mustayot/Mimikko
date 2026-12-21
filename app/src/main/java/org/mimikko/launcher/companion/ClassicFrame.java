package org.mimikko.launcher.companion;

/** Displayed, touchable geometry and the actual GLES projection used for that same frame. */
final class ClassicFrame {
    private final ClassicHitAreas areas;
    private final float[] matrix;
    private final int width;
    private final int height;

    // Column-major model-to-clip, z=0 model plane, viewport covering the entire local view.
    ClassicFrame(ClassicHitAreas areas, float[] modelToClip, int width, int height) {
        if (areas == null || modelToClip == null || modelToClip.length != 16
                || width <= 0 || height <= 0) throw new IllegalArgumentException("Bad frame");
        this.areas = areas;
        this.matrix = modelToClip.clone();
        this.width = width;
        this.height = height;
    }

    static final class Point {
        final float x, y;
        Point(float x, float y) { this.x = x; this.y = y; }
    }

    Point faceTapPoint() {
        return areas.firstFaceCenter((modelX, modelY) -> {
            double w = matrix[3] * modelX + matrix[7] * modelY + matrix[15];
            double z = matrix[2] * modelX + matrix[6] * modelY + matrix[14];
            if (!Double.isFinite(w) || w <= 0 || !Double.isFinite(z) || Math.abs(z) > w) return null;
            double u = (matrix[0] * modelX + matrix[4] * modelY + matrix[12]) / w;
            double v = (matrix[1] * modelX + matrix[5] * modelY + matrix[13]) / w;
            float x = (float) ((u + 1) * width / 2);
            float y = (float) ((1 - v) * height / 2);
            // Round-trip through the existing first-hit rule. An overlapping
            // earlier region or a clipped/singular projection cannot grant a tap.
            return ClassicHitAreas.FACE_TAP.equals(actionAt(ClassicHitAreas.TAP, x, y))
                    ? new Point(x, y) : null;
        });
    }

    boolean contains(float x, float y) {
        return Float.isFinite(x) && Float.isFinite(y) && x >= 0 && y >= 0 && x < width && y < height;
    }

    String actionAt(int gesture, float x, float y) {
        if (!contains(x, y)) return null;
        double u = 2.0 * x / width - 1;
        double v = 1 - 2.0 * y / height;
        // Solve clipX = u * clipW and clipY = v * clipW for the original model point.
        double a = matrix[0] - u * matrix[3], b = matrix[4] - u * matrix[7];
        double c = matrix[1] - v * matrix[3], d = matrix[5] - v * matrix[7];
        double e = u * matrix[15] - matrix[12], f = v * matrix[15] - matrix[13];
        double det = a * d - b * c;
        if (!Double.isFinite(det) || det == 0) return null;
        double modelX = (e * d - b * f) / det;
        double modelY = (a * f - c * e) / det;
        double w = matrix[3] * modelX + matrix[7] * modelY + matrix[15];
        double z = matrix[2] * modelX + matrix[6] * modelY + matrix[14];
        if (!Double.isFinite(w) || w <= 0 || !Double.isFinite(z) || Math.abs(z) > w) return null;
        return areas.actionAt(gesture, (float) modelX, (float) modelY);
    }
}
