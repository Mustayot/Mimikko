package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;

import com.android.launcher3.R;

import java.util.function.Predicate;

/** M127's native toolbar and scrollable installed outfit grid. */
final class ClassicOutfitChooser {
    private ClassicOutfitChooser() {}

    static AlertDialog create(Context context, ClassicWardrobe.OutfitPick pick, Predicate<DialogInterface> save) {
        View panel = LayoutInflater.from(context).inflate(R.layout.classic_outfit_chooser, null);
        ViewGroup body = panel.findViewById(R.id.classic_outfit_grid);
        body.addView(ClassicOutfitGrid.create(context, pick),
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        AlertDialog dialog = new AlertDialog(context) {
            @Override protected void onStart() {
                super.onStart();
                Window window = getWindow();
                if (window != null) {
                    window.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
                }
            }

            @Override protected void onStop() {
                pick.cancel(); // Includes parent dismissal and native Back.
                super.onStop();
            }
        };
        dialog.setView(panel);
        panel.findViewById(R.id.classic_outfit_back).setOnClickListener(view -> {
            if (focused(dialog, view)) dialog.dismiss();
        });
        panel.findViewById(R.id.classic_outfit_save).setOnClickListener(view -> {
            if (focused(dialog, view) && save.test(dialog)) dialog.dismiss();
        });
        return dialog;
    }

    private static boolean focused(AlertDialog dialog, View view) {
        return dialog.isShowing() && view.isAttachedToWindow() && view.hasWindowFocus();
    }
}
