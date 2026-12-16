package org.mimikko.launcher.planner;

import android.app.Activity;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Toast;

import com.android.launcher3.R;

/**
 * One committed opening, on the UI thread. Never construct for a peek. The caller owns the
 * dedicated secure window, insets and removal; keep FLAG_SECURE until the last view is removed.
 * Pause, close and detach are terminal. A later opening must obtain a fresh pane.
 */
public final class NotebookPane implements AutoCloseable {
    private NotebookView notebook;
    private final NotebookMount mount = new NotebookMount();
    private final Handler main = new Handler(Looper.getMainLooper());
    private final Runnable load = this::load;
    private final Runnable refresh = () -> guard(() -> notebook.refresh());
    private final Runnable changed = () -> {
        main.removeCallbacks(refresh);
        main.post(refresh);
    };
    private final View.OnAttachStateChangeListener attachment = new View.OnAttachStateChangeListener() {
        @Override public void onViewAttachedToWindow(View view) {
            bind();
        }

        @Override public void onViewDetachedFromWindow(View view) {
            close();
        }
    };
    private final ViewTreeObserver.OnPreDrawListener beforeDraw = () -> {
        if (valid()) return true;
        reject();
        return false;
    };

    private Activity activity;
    private Window surface;
    private Runnable requestClose;
    private FrameLayout shell;
    private ViewTreeObserver observer;
    private Planner planner;
    private NotebookActions actions;

    public static NotebookPane open(Activity host, Window secureSurfaceWindow, Runnable requestClose) {
        requireMain();
        if (host == null || requestClose == null || !secure(secureSurfaceWindow)) {
            throw new IllegalArgumentException();
        }
        return new NotebookPane(host, secureSurfaceWindow, requestClose);
    }

    private NotebookPane(Activity host, Window window, Runnable onClose) {
        activity = host;
        surface = window;
        requestClose = onClose;
        shell = new FrameLayout(host);
        shell.setSaveEnabled(false);
        shell.setSaveFromParentEnabled(false);
        shell.setImportantForAutofill(View.IMPORTANT_FOR_AUTOFILL_NO_EXCLUDE_DESCENDANTS);
        shell.addOnAttachStateChangeListener(attachment);
    }

    /** An empty shell until attached to exactly the supplied secure window. */
    public View view() {
        requireMain();
        if (shell == null) throw new IllegalStateException();
        return shell;
    }

    private static void requireMain() {
        if (Looper.myLooper() != Looper.getMainLooper()) throw new IllegalStateException();
    }

    private static boolean secure(Window window) {
        return window != null && (window.getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE) != 0;
    }

    private boolean valid() {
        return shell != null && mount.valid(secure(surface), surface.peekDecorView(), shell.getRootView());
    }

    private void bind() {
        if (shell == null) return;
        if (!mount.bind(secure(surface), surface.peekDecorView(), shell.getRootView())) {
            reject();
            return;
        }
        try {
            observer = shell.getViewTreeObserver();
            observer.addOnPreDrawListener(beforeDraw);
            // Attach the scroll body and its floating sibling only after the frame has
            // finished dispatching attachment. An aborted/retired pane never reads notes.
            main.post(load);
        } catch (RuntimeException failed) {
            reject();
        }
    }

    private void load() {
        if (!valid()) {
            reject();
            return;
        }
        try {
            ScrollView scroll = new ScrollView(activity);
            LinearLayout list = new LinearLayout(activity);
            list.setOrientation(LinearLayout.VERTICAL);
            scroll.addView(list);
            shell.addView(scroll, new FrameLayout.LayoutParams(-1, -1));
            planner = Planner.get(activity);
            actions = new NotebookActions(activity, planner, refresh, requestClose, this::guard,
                    item -> { throw new IllegalArgumentException(); });
            notebook = new NotebookView(actions, list, surface, shell, this::valid);
            planner.observe(changed);
            notebook.show();
        } catch (RuntimeException failed) {
            Toast.makeText(activity, R.string.plan_error, Toast.LENGTH_LONG).show();
            reject();
        }
    }

    private void reject() {
        if (shell == null) return;
        Runnable exit = requestClose;
        close();
        // A failed attach or pre-draw must not mutate the host hierarchy mid-traversal.
        main.post(exit);
    }

    private void guard(Runnable action) {
        if (!valid()) {
            reject();
            return;
        }
        try {
            action.run();
        } catch (RuntimeException failure) {
            if (activity != null) {
                if (failure instanceof Planner.StaleEdit) changed.run();
                Toast.makeText(activity, R.string.plan_error, Toast.LENGTH_LONG).show();
            }
        }
    }

    /** False at the root or outside a bound session: the host handles its own dismissal. */
    public boolean handleBack() {
        requireMain();
        if (notebook == null || notebook.atRoot()) return false;
        guard(notebook::back);
        return true;
    }

    public void pause() {
        close();
    }

    /** Stop callbacks first, attempt the normal editor save once, then release all private UI. */
    @Override public void close() {
        requireMain();
        if (!mount.close()) return;
        main.removeCallbacks(load);
        if (planner != null) planner.unobserve(changed);
        main.removeCallbacks(refresh);
        shell.removeOnAttachStateChangeListener(attachment);
        if (observer != null && observer.isAlive()) observer.removeOnPreDrawListener(beforeDraw);
        observer = null;
        try {
            if (actions != null && !actions.save()) {
                Toast.makeText(activity, R.string.book_save_failed, Toast.LENGTH_LONG).show();
            }
        } catch (RuntimeException failure) {
            Toast.makeText(activity, R.string.book_save_failed, Toast.LENGTH_LONG).show();
        } finally {
            try {
                if (actions != null) actions.dismiss();
            } finally {
                shell.removeAllViews();
                shell = null;
                activity = null;
                surface = null;
                requestClose = null;
                notebook = null;
                actions = null;
                planner = null;
            }
        }
    }
}
