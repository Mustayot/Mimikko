package org.mimikko.launcher.planner;

/** UI-thread ownership of one optional renderer, independent of Android's asynchronous dismiss event. */
final class MemoPreviewLifetime {
    private final Runnable release;
    private Runnable closed;
    private boolean disposed;

    MemoPreviewLifetime(Runnable release) { this.release = release; }

    boolean start(Runnable launch, Runnable dismissIfShowing, Runnable unsubscribe) {
        if (disposed) { unsubscribe.run(); return false; }
        if (closed != null) return false;
        closed = unsubscribe;
        try {
            launch.run();
            return !disposed;
        } catch (RuntimeException launchFailed) {
            // Even a bad Window token (no attachment, hence no OnDismiss) must release the renderer.
            try { dismissIfShowing.run(); }
            catch (RuntimeException windowAlreadyLost) { /* no window to recover */ }
            try { dispose(); }
            catch (RuntimeException rendererAlreadyGone) { /* optional renderer must not crash the native host */ }
            return false;
        }
    }

    void dispose() {
        if (disposed) return;
        disposed = true;
        Runnable unsubscribe = closed;
        closed = null;
        try { release.run(); }
        finally { if (unsubscribe != null) unsubscribe.run(); }
    }
}
