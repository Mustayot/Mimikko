package com.android.launcher3;

import android.app.Activity;
import android.app.Dialog;
import android.view.Gravity;
import android.view.View;
import android.view.Window;
import android.view.WindowManager;

/** A provisional P5 surface on its own Window. Peek remains outside this class and contains no notes. */
final class SecureNotesDrawer {
    interface Pane {
        View view();
        boolean handleBack();
        void close();
    }

    interface Factory {
        Pane open(Activity host, Window secureWindow, Runnable requestClose);
    }

    private final Activity host;
    private final Factory factory;
    private DrawerWindow current;

    SecureNotesDrawer(Activity host, Factory factory) {
        this.host = host;
        this.factory = factory;
    }

    boolean isOpen() {
        return current != null && current.isShowing();
    }

    boolean openCommitted(int width, boolean rtl) {
        if (current != null) return current.isShowing();
        if (factory == null || width <= 0 || host.isFinishing() || host.isDestroyed()) return false;
        final DrawerWindow candidate = new DrawerWindow();
        candidate.requestWindowFeature(Window.FEATURE_NO_TITLE);
        Window window = candidate.getWindow();
        if (window == null) return false;
        window.addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        if (!isSecure(window)) return false;
        candidate.setCancelable(true);
        candidate.setCanceledOnTouchOutside(true);
        current = candidate;
        try {
            candidate.pane = factory.open(host, window, () -> close(candidate));
            if (current != candidate || candidate.pane == null || !isSecure(window)
                    || host.isFinishing() || host.isDestroyed()) {
                close(candidate);
                return false;
            }
            View content = candidate.pane.view();
            if (current != candidate || content == null || content.getParent() != null
                    || !isSecure(window) || host.isFinishing() || host.isDestroyed()) {
                close(candidate);
                return false;
            }
            candidate.surface = new NotesDrawerSurface(host, content, rtl,
                    () -> current == candidate && candidate.isShowing() && isSecure(window)
                            && !host.isFinishing() && !host.isDestroyed(),
                    () -> close(candidate));
            candidate.setContentView(candidate.surface);
            window.setGravity(Gravity.START | Gravity.TOP);
            window.setLayout(width, -1);
            if (current != candidate || !isSecure(window) || host.isFinishing() || host.isDestroyed()) {
                close(candidate);
                return false;
            }
            candidate.show();
            if (current != candidate || !isSecure(window) || !candidate.isShowing()) {
                close(candidate);
                return false;
            }
            return true;
        } catch (RuntimeException unavailable) {
            close(candidate);
            return false;
        }
    }

    void close() {
        if (current != null) close(current);
    }

    private void close(DrawerWindow candidate) {
        if (current == candidate) current = null;
        try {
            candidate.dismiss();
        } catch (IllegalArgumentException | IllegalStateException alreadyDetached) {
            // The platform may have removed the decor while the host was stopping.
        } finally {
            candidate.disposePane();
        }
    }

    private static boolean isSecure(Window window) {
        return (window.getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE) != 0;
    }

    private final class DrawerWindow extends Dialog {
        Pane pane;
        NotesDrawerSurface surface;

        DrawerWindow() { super(host); }

        @Override public void onBackPressed() {
            if (surface != null) surface.reset();
            try {
                if (pane != null && pane.handleBack()) return;
            } catch (RuntimeException unavailable) {
                // Fall back to hiding a failed view; the pane owns any local save error.
            }
            SecureNotesDrawer.this.close(this);
        }

        @Override protected void onStop() {
            if (current == this) current = null;
            try {
                disposePane();
            } finally {
                super.onStop();
            }
        }

        void disposePane() {
            NotesDrawerSurface ending = surface;
            surface = null;
            if (ending != null) ending.reset();
            Pane closing = pane;
            pane = null;
            if (closing != null) {
                try {
                    closing.close();
                } catch (RuntimeException unavailable) {
                    // One disposal attempt; do not leave Home bound to a failed pane.
                }
            }
        }
    }
}
