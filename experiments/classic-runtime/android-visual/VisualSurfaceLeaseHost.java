package org.mimikko.launcher.companion;

/** Plain JVM proof of the owner lifetime only, not an Android presentation test. */
public final class VisualSurfaceLeaseHost {
    public static void main(String[] ignored) {
        VisualSurfaceLease early = new VisualSurfaceLease();
        early.updated(123);
        check(!early.inspectable(), "early blank update");
        early.beforeSwap();
        check(!early.returnedOnUi() && !early.inspectable(), "still needs post-swap update");
        early.updated(0);
        check(!early.inspectable(), "empty producer timestamp");
        early.updated(124);
        check(early.inspectable() && early.destroyed(), "Android can release after worker returns");

        VisualSurfaceLease reverse = new VisualSurfaceLease();
        reverse.beforeSwap();
        reverse.updated(125);
        check(!reverse.inspectable(), "the worker still owns EGL");
        check(!reverse.returnedOnUi() && reverse.inspectable(), "update before return still qualifies");

        VisualSurfaceLease lost = new VisualSurfaceLease();
        lost.beforeSwap();
        check(!lost.destroyed() && !lost.inspectable(), "retain destroyed TextureView during EGL run");
        lost.updated(126);
        check(lost.returnedOnUi() && !lost.returnedOnUi() && !lost.inspectable(),
                "release exactly once and never accept a detached update");
        System.out.println("3 visual lifetime groups passed");
    }

    private static void check(boolean allowed, String explanation) {
        if (!allowed) throw new AssertionError(explanation);
    }
}
