package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.os.Build;
import android.text.Editable;
import android.text.InputFilter;
import android.text.InputType;
import android.view.KeyEvent;
import android.view.View;
import android.view.inputmethod.EditorInfo;
import android.widget.EditText;

import com.android.launcher3.R;

import java.util.Arrays;
import java.util.concurrent.CompletableFuture;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.Predicate;

/** Secure local four-digit setup/confirmation; one owned completion and no saved input. */
final class NotebookPinDialog {
    private final AlertDialog dialog;
    private final EditText digits;
    private char[] first;
    private boolean closed, pending;

    NotebookPinDialog(Activity activity, boolean setup, BooleanSupplier owns, Predicate<char[]> verify,
            Consumer<char[]> accepted, Runnable dismissed) {
        digits = new EditText(activity);
        digits.setInputType(InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_VARIATION_PASSWORD);
        digits.setFilters(new InputFilter[]{new InputFilter.LengthFilter(4)});
        digits.setHint(setup ? R.string.book_pin_setup : R.string.book_pin_enter);
        digits.setSingleLine(true);
        digits.setSaveEnabled(false);
        digits.setImeOptions(EditorInfo.IME_ACTION_DONE | EditorInfo.IME_FLAG_NO_PERSONALIZED_LEARNING);
        if (Build.VERSION.SDK_INT >= 26) digits.setImportantForAutofill(View.IMPORTANT_FOR_AUTOFILL_NO);
        dialog = new AlertDialog.Builder(activity).setTitle(R.string.book_lock_title).setView(digits)
                .setPositiveButton(android.R.string.ok, null).setNegativeButton(android.R.string.cancel, null)
                .setOnDismissListener(window -> {
                    closed = true;
                    digits.getText().clear();
                    if (first != null) Arrays.fill(first, '\0');
                    first = null;
                    dismissed.run();
                }).create();
        NotebookActions.secure(dialog);
        dialog.show();
        Runnable confirm = () -> {
            if (closed || pending || !dialog.isShowing() || !digits.isAttachedToWindow()
                    || !digits.hasWindowFocus() || !owns.getAsBoolean()) return;
            Editable input = digits.getText();
            char[] pin = new char[input.length()];
            input.getChars(0, pin.length, pin, 0);
            input.clear();
            if (!NotebookProtection.valid(pin)) {
                Arrays.fill(pin, '\0');
                digits.setError(activity.getString(R.string.book_pin_invalid));
                return;
            }
            if (setup && first == null) {
                first = pin;
                digits.setHint(R.string.book_pin_again);
                return;
            }
            if (setup && !Arrays.equals(first, pin)) {
                Arrays.fill(pin, '\0');
                digits.setError(activity.getString(R.string.book_pin_mismatch));
                return;
            }
            pending = true;
            dialog.getButton(AlertDialog.BUTTON_POSITIVE).setEnabled(false);
            if (setup) {
                // The dialog owns a short-lived copy while the callback stores the first PIN.
                try {
                    accepted.accept(pin);
                } finally {
                    Arrays.fill(pin, '\0');
                    close();
                }
                return;
            }
            CompletableFuture.supplyAsync(() -> {
                try { return verify.test(pin); }
                finally { Arrays.fill(pin, '\0'); }
            }).whenComplete((valid, failure) -> activity.runOnUiThread(() -> {
                if (closed || !dialog.isShowing() || !owns.getAsBoolean()) return;
                pending = false;
                if (failure != null || !Boolean.TRUE.equals(valid)) {
                    dialog.getButton(AlertDialog.BUTTON_POSITIVE).setEnabled(true);
                    digits.setError(activity.getString(R.string.book_pin_rejected));
                    return;
                }
                close();
                accepted.accept(null);
            }));
        };
        dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(view -> confirm.run());
        digits.setOnEditorActionListener((view, action, event) -> {
            if (event == null) {
                if (action != EditorInfo.IME_ACTION_DONE) return false;
                confirm.run();
            } else {
                int key = event.getKeyCode();
                if (key != KeyEvent.KEYCODE_ENTER && key != KeyEvent.KEYCODE_NUMPAD_ENTER) return false;
                if (event.getAction() == KeyEvent.ACTION_DOWN && event.getRepeatCount() == 0) confirm.run();
            }
            return true;
        });
    }

    void close() { if (!closed) dialog.dismiss(); }
}
