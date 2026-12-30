package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.Button;
import android.widget.GridView;

import com.android.launcher3.R;

import java.util.function.Consumer;
import java.util.function.Predicate;

/** M127's native toolbar and scrollable installed outfit grid. */
final class ClassicOutfitChooser {
    private ClassicOutfitChooser() {}

    /** Exact source order, checked card and first visible card. No view, focus or Save. */
    static final class Passive {
        private final ClassicWardrobe.Choice[] cards;
        private final int checked, first, top;

        Passive(ClassicWardrobe.OutfitPick pick, int first, int top) {
            cards = new ClassicWardrobe.Choice[pick.size()];
            for (int i = 0; i < cards.length; i++) cards[i] = pick.card(i);
            checked = pick.checked();
            this.first = first >= 0 && first < cards.length ? first : -1;
            this.top = top;
        }

        boolean matches(ClassicWardrobe.OutfitPick pick) {
            if (pick.size() != cards.length) return false;
            for (int i = 0; i < cards.length; i++) if (cards[i] != pick.card(i)) return false;
            return true;
        }
    }

    static AlertDialog create(Context context, ClassicWardrobe.OutfitPick pick, Predicate<DialogInterface> save) {
        return create(context, pick, save::test, null, ignored -> true, null);
    }

    static AlertDialog createOwned(Context context, ClassicWardrobe.OutfitPick pick,
            Predicate<DialogInterface> owns, Predicate<DialogInterface> save) {
        return create(context, pick, save::test, null, owns, null);
    }

    static Preparation createPreparing(Context context, ClassicWardrobe.OutfitPick pick,
            Predicate<Preparation> save, Consumer<Preparation> stopped) {
        return createPreparing(context, pick, save, stopped, ignored -> true, null);
    }

    static Preparation createPreparing(Context context, ClassicWardrobe.OutfitPick pick,
            Predicate<Preparation> save, Consumer<Preparation> stopped, Predicate<DialogInterface> owns,
            Passive passive) {
        return create(context, pick, save, stopped, owns, passive);
    }

    private static Preparation create(Context context, ClassicWardrobe.OutfitPick pick,
            Predicate<Preparation> save, Consumer<Preparation> stopped, Predicate<DialogInterface> owns,
            Passive passive) {
        if (passive != null && !passive.matches(pick)) passive = null;
        if (passive != null) pick.checkRow(passive.checked);
        View panel = LayoutInflater.from(context).inflate(R.layout.classic_outfit_chooser, null);
        ViewGroup body = panel.findViewById(R.id.classic_outfit_grid);
        GridView grid = ClassicOutfitGrid.create(context, pick);
        body.addView(grid, ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        Button button = panel.findViewById(R.id.classic_outfit_save);
        Preparation dialog = new Preparation(context, pick, grid, button, stopped, passive);
        if (passive != null && passive.first >= 0) grid.setSelectionFromTop(passive.first, passive.top);
        grid.setOnItemClickListener((parent, cell, position, id) -> {
            if (!dialog.preparing && !dialog.retired && grid.isEnabled() && focused(dialog, grid) && owns.test(dialog)) {
                pick.checkRow(position);
            } else {
                // AdapterView may update the checked marker before a queued click arrives.
                grid.setItemChecked(pick.checked(), true);
            }
        });
        dialog.setView(panel);
        panel.findViewById(R.id.classic_outfit_back).setOnClickListener(view -> {
            if (focused(dialog, view)) dialog.dismiss();
        });
        button.setOnClickListener(view -> {
            if (!dialog.preparing && !dialog.retired && view.isEnabled() && focused(dialog, view) && owns.test(dialog) && save.test(dialog)) {
                dialog.dismiss();
            }
        });
        return dialog;
    }

    static final class Preparation extends AlertDialog {
        private final ClassicWardrobe.OutfitPick pick;
        private final GridView grid;
        private final Button button;
        private final Consumer<Preparation> stopped;
        private final Passive restored;
        private boolean preparing, retired;

        private Preparation(Context context, ClassicWardrobe.OutfitPick pick, GridView grid, Button button,
                Consumer<Preparation> stopped, Passive restored) {
            super(context);
            this.pick = pick;
            this.grid = grid;
            this.button = button;
            this.stopped = stopped;
            this.restored = restored;
        }

        @Override protected void onStart() {
            super.onStart();
            Window window = getWindow();
            if (window != null) {
                window.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
            }
        }

        @Override protected void onStop() {
            retired = true;
            pick.cancel(); // Includes parent dismissal and native Back.
            // Android may post OnDismiss; retire the exact slot before its worker starts.
            if (stopped != null) stopped.accept(this);
            super.onStop();
        }

        ClassicWardrobe.Choice passiveChoice(ClassicWardrobe.Binding binding) {
            return !preparing && isShowing() ? pick.pending(binding) : null;
        }

        Passive passiveForReturn() {
            if (retired || preparing || !isShowing() || !grid.isAttachedToWindow() || !grid.isShown()) return null;
            View first = grid.getChildAt(0);
            if (first == null) {
                return restored != null && restored.matches(pick)
                        ? new Passive(pick, restored.first, restored.top) : new Passive(pick, -1, 0);
            }
            return new Passive(pick, grid.getFirstVisiblePosition(), first.getTop() - grid.getListPaddingTop());
        }

        void begin() {
            preparing = true;
            button.cancelPendingInputEvents();
            grid.cancelPendingInputEvents();
            button.setEnabled(false);
            grid.setEnabled(false);
            button.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
            button.setText(R.string.classic_role_preparing);
        }

        boolean canLeaveForApply() { return preparing && focused(this, button); }

        void retry() {
            if (!isShowing() || !preparing) return;
            preparing = false;
            button.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_NONE);
            button.setText(R.string.classic_wardrobe_save);
            button.setEnabled(true);
            grid.setItemChecked(pick.checked(), true);
            grid.setEnabled(true);
        }
    }

    private static boolean focused(AlertDialog dialog, View view) {
        return dialog.isShowing() && view.isAttachedToWindow() && view.isShown() && view.hasWindowFocus();
    }
}
