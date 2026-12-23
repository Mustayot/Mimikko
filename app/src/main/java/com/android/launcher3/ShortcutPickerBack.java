package com.android.launcher3;

import android.annotation.TargetApi;
import android.app.AlertDialog;
import android.os.Build;
import android.view.KeyEvent;
import android.view.Window;
import android.window.BackEvent;
import android.window.OnBackAnimationCallback;
import android.window.OnBackInvokedCallback;
import android.window.OnBackInvokedDispatcher;

import java.util.function.BooleanSupplier;

/** Deliver one explicit Back to the current inline mode. Never dismiss the enclosing menu. */
final class ShortcutPickerBack {
    private final AlertDialog owner;
    private final Runnable apply;
    private final BooleanSupplier ready;
    private Runnable unregister = () -> {};
    private boolean closed;
    private long downTime = -1;
    private int deviceId;

    private ShortcutPickerBack(AlertDialog owner, BooleanSupplier ready, Runnable apply) {
        this.owner = owner;
        this.ready = ready;
        this.apply = apply;
    }

    static ShortcutPickerBack attach(AlertDialog owner, Runnable apply) {
        return attach(owner, () -> true, apply);
    }

    static ShortcutPickerBack attach(AlertDialog owner, BooleanSupplier ready, Runnable apply) {
        ShortcutPickerBack handler = new ShortcutPickerBack(owner, ready, apply);
        // Retain key handling for legacy delivery, including when predictive Back is opted out.
        owner.setOnKeyListener((dialog, code, event) -> handler.onKey(code, event));
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            handler.unregister = Api34.install(owner, handler);
        } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            // Android 13 exposes only the committed system Back, not its start.
            handler.unregister = Api33.install(owner, handler::confirmBack);
        }
        return handler;
    }

    void close() {
        if (closed) return;
        closed = true;
        downTime = -1;
        owner.setOnKeyListener(null);
        unregister.run();
    }

    private boolean onKey(int key, KeyEvent event) {
        if (key != KeyEvent.KEYCODE_BACK || !ownsFocusedWindow()) return false;
        if (event.getAction() == KeyEvent.ACTION_DOWN && event.getRepeatCount() == 0) {
            downTime = event.isCanceled() || !ready.getAsBoolean() ? -1 : event.getDownTime();
            deviceId = event.getDeviceId();
        } else if (event.getAction() == KeyEvent.ACTION_UP) {
            boolean confirmed = downTime >= 0 && !event.isCanceled() && event.getDownTime() == downTime
                    && event.getDeviceId() == deviceId;
            downTime = -1;
            if (confirmed) confirmBack();
        }
        return true;
    }

    private boolean ownsFocusedWindow() {
        Window window = owner.getWindow();
        return !closed && owner.isShowing() && window != null && window.getDecorView().hasWindowFocus();
    }

    private boolean canConfirmBack() {
        return ownsFocusedWindow() && ready.getAsBoolean();
    }

    private void confirmBack() {
        if (!canConfirmBack()) return;
        close();
        apply.run();
    }

    @TargetApi(Build.VERSION_CODES.TIRAMISU)
    private static final class Api33 {
        static Runnable install(AlertDialog owner, OnBackInvokedCallback callback) {
            OnBackInvokedDispatcher dispatcher = owner.getOnBackInvokedDispatcher();
            dispatcher.registerOnBackInvokedCallback(OnBackInvokedDispatcher.PRIORITY_DEFAULT, callback);
            return () -> dispatcher.unregisterOnBackInvokedCallback(callback);
        }
    }
    @TargetApi(Build.VERSION_CODES.UPSIDE_DOWN_CAKE)
    private static final class Api34 {
        static Runnable install(AlertDialog owner, ShortcutPickerBack handler) {
            return Api33.install(owner, new OnBackAnimationCallback() {
                private boolean admitted;

                @Override public void onBackStarted(BackEvent event) {
                    // The current registration owns this sequence. A pane that
                    // settles after the start cannot admit it on release.
                    admitted = handler.canConfirmBack();
                }

                @Override public void onBackCancelled() {
                    admitted = false;
                }

                @Override public void onBackInvoked() {
                    boolean commit = admitted;
                    admitted = false;
                    if (commit) handler.confirmBack();
                }
            });
        }
    }

}
