package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.view.Gravity;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.launcher3.R;

import java.util.function.BiPredicate;

/** The installed branch of M124. Only the row's status action requests a different assistant. */
final class ClassicRoleChooser {
    private ClassicRoleChooser() {}

    static AlertDialog create(Context context, ClassicWardrobe.Binding binding,
            BiPredicate<DialogInterface, ClassicWardrobe.Role> select) {
        ScrollView scroll = new ScrollView(context);
        LinearLayout rows = new LinearLayout(context);
        rows.setOrientation(LinearLayout.VERTICAL);
        scroll.addView(rows);
        AlertDialog dialog = new AlertDialog.Builder(context)
                .setTitle(R.string.classic_role_current)
                .setView(scroll)
                .setNegativeButton(android.R.string.cancel, null).create();
        float density = context.getResources().getDisplayMetrics().density;
        int side = Math.round(10 * density);
        for (ClassicWardrobe.Role role : binding.roster.roles) {
            LinearLayout row = new LinearLayout(context);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setMinimumHeight(Math.round(97 * density));
            row.setPaddingRelative(side, 0, side, 0);
            LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            if (rows.getChildCount() > 0) params.topMargin = Math.round(6 * density);
            rows.addView(row, params);
            TextView name = new TextView(context);
            name.setTextSize(13);
            name.setText(role.name == null ? context.getString(R.string.classic_role_current) : role.name);
            row.addView(name, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1));
            Button status = new Button(context);
            status.setMinWidth(Math.round(64 * density));
            status.setMinimumHeight(Math.round(48 * density));
            status.setText(role == binding.active ? R.string.classic_role_active : R.string.classic_role_use);
            status.setContentDescription(context.getString(R.string.classic_role_status,
                    name.getText(), status.getText()));
            status.setEnabled(binding.canSwitch(role));
            if (status.isEnabled()) status.setOnClickListener(view -> {
                if (view.isAttachedToWindow() && view.hasWindowFocus() && dialog.isShowing()
                        && select.test(dialog, role)) dialog.dismiss();
            });
            row.addView(status);
        }
        return dialog;
    }
}
