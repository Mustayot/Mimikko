package org.mimikko.launcher.companion;

import java.util.List;
import java.util.Map;

/** Original M128's type-1 default view factor; never reuses the Home position. */
final class ClassicPagePlacement {
    private ClassicPagePlacement() {}

    static ClassicGaze.View firstView() {
        // ServantResolver.B(context, 1): when the separate ViewMatrix1 isn't present, bep.cOs.
        return new ClassicGaze.View(1.5f, 1.5f, 0f, -.75f);
    }

    static ClassicGaze.View originalResetView(Object metadata) {
        // ServantUtils.ka reads the original role's meta.json, not the user's saved slot.
        if (!(metadata instanceof Map)) return null;
        Object matrix = ((Map<?, ?>) metadata).get("viewMatrix");
        if (matrix == null) return firstView();
        if (!(matrix instanceof Map)) return null;
        Object tr = ((Map<?, ?>) matrix).get("tr");
        if (tr == null) return firstView();
        if (!(tr instanceof List) || ((List<?>) tr).size() != 16) return null;
        List<?> values = (List<?>) tr;
        float[] bounds = new float[4];
        for (int i = 0; i < values.size(); i++) {
            Object value = values.get(i);
            if (!(value instanceof Number)) return null;
            double number = ((Number) value).doubleValue();
            if (!Double.isFinite(number)) return null;
            switch (i) {
                case 0: bounds[0] = (float) number; break;
                case 5: bounds[1] = (float) number; break;
                case 12: bounds[2] = (float) number; break;
                case 13: bounds[3] = (float) number; break;
                default:
                    // A full matrix with tilt, skew or depth is not a local position slot.
                    if (number != (i == 10 || i == 15 ? 1 : 0)) return null;
            }
        }
        try {
            ClassicGaze.View view = new ClassicGaze.View(bounds[0], bounds[1], bounds[2], bounds[3]);
            return ClassicPosition.movable(view) ? view : null;
        } catch (IllegalArgumentException unsupported) {
            return null;
        }
    }

    static float[] replaceView(float[] homeTimesModel, ClassicGaze.View home, ClassicGaze.View page) {
        if (home == null || page == null || homeTimesModel == null || homeTimesModel.length != 16) {
            throw new IllegalArgumentException("Missing foreground transform");
        }
        // page * inverse(home) * (home * model): keep the admitted model factor intact.
        float[] result = homeTimesModel.clone();
        float scaleX = page.scaleX / home.scaleX, scaleY = page.scaleY / home.scaleY;
        float dx = page.offsetX - home.offsetX * scaleX, dy = page.offsetY - home.offsetY * scaleY;
        if (!Float.isFinite(scaleX) || !Float.isFinite(scaleY) || !Float.isFinite(dx) || !Float.isFinite(dy)) {
            throw new IllegalArgumentException("Non-finite inverse view");
        }
        for (int i = 0; i < result.length; i += 4) {
            result[i] = result[i] * scaleX + result[i + 3] * dx;
            result[i + 1] = result[i + 1] * scaleY + result[i + 3] * dy;
        }
        for (float value : result) {
            if (!Float.isFinite(value)) throw new IllegalArgumentException("Invalid foreground transform");
        }
        return result;
    }
}
