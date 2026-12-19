package org.mimikko.launcher.planner;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.DialogInterface;
import android.text.TextUtils;
import android.view.View;
import android.widget.TextView;

import java.util.function.BooleanSupplier;

/** The original editors finish their Activity on Back. Our dialog has no such pause callback. */
final class NotebookEditorDialog extends AlertDialog {
    private final Activity host;
    private final BooleanSupplier save;

    NotebookEditorDialog(Activity host, View body, int fallback, Reminder entry, BooleanSupplier save) {
        super(host);
        this.host = host;
        this.save = save;
        if (entry == null || entry.text.isEmpty()) {
            setTitle(fallback);
        } else {
            // Keep the saved title in the protected content, never in the Window title.
            TextView heading = new TextView(getContext());
            heading.setTextAppearance(android.R.style.TextAppearance_Material_Title);
            heading.setMaxLines(1);
            heading.setEllipsize(TextUtils.TruncateAt.END);
            int inset = Math.round(20 * host.getResources().getDisplayMetrics().density);
            heading.setPadding(inset, inset, inset, 0);
            heading.setText(entry.text);
            setCustomTitle(heading);
        }
        setView(body);
        setCanceledOnTouchOutside(false);
        setButton(BUTTON_NEGATIVE, host.getString(android.R.string.cancel), (DialogInterface.OnClickListener) null);
        setButton(BUTTON_POSITIVE, host.getString(android.R.string.ok), (DialogInterface.OnClickListener) null);
    }

    void bindToolbar(View toolbar, View back) {
        // The saved title stays in the secure content, and visible Back shares the write guard.
        setCustomTitle(toolbar);
        back.setOnClickListener(v -> finishEditing());
    }

    void showEditor(Runnable closed) {
        NotebookActions.secure(this);
        setOnDismissListener(d -> closed.run());
        show();
        // Override the framework's automatic dismissal. A rejected write must keep the draft.
        getButton(BUTTON_POSITIVE).setOnClickListener(v -> finishEditing());
        getButton(BUTTON_NEGATIVE).setOnClickListener(v -> dismiss());
    }

    @Override public void onBackPressed() {
        finishEditing();
    }

    private void finishEditing() {
        if (isShowing() && !host.isFinishing() && !host.isDestroyed() && save.getAsBoolean()) {
            dismiss();
        }
    }
}
