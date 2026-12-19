package org.mimikko.launcher.companion;

/** Original M128's type-1 default view factor; never reuses the Home position. */
final class ClassicPagePlacement {
    private ClassicPagePlacement() {}

    static ClassicGaze.View firstView() {
        // ServantResolver.B(context, 1): when the separate ViewMatrix1 isn't present, bep.cOs.
        return new ClassicGaze.View(1.5f, 1.5f, 0f, -.75f);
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
