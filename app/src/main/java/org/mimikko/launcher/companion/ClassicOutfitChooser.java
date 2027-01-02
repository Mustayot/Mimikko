package org.mimikko.launcher.companion;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.view.KeyEvent;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.widget.Button;

import com.android.launcher3.R;
import com.android.launcher3.PrivatePageSkin;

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
        ClassicOutfitGrid.ReadingGrid grid = ClassicOutfitGrid.create(context, pick);
        body.addView(grid, ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
        Button button = panel.findViewById(R.id.classic_outfit_save);
        Preparation dialog = new Preparation(context, pick, grid, button, stopped);
        grid.setOnItemClickListener((parent, cell, position, id) -> {
            if (!dialog.preparing && !dialog.retired && grid.isEnabled() && focused(dialog, grid) && owns.test(dialog)) {
                dialog.cancelReading();
                pick.checkRow(position);
            } else {
                // AdapterView may update the checked marker before a queued click arrives.
                grid.setItemChecked(pick.checked(), true);
            }
        });
        dialog.setView(panel);
        dialog.paper = panel;
        if (passive != null && passive.first >= 0) dialog.restoreReading(passive, owns);
        panel.findViewById(R.id.classic_outfit_back).setOnClickListener(view -> {
            if (focused(dialog, view)) dialog.dismiss();
        });
        button.setOnClickListener(view -> {
            if (!dialog.preparing && !dialog.retired && view.isEnabled() && focused(dialog, view) && owns.test(dialog)) {
                dialog.cancelReading();
                if (save.test(dialog)) dialog.dismiss();
            }
        });
        return dialog;
    }

    static final class Preparation extends AlertDialog {
        private final Context context;
        private View paper;
        private PrivatePageSkin skin;
        private final ClassicWardrobe.OutfitPick pick;
        private final ClassicOutfitGrid.ReadingGrid grid;
        private final Button button;
        private final Consumer<Preparation> stopped;
        private Passive pendingReading;
        private Runnable removeReading;
        private boolean preparing, retired;

        private Preparation(Context context, ClassicWardrobe.OutfitPick pick,
                ClassicOutfitGrid.ReadingGrid grid, Button button, Consumer<Preparation> stopped) {
            super(context);
            this.context = context;
            this.pick = pick;
            this.grid = grid;
            this.button = button;
            this.stopped = stopped;
        }

        @Override protected void onStart() {
            super.onStart();
            Window window = getWindow();
            if (skin == null && paper != null) {
                skin = PrivatePageSkin.assistantPage(context, window, paper, R.id.classic_outfit_toolbar);
                if (skin != null) skin.resume();
            }
            if (window != null) {
                window.setLayout(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT);
            }
        }

        @Override public boolean dispatchTouchEvent(MotionEvent event) {
            cancelReading();
            return super.dispatchTouchEvent(event);
        }

        @Override public boolean dispatchKeyEvent(KeyEvent event) {
            if (event.getAction() == KeyEvent.ACTION_DOWN) cancelReading();
            return super.dispatchKeyEvent(event);
        }

        @Override public boolean dispatchGenericMotionEvent(MotionEvent event) {
            if (event.getActionMasked() == MotionEvent.ACTION_SCROLL) cancelReading();
            return super.dispatchGenericMotionEvent(event);
        }

        @Override protected void onStop() {
            if (skin != null) skin.close();
            skin = null;
            retired = true;
            cancelReading();
            pick.cancel(); // Includes parent dismissal and native Back.
            // Android may post OnDismiss; retire the exact slot before its worker starts.
            if (stopped != null) stopped.accept(this);
            super.onStop();
        }

        ClassicWardrobe.Choice passiveChoice(ClassicWardrobe.Binding binding) {
            return !preparing && isShowing() ? pick.pending(binding) : null;
        }

        // GridView.setSelection uses LAYOUT_SET_SELECTION, whose touch-mode fill
        // reconciles mResurrectToPosition. Inherited setSelectionFromTop uses
        // LAYOUT_SPECIFIC and can fill row zero on a newly attached touch grid.
        private void restoreReading(Passive exact, Predicate<DialogInterface> owns) {
            pendingReading = exact;
            grid.setSelection(exact.first);
            grid.readingInput(this::cancelReading);
            ViewTreeObserver tree = grid.getViewTreeObserver();
            boolean[] reselected = {false};
            ViewTreeObserver.OnPreDrawListener draw = () -> {
                if (pendingReading != exact) return true;
                if (retired || preparing || !isShowing() || !grid.isAttachedToWindow()
                        || !grid.isShown() || !owns.test(this) || !exact.matches(pick)) {
                    cancelReading();
                    return true;
                }
                // Before focus/first layout an ordinary cover still owns the original
                // bookmark, not a transient zero row. No residual moves after input.
                if (!grid.hasWindowFocus() || grid.getChildCount() == 0 || grid.isLayoutRequested()) return true;
                if (grid.getItemAtPosition(exact.first) != exact.cards[exact.first]) {
                    cancelReading();
                    return true;
                }
                int index = exact.first - grid.getFirstVisiblePosition();
                View anchor = index >= 0 && index < grid.getChildCount() ? grid.getChildAt(index) : null;
                // A detached View uses the default touch mode. ViewRootImpl may
                // attach it to a keyboard-mode window before the first layout,
                // where GridView's non-touch selection can supersede resurrection.
                // Give the actual attached mode one bounded, owned reselect.
                if (anchor == null || (!grid.isInTouchMode()
                        && grid.getSelectedItemPosition() != exact.first)) {
                    if (!reselected[0]) {
                        reselected[0] = true;
                        grid.setSelection(exact.first);
                        return false; // Skip this intermediate draw; a completed layout must follow.
                    }
                    cancelReading();
                    return true;
                }
                cancelReading();
                long distance = (long) anchor.getTop() - grid.getListPaddingTop() - exact.top;
                // AbsListView.scrollListBy moves children by -distance and applies its own edge bounds.
                if (distance != 0) grid.scrollListBy((int) Math.max(Integer.MIN_VALUE + 1L,
                        Math.min(Integer.MAX_VALUE, distance)));
                return true;
            };
            removeReading = () -> {
                ViewTreeObserver current = tree.isAlive() ? tree : grid.getViewTreeObserver();
                if (current.isAlive()) current.removeOnPreDrawListener(draw);
            };
            tree.addOnPreDrawListener(draw);
        }

        private void cancelReading() {
            if (pendingReading == null && removeReading == null) return;
            pendingReading = null;
            grid.readingInput(null);
            Runnable remove = removeReading;
            removeReading = null;
            if (remove != null) remove.run();
        }

        Passive passiveForReturn() {
            if (retired || preparing || !isShowing() || !grid.isAttachedToWindow() || !grid.isShown()) return null;
            Passive pending = pendingReading;
            if (pending != null && pending.matches(pick)) return new Passive(pick, pending.first, pending.top);
            View first = grid.getChildAt(0);
            if (first == null) return new Passive(pick, -1, 0);
            return new Passive(pick, grid.getFirstVisiblePosition(), first.getTop() - grid.getListPaddingTop());
        }

        void begin() {
            cancelReading();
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
