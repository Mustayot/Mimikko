package com.android.launcher3;

/** L3 M165 page trajectories and ordinary-snap timing; no Android view state. */
final class WorkspaceMotion {
    // The original SparseArray enumerates the visible labels by key, not XML array position.
    enum Effect {
        CLASSIC(0, 0, 400), BOUNCE(1, 1.3f, 400), FADE(2, 0, 400),
        WHEEL(3, 1.3f, 300), CUBE(4, 0, 400), STACK(7, 0, 270), ROTATE(8, 1.3f, 330);

        final int id, snapMs;
        final float tension;

        Effect(int id, float tension, int snapMs) {
            this.id = id;
            this.tension = tension;
            this.snapMs = snapMs;
        }

        static Effect fromId(int id) {
            for (Effect effect : values()) if (effect.id == id) return effect;
            return CLASSIC;
        }
    }

    static final class Pose {
        float alpha = 1, scaleX = 1, scaleY = 1;
        float x, y, pivotX, pivotY, rotation, rotationX, rotationY, camera;
        boolean explicitPivot;

        void copy(Pose pose) {
            alpha = pose.alpha;
            scaleX = pose.scaleX;
            scaleY = pose.scaleY;
            x = pose.x;
            y = pose.y;
            pivotX = pose.pivotX;
            pivotY = pose.pivotY;
            rotation = pose.rotation;
            rotationX = pose.rotationX;
            rotationY = pose.rotationY;
            camera = pose.camera;
            explicitPivot = pose.explicitPivot;
        }
    }

    private WorkspaceMotion() {}

    static boolean eligible(boolean normal, boolean switching, boolean dragging,
            boolean workspaceLoading, boolean pagesMoving) {
        return normal && !switching && !dragging && !workspaceLoading && pagesMoving;
    }

    static boolean pageAllowed(long screen, long companionScreen, boolean companionEffect) {
        // A bound typed layout can move the companion off the structural Home page.
        return screen >= 0 && (screen != companionScreen || companionEffect);
    }

    static boolean intersects(int scroll, int viewportOffset, int viewportWidth,
            int childLeft, int childRight) {
        int left = scroll + viewportOffset;
        return viewportWidth > 0 && childLeft < left + viewportWidth && childRight > left;
    }

    static float progress(int scroll, int viewportWidth, int childLeft, int childWidth) {
        if (childWidth <= 0) return 0;
        return (scroll + viewportWidth / 2 - childLeft - childWidth / 2f) / childWidth;
    }

    static int duration(Effect effect, int requested) {
        // PagedView.lZ() enters the cap branch only for an effect with nonzero tension.
        return effect.tension == 0 || requested <= 0 ? requested : Math.min(requested, effect.snapMs);
    }

    static float interpolate(Effect effect, float time) {
        float t = time - 1;
        return effect.tension == 0 ? (float) (Math.pow(t, 5) + 1)
                : t * t * ((effect.tension + 1) * t + effect.tension) + 1;
    }

    /** True when the controller owns a transform for this frame, otherwise restore the view. */
    static boolean sample(Effect effect, float p, int width, int height, float density,
            int displayWidth, Pose base, Pose out) {
        float a = Math.abs(p);
        if (width <= 0 || height <= 0 || !(a > 0 && a <= 1)
                || effect == Effect.CLASSIC || effect == Effect.BOUNCE
                || (effect == Effect.STACK && (p < 0 || p >= 1))) return false;
        out.copy(base);
        float centerX = width / 2f;
        float centerY = height / 2f;
        switch (effect) {
            case FADE:
                out.alpha = (1 - a) * .7f + .3f;
                break;
            case WHEEL:
                out.alpha = 1;
                out.x = base.x + (base.pivotX - centerX) * (1 - base.scaleX);
                out.y = base.y + (base.pivotY - height) * (1 - base.scaleY);
                out.pivotX = centerX;
                out.pivotY = height;
                out.rotation = -30 * p;
                out.rotationX = out.rotationY = 0;
                out.camera = 1280 * density;
                break;
            case CUBE:
                out.alpha = 1;
                out.y = base.y + (base.pivotY - centerY) * (1 - base.scaleY);
                out.pivotX = p < 0 ? 0 : width;
                out.pivotY = centerY;
                out.rotation = out.rotationX = 0;
                out.rotationY = -90 * p;
                out.camera = perspective(density, displayWidth);
                break;
            case STACK:
                out.alpha = 1 - p;
                float scale = .6f + out.alpha * .4f;
                out.y = base.y + (base.pivotY - centerY) * (1 - base.scaleY);
                out.x = (1 - scale) * width * 3 + (1 - base.scaleX) * centerX;
                out.scaleX = base.scaleX * scale;
                out.scaleY = base.scaleY * scale;
                out.pivotX = 0;
                out.pivotY = centerY;
                out.rotation = out.rotationX = out.rotationY = 0;
                out.camera = 1280 * density;
                break;
            case ROTATE:
                out.alpha = 1 - a;
                out.x = width * p;
                out.y = base.y + (base.pivotY - centerY) * (1 - base.scaleY);
                out.pivotX = centerX;
                out.pivotY = centerY;
                out.rotation = out.rotationX = 0;
                out.rotationY = -90 * p;
                out.camera = perspective(density, displayWidth);
                break;
            default:
                return false;
        }
        return true;
    }

    private static float perspective(float density, int displayWidth) {
        return (float) (Math.pow(2, density) * displayWidth / density / 320 * 1280);
    }
}
