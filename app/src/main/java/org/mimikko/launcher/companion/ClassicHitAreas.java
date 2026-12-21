package org.mimikko.launcher.companion;

import java.util.List;

/** One frame's ordered L3 hit areas. Call with coordinates in that frame's model space. */
final class ClassicHitAreas {
    static final int TAP = 1;
    static final int FLICK = 2;
    static final String FACE_TAP = "tap_face";

    static final class Region {
        private final int gesture;
        private final String action;
        private final float left, top, right, bottom;

        private Region(int gesture, String action, float left, float top, float right, float bottom) {
            this.gesture = gesture;
            this.action = action;
            this.left = left;
            this.top = top;
            this.right = right;
            this.bottom = bottom;
        }

        /** Null means missing/malformed geometry. No mutable vertex arrays are retained. */
        static Region fromVertices(int gesture, String action, float width, float height,
                float[] vertices) {
            if (vertices == null || vertices.length < 2 || (vertices.length & 1) != 0
                    || !Float.isFinite(width) || !Float.isFinite(height)
                    || width <= 0 || height <= 0) return null;
            // L2DBaseModel seeds minima at canvas dimensions and maxima at zero.
            float left = width, top = height, right = 0, bottom = 0;
            for (int i = 0; i < vertices.length; i += 2) {
                float x = vertices[i], y = vertices[i + 1];
                if (!Float.isFinite(x) || !Float.isFinite(y)) return null;
                if (x < left) left = x;
                if (x > right) right = x;
                if (y < top) top = y;
                if (y > bottom) bottom = y;
            }
            return new Region(gesture, action, left, top, right, bottom);
        }

        private boolean contains(float x, float y) {
            return left <= x && x <= right && top <= y && y <= bottom;
        }
    }

    private final Region[] ordered;

    ClassicHitAreas(List<Region> ordered) {
        this.ordered = ordered.toArray(new Region[0]);
    }

    interface CenterQuery<T> {
        T at(double modelX, double modelY);
    }

    <T> T firstFaceCenter(CenterQuery<T> visible) {
        for (Region region : ordered) {
            if (region == null || region.gesture != TAP || !FACE_TAP.equals(region.action)
                    || region.left >= region.right || region.top >= region.bottom) continue;
            // Use the donor's actual hit rectangle. Do not guess at a face from
            // the whole viewport or a different reaction region.
            T point = visible.at(((double) region.left + region.right) / 2,
                    ((double) region.top + region.bottom) / 2);
            if (point != null) return point;
        }
        return null;
    }

    /**
     * The surface owner must gate presentation and convert coordinates using the same frame.
     * No gesture recognition, transform estimation or action playback here.
     */
    String actionAt(int gesture, float modelX, float modelY) {
        if ((gesture != TAP && gesture != FLICK)
                || !Float.isFinite(modelX) || !Float.isFinite(modelY)) return null;
        for (Region region : ordered) {
            if (region != null && region.contains(modelX, modelY)) {
                // aud.y returns the first hit; the manager only then checks gesture.
                if (region.gesture != gesture || region.action == null || region.action.isEmpty()) {
                    return null;
                }
                return region.action;
            }
        }
        return null;
    }
}
