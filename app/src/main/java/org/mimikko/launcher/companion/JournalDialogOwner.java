package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.DialogInterface;

/** One current journal dialog and one terminal action, on the UI thread. */
final class JournalDialogOwner {
    private AlertDialog current;

    AlertDialog show(AlertDialog dialog) {
        close();
        current = dialog;
        dialog.setOnDismissListener(d -> {
            if (current == d) current = null;
        });
        dialog.show();
        return dialog;
    }

    void close() {
        AlertDialog previous = current;
        current = null;
        if (previous != null) previous.dismiss();
    }

    boolean owns(AlertDialog dialog) {
        return current == dialog && dialog.isShowing();
    }

    void click(DialogInterface dialog, Runnable next) {
        if (current == dialog && current.isShowing()) finish(next);
    }

    void cancel(DialogInterface dialog, Runnable next) {
        // Android dismisses the window before delivering the queued cancel callback.
        // Only the current, unconsumed owner can return; ordinary dismissal is not Back.
        if (current == dialog) finish(next);
    }

    private void finish(Runnable next) {
        close();
        next.run();
    }
}
