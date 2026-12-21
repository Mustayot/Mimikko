package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.graphics.Canvas;
import android.os.Build;
import android.text.Editable;
import android.text.InputFilter;
import android.text.InputType;
import android.text.TextWatcher;
import android.text.method.PasswordTransformationMethod;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.inputmethod.EditorInfo;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

import com.android.launcher3.R;

import java.util.Arrays;
import java.util.concurrent.CompletableFuture;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;
import java.util.function.Predicate;

/** Secure local four-digit setup/confirmation; one owned completion and no saved input. */
final class NotebookPinDialog {
    private static final int PIN_DIGITS = 4;
    private final AlertDialog dialog;
    private final EditText digits;
    private final TextView prompt;
    private final TextView[] markers = new TextView[PIN_DIGITS];
    private char[] first;
    private boolean closed, pending;

    NotebookPinDialog(Activity activity, boolean setup, BooleanSupplier owns, Predicate<char[]> verify,
            Consumer<char[]> accepted, Runnable dismissed) {
        digits = new EditText(activity) {
            @Override protected void onDraw(Canvas canvas) {
                // Only the decorative slots draw. Never render native text or the briefly
                // revealed character that some password transformation settings allow.
            }
        };
        digits.setSingleLine(true);
        digits.setInputType(InputType.TYPE_CLASS_NUMBER | InputType.TYPE_NUMBER_VARIATION_PASSWORD);
        digits.setTransformationMethod(PasswordTransformationMethod.getInstance());
        digits.setFilters(new InputFilter[]{new InputFilter.LengthFilter(PIN_DIGITS)});
        // The underlying native password field still owns IME/accessibility; it never draws plaintext.
        digits.setBackground(null);
        digits.setCursorVisible(false);
        digits.setSaveEnabled(false);
        digits.setImeOptions(EditorInfo.IME_ACTION_DONE | EditorInfo.IME_FLAG_NO_PERSONALIZED_LEARNING);
        if (Build.VERSION.SDK_INT >= 26) digits.setImportantForAutofill(View.IMPORTANT_FOR_AUTOFILL_NO);
        prompt = new TextView(activity);
        View entry = pinEntry(activity);
        setPrompt(activity, setup ? R.string.book_pin_setup : R.string.book_pin_enter);
        dialog = new AlertDialog.Builder(activity).setTitle(R.string.book_lock_title).setView(entry)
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
                setPrompt(activity, R.string.book_pin_again);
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

    private View pinEntry(Activity activity) {
        LinearLayout panel = new LinearLayout(activity);
        panel.setOrientation(LinearLayout.VERTICAL);
        panel.setPadding(dp(activity, 24), dp(activity, 12), dp(activity, 24), dp(activity, 16));
        prompt.setGravity(Gravity.CENTER);
        prompt.setTextSize(13);
        prompt.setTextColor(0xff666666);
        prompt.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        panel.addView(prompt);
        FrameLayout inputArea = new FrameLayout(activity);
        LinearLayout.LayoutParams inputHeight = new LinearLayout.LayoutParams(-1, dp(activity, 50));
        inputHeight.topMargin = dp(activity, 20);
        panel.addView(inputArea, inputHeight);

        LinearLayout slots = new LinearLayout(activity);
        slots.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS);
        inputArea.addView(slots, new FrameLayout.LayoutParams(-1, -1));
        for (int i = 0; i < PIN_DIGITS; i++) {
            LinearLayout slot = new LinearLayout(activity);
            slot.setOrientation(LinearLayout.VERTICAL);
            LinearLayout.LayoutParams segment = new LinearLayout.LayoutParams(0, -1, 1);
            if (i > 0) segment.setMarginStart(dp(activity, 16));
            slots.addView(slot, segment);
            TextView marker = new TextView(activity);
            marker.setTextSize(24);
            marker.setTextColor(0xff333333);
            marker.setGravity(Gravity.CENTER);
            markers[i] = marker;
            slot.addView(marker, new LinearLayout.LayoutParams(-1, 0, 1));
            View rule = new View(activity);
            rule.setBackgroundColor(0xfff7657c);
            slot.addView(rule, new LinearLayout.LayoutParams(-1, dp(activity, 3)));
        }
        inputArea.addView(digits, new FrameLayout.LayoutParams(-1, -1));
        digits.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence text, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence text, int start, int before, int count) {
                // Only occupancy is projected. Visible, accessibility-hidden cells never hold digits.
                for (int i = 0; i < PIN_DIGITS; i++) markers[i].setText(i < text.length() ? "*" : "");
            }
            @Override public void afterTextChanged(Editable text) {}
        });
        return panel;
    }

    private void setPrompt(Activity activity, int label) {
        prompt.setText(label);
        digits.setContentDescription(activity.getString(label));
    }

    private static int dp(Activity activity, int value) {
        return Math.round(value * activity.getResources().getDisplayMetrics().density);
    }

    void close() { if (!closed) dialog.dismiss(); }
}
