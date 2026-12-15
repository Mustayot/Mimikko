package com.android.launcher3;

import android.annotation.TargetApi;
import android.app.AlertDialog;
import android.os.Build;
import android.view.KeyEvent;
import android.view.Window;
import android.window.OnBackInvokedCallback;
import android.window.OnBackInvokedDispatcher;

/** Turns only an explicit Back event from this showing picker into a staged-choice commit. */
final class ShortcutPickerBack {
    private final AlertDialog owner;
    private final Runnable apply;
    private Runnable unregister = () -> {};
    private boolean closed;
    private long downTime = -1;
    private int deviceId;

    private ShortcutPickerBack(AlertDialog owner, Runnable apply) {
        this.owner = owner;
        this.apply = apply;
    }

    static ShortcutPickerBack attach(AlertDialog owner, Runnable apply) {
        ShortcutPickerBack handler = new ShortcutPickerBack(owner, apply);
        // Retain key handling for legacy delivery, including when predictive Back is opted out.
        owner.setOnKeyListener((dialog, code, event) -> handler.onKey(code, event));
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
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
            downTime = event.isCanceled() ? -1 : event.getDownTime();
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

    private void confirmBack() {
        if (!ownsFocusedWindow()) return;
        close();
        apply.run();
        owner.dismiss();
    }

    @TargetApi(Build.VERSION_CODES.TIRAMISU)
    private static final class Api33 {
        static Runnable install(AlertDialog owner, Runnable back) {
            OnBackInvokedDispatcher dispatcher = owner.getOnBackInvokedDispatcher();
            OnBackInvokedCallback callback = back::run;
            dispatcher.registerOnBackInvokedCallback(OnBackInvokedDispatcher.PRIORITY_DEFAULT, callback);
            return () -> dispatcher.unregisterOnBackInvokedCallback(callback);
        }
    }
}
