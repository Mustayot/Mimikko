package com.android.launcher3;

import android.app.AlertDialog;
import android.content.Context;
import android.os.Bundle;
import android.os.SystemClock;
import android.support.v7.widget.RecyclerView;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.accessibility.AccessibilityManager;
import android.widget.ListView;
import android.widget.BaseAdapter;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Toast;
import android.widget.TextView;

import com.android.launcher3.HomeMenuGesture.Decision;
import com.android.launcher3.OldQuickMenu.Picker;
import com.android.launcher3.OldQuickMenu.Row;
import com.android.launcher3.ShortcutProjection.Item;

import java.util.Collections;
import java.util.List;
import java.util.function.BooleanSupplier;
import java.util.function.IntConsumer;
import java.util.function.Supplier;

/** Provisional P6 app surfaces. Use the visible, profile-qualified drawer projection only. */
final class HomeMenuDialog extends AlertDialog {
    private final Launcher home;
    private final HomeOldQuickMenu oldMenu;
    private final HomeShortcutPool shortcuts;
    private final ShortcutSpanGrid grid;
    private final ScrollView oldScroll;
    private final LinearLayout oldRows;
    private final TextView empty;
    private final HomeMenuMotion motion;
    private final HomeMenuPreferences prefs;
    private final HomeMenuTileMotion tiles;
    private final boolean openedUp;
    private final ViewTreeObserver.OnPreDrawListener firstLayout = this::animateFirstLayout;
    private ViewTreeObserver awaitingLayout;
    private AlertDialog settings;
    private final FrameLayout content;
    private final FrameLayout normal;
    private final NewShortcutModal newModal;
    private HomeShortcutEditor editor;
    private OldQuickMenuPanel exchange;
    private long exchangeOpenedAt;
    private OldQuickMenuPanel outsideCancelOwner;
    private MotionEvent replaceTouchDown;
    private boolean replaceTouchOutside, replaceTouchRetired;
    private OldQuickMenuSlotView revealedOldRow;
    private final Button[] exchangeButtons = new Button[OldQuickMenuCatalog.DEFAULTS.size()];
    private final TextView[] oldLabels = new TextView[OldQuickMenuCatalog.DEFAULTS.size()];
    private List<Row<AppInfo>> oldSlots = Collections.emptyList();
    private HomeMenuVersion version;
    private List<Item<AppInfo>> pinned = Collections.emptyList();
    private boolean closing;
    private boolean captured;
    private boolean oldTouchStream, dropOldTouch;

    HomeMenuDialog(Launcher home, HomeOldQuickMenu oldMenu, HomeShortcutPool shortcuts,
            Decision direction) {
        super(home);
        this.home = home;
        this.oldMenu = oldMenu;
        this.shortcuts = shortcuts;
        openedUp = direction == Decision.UP;
        prefs = new HomeMenuPreferences(Utilities.getPrefs(home));
        motion = HomeMenuMotion.forShowingMenu(home);
        grid = new ShortcutSpanGrid(getContext());
        grid.space(Math.round(5 * home.getResources().getDisplayMetrics().density) / 2);
        grid.setOverScrollMode(View.OVER_SCROLL_NEVER);
        tiles = new HomeMenuTileMotion(grid);
        grid.addOnScrollListener(new RecyclerView.OnScrollListener() {
            @Override public void onScrollStateChanged(RecyclerView view, int state) {
                if (state != RecyclerView.SCROLL_STATE_IDLE && !closing) {
                    stopWaitingForLayout();
                    tiles.cancel();
                }
            }

            @Override public void onScrolled(RecyclerView view, int dx, int dy) {
                if (!closing && tiles.layoutChanged(grid.firstVisible(), view.getChildCount())) tiles.cancel();
            }
        });
        content = new FrameLayout(getContext());
        normal = new FrameLayout(getContext());
        content.addView(normal, new FrameLayout.LayoutParams(-1, -1));
        empty = new TextView(getContext());
        empty.setGravity(Gravity.CENTER);
        empty.setMinHeight(Math.round(56 * home.getResources().getDisplayMetrics().density));
        normal.addView(grid, new FrameLayout.LayoutParams(-1, -1));
        normal.addView(empty, new FrameLayout.LayoutParams(-1, -2, Gravity.CENTER));
        oldScroll = new ScrollView(getContext());
        oldRows = new LinearLayout(getContext());
        oldRows.setOrientation(LinearLayout.VERTICAL);
        oldRows.setGravity(Gravity.CENTER_HORIZONTAL);
        oldRows.setBackgroundColor(HomeOldQuickMenu.SCRIM);
        oldScroll.setFillViewport(true);
        oldScroll.addView(oldRows, new ScrollView.LayoutParams(-1, -2));
        normal.addView(oldScroll, new FrameLayout.LayoutParams(-1, -1));
        newModal = new NewShortcutModal(normal, grid, empty, this::openEditor,
                () -> closeFromSwipe(openedUp ? Decision.UP : Decision.DOWN));
        setView(content);
        bind();
        setButton(BUTTON_POSITIVE, home.getString(R.string.shortcut_pool_edit), (OnClickListener) null);
        setButton(BUTTON_NEUTRAL, home.getString(R.string.home_menu_settings_title),
                (OnClickListener) null);
        setButton(BUTTON_NEGATIVE, home.getString(android.R.string.cancel), (OnClickListener) null);
    }

    private void bind() {
        if (editor != null) return; // Mode 2/3 owns the chrome until the explicit return.
        stopWaitingForLayout();
        tiles.cancel();
        HomeMenuVersion selected = prefs.version();
        boolean labels = prefs.showsLabels();
        List<Item<AppInfo>> newItems = selected == HomeMenuVersion.SHORTCUT
                ? shortcuts.pinned() : Collections.emptyList();
        pinned = newItems;
        empty.setText(selected == HomeMenuVersion.SHORTCUT ? R.string.shortcut_pool_empty : R.string.menu_empty);
        HomeMenuVersion previous = version;
        version = selected;
        if (previous != version) {
            setTitle(home.getString(R.string.home_menu_title, home.getString(version.label)));
        }
        if (version == HomeMenuVersion.SHORTCUT) {
            clearOldReveal();
            oldScroll.setVisibility(View.GONE);
            grid.bindRows(new Entries(shortcuts, labels, () -> newItems), (tile, index) -> {
                if (!acceptsNewEntry(tile)) return false;
                openItem(tile, index);
                return true;
            }, (tile, index) -> acceptsNewEntry(tile) && openEditor());
            grid.setVisibility(pinned.isEmpty() ? View.GONE : View.VISIBLE);
            empty.setVisibility(pinned.isEmpty() ? View.VISIBLE : View.GONE);
        } else {
            grid.bindRows(null, null, null);
            grid.setVisibility(View.GONE);
            empty.setVisibility(View.GONE);
            oldScroll.setVisibility(View.VISIBLE);
            bindOldRows();
        }
        if (isShowing()) syncNewModal();
        if (getButton(BUTTON_POSITIVE) != null) {
            getButton(BUTTON_POSITIVE).setVisibility(
                    version == HomeMenuVersion.SHORTCUT ? View.VISIBLE : View.GONE);
        }
    }

    private boolean acceptsNewEntry(View view) {
        return version == HomeMenuVersion.SHORTCUT && !closing && editor == null && isShowing()
                && view.isAttachedToWindow() && view.isShown() && view.hasWindowFocus();
    }

    private void syncNewModal() {
        if (version == HomeMenuVersion.SHORTCUT && !closing && editor == null) {
            newModal.show(getWindow(), !pinned.isEmpty() && prefs.needsTip(HomeMenuPreferences.Tip.ENTER_EDIT));
        } else {
            newModal.hide();
        }
    }

    private void openItem(View view, int index) {
        if (index < 0 || closing) return;
        if (version != HomeMenuVersion.SHORTCUT || index >= pinned.size()) return;
        Item<AppInfo> selected = pinned.get(index);
        if (selected.preset.local == ShortcutPresets.Local.BROADCAST
                && (view == null || !acceptsNewEntry(view) || getWindow() == null
                || view.getRootView() != getWindow().getDecorView())) return;
        if (shortcuts.launch(view, selected)) {
            dismiss();
        } else {
            Toast.makeText(home, R.string.tool_unavailable, Toast.LENGTH_SHORT).show();
        }
    }

    private void bindOldRows() {
        clearOldReveal();
        oldRows.removeAllViews();
        oldSlots = oldMenu.rows();
        for (Row<AppInfo> slot : oldSlots) {
            TextView content = new TextView(getContext());
            oldLabels[slot.index] = content;
            bindOldLabel(slot);
            // Keep the surface touchable for a swipe even when the saved app is unavailable.
            content.setOnClickListener(view -> {
                if (!oldMenuOwns(view) || exchange != null) return;
                if (revealedOldRow != null) {
                    clearOldReveal();
                    return;
                }
                Row<AppInfo> current = oldSlots.get(slot.index);
                if (!current.available()) return;
                if (oldMenu.launch(view, current)) dismiss();
                else showOldUnavailable();
            });
            Button replace = new Button(getContext(), null, android.R.attr.borderlessButtonStyle);
            replace.setText(R.string.desktop_old_menu_exchange);
            replace.setContentDescription(home.getString(R.string.desktop_old_menu_exchange_slot,
                    slot.index + 1));
            replace.setOnClickListener(view -> openOldExchange(oldSlots.get(slot.index), view));
            OldQuickMenuSlotView row = new OldQuickMenuSlotView(getContext(), content, replace, shown -> {
                if (!oldMenuOwns(shown) || exchange != null) {
                    shown.resetReveal();
                    return;
                }
                clearOldReveal();
                revealedOldRow = shown;
            });
            exchangeButtons[slot.index] = replace;
            oldRows.addView(row, -1, -2);
        }
    }

    private void bindOldLabel(Row<AppInfo> slot) {
        TextView label = oldLabels[slot.index];
        oldMenu.bindLabel(label, slot, false);
        if (exchange != null) label.setTextColor(android.graphics.Color.TRANSPARENT);
        label.setFocusable(slot.available() && exchange == null);
    }

    // The L3 replacement wheel hides main-row labels, not the icon-bearing row itself.
    // Rebind the current visible projection when returning, never a cached app or label.
    private void showOldSlotCaptions(boolean show) {
        if (closing || version != HomeMenuVersion.QUICK || !isShowing()) return;
        if (show) oldSlots = oldMenu.rows();
        for (Row<AppInfo> row : oldSlots) {
            TextView label = oldLabels[row.index];
            if (label == null) continue;
            if (show) bindOldLabel(row);
            else {
                label.setTextColor(android.graphics.Color.TRANSPARENT);
                label.setFocusable(false);
            }
        }
    }

    private void clearOldReveal() {
        OldQuickMenuSlotView previous = revealedOldRow;
        revealedOldRow = null;
        if (previous != null) previous.resetReveal();
    }

    private boolean oldMenuOwns(View child) {
        return !closing && isShowing() && version == HomeMenuVersion.QUICK
                && child.isAttachedToWindow() && oldScroll.isShown();
    }

    private void openOldExchange(Row<AppInfo> slot, View anchor) {
        if (!oldMenuOwns(anchor) || !anchor.hasWindowFocus() || exchange != null
                || content.getWidth() <= 0 || content.getHeight() <= 0) return;
        Picker<AppInfo> offer = oldMenu.offer(slot);
        if (offer == null) {
            showOldUnavailable();
            return;
        }
        motion.cancel();
        boolean returnFocus = anchor.hasFocus() && !oldScroll.isInTouchMode();
        AccessibilityManager accessibility = (AccessibilityManager)
                getContext().getSystemService(Context.ACCESSIBILITY_SERVICE);
        // A finite, once-through list remains available to keyboard and accessibility users.
        OldQuickMenuWheel wheel = new OldQuickMenuWheel(offer.options.size(),
                anchor.isInTouchMode() && accessibility != null && !accessibility.isEnabled());
        OldQuickMenuPanel picker = new OldQuickMenuPanel(content, normal, getButton(BUTTON_NEUTRAL),
                home.getString(R.string.desktop_old_menu_exchange_title, oldMenu.title(slot)),
                offer.options.isEmpty() ? null : oldMenu.poolRows(offer.options, wheel), returnFocus);
        picker.setOnDismissListener(() -> {
            if (exchange != picker) return;
            setReplaceScene(null);
            clearOldReveal();
            showOldSlotCaptions(true);
            if (!returnFocus || closing || version != HomeMenuVersion.QUICK) return;
            Button target = exchangeButtons[slot.index];
            target.post(() -> {
                View focused = getCurrentFocus();
                if (exchange == null && oldMenuOwns(target) && exchangeButtons[slot.index] == target
                        && (focused == null || focused == oldScroll || focused == anchor)) {
                    target.requestFocus();
                }
            });
        });
        try {
            setReplaceScene(picker);
            picker.show();
        } catch (RuntimeException unavailable) {
            if (exchange == picker) setReplaceScene(null);
            throw unavailable;
        }
        if (exchange != picker || !picker.isShowing()) return;
        showOldSlotCaptions(false);
        ListView optionsView = picker.getListView();
        if (!offer.options.isEmpty()) {
            BooleanSupplier owns = () -> exchange == picker && picker.isShowing()
                    && exchangeButtons[slot.index] == anchor && oldMenuOwns(anchor);
            IntConsumer select = new IntConsumer() {
                private Picker<AppInfo> previous = offer;
                @Override public void accept(int index) {
                    if (!owns.getAsBoolean() || !optionsView.hasWindowFocus()
                            || index < 0 || index >= offer.options.size()
                            || previous.isCurrent(offer.options.get(index))) return;
                    Picker<AppInfo> next = oldMenu.exchange(previous, offer.options.get(index));
                    if (next == null) {
                        showOldUnavailable();
                        return;
                    }
                    previous = next;
                    // Keep the edited row and wheel owner attached during repeated settles.
                    oldSlots = oldMenu.rows();
                    bindOldLabel(oldSlots.get(slot.index));
                }
            };
            optionsView.setOnItemClickListener((list, row, position, id) -> {
                if (!owns.getAsBoolean() || !optionsView.hasWindowFocus()) return;
                select.accept(wheel.index(position));
                picker.dismiss();
            });
            wheel.attach(optionsView, anchor, owns, select);
        }
    }

    private void showOldUnavailable() {
        Toast.makeText(home, R.string.desktop_old_menu_unavailable, Toast.LENGTH_SHORT).show();
    }

    private boolean openEditor() {
        if (closing || version != HomeMenuVersion.SHORTCUT || !isShowing() || getWindow() == null
                || !getWindow().getDecorView().hasWindowFocus()) return false;
        if (editor != null) return true;
        stopWaitingForLayout();
        tiles.cancel();
        motion.cancel();
        normal.setVisibility(View.GONE);
        HomeShortcutEditor current = new HomeShortcutEditor(
                this, content, shortcuts, this::leaveEditor, this::openEditorSettings);
        editor = current;
        if (!newModal.showEditor(getWindow(), () ->
                editor == current && !closing ? current.captureBackdrop() : null)) newModal.hide();
        current.show();
        prefs.retireTip(HomeMenuPreferences.Tip.ENTER_EDIT);
        return true;
    }

    private void leaveEditor() {
        if (editor == null) return;
        editor.close();
        editor = null;
        if (closing || !isShowing()) return;
        normal.setVisibility(View.VISIBLE);
        bind();
        setTitle(home.getString(R.string.home_menu_title, home.getString(version.label)));
        normalButtons();
        if (newModal.active()) newModal.focus();
        else if (version == HomeMenuVersion.SHORTCUT && !pinned.isEmpty()) grid.requestFocus();
    }

    private AlertDialog openEditorSettings(Runnable returned) {
        return HomeMenuSettings.open(home, this::bind,
                selected -> previewRows(selected, prefs.showsLabels(), oldMenu, shortcuts), returned);
    }

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        normalButtons();
    }

    private void normalButtons() {
        setCanceledOnTouchOutside(true);
        getButton(BUTTON_NEGATIVE).setVisibility(View.VISIBLE);
        getButton(BUTTON_NEGATIVE).setOnClickListener(v -> {
            if (exchange != null) exchange.dismiss();
            else dismiss();
        });
        getButton(BUTTON_NEUTRAL).setVisibility(View.VISIBLE);
        getButton(BUTTON_POSITIVE).setText(R.string.shortcut_pool_edit);
        getButton(BUTTON_POSITIVE).setVisibility(
                version == HomeMenuVersion.SHORTCUT ? View.VISIBLE : View.GONE);
        getButton(BUTTON_POSITIVE).setOnClickListener(v -> openEditor());
        getButton(BUTTON_NEUTRAL).setOnClickListener(v -> {
            if (version == HomeMenuVersion.QUICK) clearOldReveal();
            motion.cancel();
            stopWaitingForLayout();
            tiles.cancel();
            settings = HomeMenuSettings.open(home, this::bind,
                    selected -> previewRows(selected, prefs.showsLabels(), oldMenu, shortcuts));
        });
    }

    @Override @SuppressWarnings("deprecation")
    public void onBackPressed() {
        if (exchange != null) {
            exchange.dismiss();
            return;
        }
        if (version == HomeMenuVersion.QUICK && revealedOldRow != null) {
            clearOldReveal();
            return;
        }
        super.onBackPressed();
    }

    @Override protected void onStart() {
        super.onStart();
        syncNewModal();
        if (version == HomeMenuVersion.SHORTCUT && !pinned.isEmpty()) {
            grid.refreshRows(); // Read the current local day on every ordinary New visit.
            awaitingLayout = grid.getViewTreeObserver();
            awaitingLayout.addOnPreDrawListener(firstLayout);
        }
    }

    private boolean animateFirstLayout() {
        stopWaitingForLayout();
        if (!closing) tiles.start(true, openedUp, prefs.speed(), () -> {});
        return true;
    }

    private void stopWaitingForLayout() {
        if (awaitingLayout == null) return;
        // The observer acquired before Dialog.show attaches its decor may have merged.
        ViewTreeObserver observer = awaitingLayout.isAlive() ? awaitingLayout : grid.getViewTreeObserver();
        observer.removeOnPreDrawListener(firstLayout);
        awaitingLayout = null;
    }

    @Override public void onWindowFocusChanged(boolean hasFocus) {
        // A watch retained through slow list scrolling must not survive another
        // window owning the remaining pointer. The next deliberate DOWN rearms it.
        if (!hasFocus && motion != null) motion.cancel();
        super.onWindowFocusChanged(hasFocus);
    }

    @Override protected void onStop() {
        newModal.hide();
        stopWaitingForLayout();
        tiles.cancel();
        if (settings != null) settings.dismiss();
        if (editor != null) {
            editor.close();
            editor = null;
        }
        OldQuickMenuPanel oldExchange = exchange;
        exchange = null;
        if (oldExchange != null) oldExchange.remove();
        clearReplaceTouch();
        clearOldReveal();
        motion.cancel();
        super.onStop();
    }

    private void closeFromSwipe(Decision direction) {
        stopWaitingForLayout();
        closing = true;
        if (version != HomeMenuVersion.SHORTCUT
                || !tiles.start(false, direction == Decision.UP, prefs.speed(), this::dismiss)) {
            dismiss();
        }
    }

    @Override public boolean dispatchTouchEvent(MotionEvent event) {
        if (closing || dispatchReplaceOutside(event)) return true;
        if (exchange != null) return super.dispatchTouchEvent(event);
        HomeShortcutEditor editing = editor;
        if (editing != null) {
            if (editing.beforeTouch(event)) return true;
            try {
                return super.dispatchTouchEvent(event);
            } finally {
                editing.afterTouch(event);
            }
        }
        int action = event.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            oldTouchStream = version == HomeMenuVersion.QUICK;
            dropOldTouch = false;
        } else if (dropOldTouch) {
            if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                dropOldTouch = false;
            }
            return true;
        } else if (oldTouchStream) {
            if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                oldTouchStream = false;
            } else if (event.getPointerCount() > 1) {
                // At the window boundary, cancel before ViewGroup can split a
                // second pointer into another row or into the Replace button.
                dropOldTouch = true;
                oldTouchStream = false;
                motion.cancel();
                if (!captured) cancelChildren(event);
                captured = false;
                return true;
            }
        }
        if (action == MotionEvent.ACTION_DOWN) {
            captured = false;
            // The original normal Old/New menu keeps its vertical controller
            // active across the whole showing layer, including scrollable rows.
            // Only a qualifying MOVE takes the child stream; ordinary scrolling
            // and horizontal row actions retain their native touch handling.
            motion.start(event);
        } else {
            Decision result = motion.next(event);
            if (result == Decision.CAPTURE && !captured) {
                captured = true;
                cancelChildren(event);
            }
            if (result == Decision.UP || result == Decision.DOWN) closeFromSwipe(result);
            if (captured) return true;
        }
        return super.dispatchTouchEvent(event);
    }

    private void setReplaceScene(OldQuickMenuPanel panel) {
        if (exchange == panel) return;
        boolean coveringOldRows = exchange == null;
        exchange = panel;
        if (panel != null) exchangeOpenedAt = SystemClock.uptimeMillis();
        if (replaceTouchDown == null || replaceTouchRetired) return;
        // Returning to the same Old rows does not restore an earlier press. The
        // panel's removal cancels its own target; mounting leaves Old attached.
        replaceTouchRetired = true;
        if (coveringOldRows && !captured && !dropOldTouch) cancelChildren(replaceTouchDown);
    }

    private void clearReplaceTouch() {
        if (replaceTouchDown != null) {
            replaceTouchDown.recycle();
            replaceTouchDown = null;
        }
        replaceTouchOutside = false;
        replaceTouchRetired = false;
    }

    private boolean dispatchReplaceOutside(MotionEvent event) {
        int action = event.getActionMasked();
        OldQuickMenuPanel panel = exchange;
        if (action == MotionEvent.ACTION_OUTSIDE) {
            if (panel == null) return false; // Leave ordinary outside dismissal to Dialog.
            if (!precedesReplace(event)) dispatchReplaceNativeOutside(event, panel);
            return true;
        }

        if (action == MotionEvent.ACTION_DOWN) {
            clearReplaceTouch();
            if (panel != null || version == HomeMenuVersion.QUICK) {
                replaceTouchDown = MotionEvent.obtain(event);
            }
        }
        MotionEvent down = replaceTouchDown;
        if (down == null || down.getDownTime() != event.getDownTime()
                || down.getDeviceId() != event.getDeviceId()) {
            if (panel == null) return false;
            if (precedesReplace(event)) return true;
            if (action != MotionEvent.ACTION_UP || !isOutsideDecor(event)) return false;
            dispatchReplaceNativeOutside(event, panel);
            return true;
        }

        // A stream originating outside or in a retired scene cannot hit a later row.
        boolean onlyOutside = replaceTouchOutside;
        boolean retired = replaceTouchRetired || (panel != null && precedesReplace(event));
        if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            clearReplaceTouch();
        }
        if (retired) return true;
        if (panel != null && (action == MotionEvent.ACTION_DOWN || action == MotionEvent.ACTION_UP)
                && isOutsideDecor(event)) {
            if (action == MotionEvent.ACTION_DOWN) replaceTouchOutside = true;
            else if (!onlyOutside) cancelChildren(event);
            if (exchange == panel) dispatchReplaceNativeOutside(event, panel);
            return true;
        }
        return onlyOutside;
    }

    private boolean precedesReplace(MotionEvent event) {
        long downTime = event.getDownTime();
        return event.getEventTime() < exchangeOpenedAt
                || (downTime != 0 && downTime < exchangeOpenedAt);
    }

    private boolean isOutsideDecor(MotionEvent event) {
        Window window = getWindow();
        View decor = window == null ? null : window.peekDecorView();
        if (decor == null) return false;
        int slop = ViewConfiguration.get(getContext()).getScaledWindowTouchSlop();
        int x = (int) event.getX(), y = (int) event.getY();
        return x < -slop || y < -slop || x > decor.getWidth() + slop
                || y > decor.getHeight() + slop;
    }

    private void dispatchReplaceNativeOutside(MotionEvent event, OldQuickMenuPanel panel) {
        OldQuickMenuPanel previous = outsideCancelOwner;
        outsideCancelOwner = panel;
        try {
            // Let Dialog/Window make the native close decision (OUTSIDE or the
            // platform's coordinate event). Only its synchronous cancel is redirected.
            super.onTouchEvent(event);
        } finally {
            outsideCancelOwner = previous;
        }
    }

    @Override public void cancel() {
        OldQuickMenuPanel panel = outsideCancelOwner;
        if (panel == null) {
            super.cancel();
            return;
        }
        outsideCancelOwner = null;
        if (exchange == panel) panel.dismiss();
    }

    private void cancelChildren(MotionEvent event) {
        MotionEvent cancel = MotionEvent.obtain(event);
        cancel.setAction(MotionEvent.ACTION_CANCEL);
        try {
            super.dispatchTouchEvent(cancel);
        } finally {
            cancel.recycle();
        }
    }

    static BaseAdapter previewRows(HomeMenuVersion selected, boolean labels,
            HomeOldQuickMenu oldMenu, HomeShortcutPool shortcuts) {
        if (selected == HomeMenuVersion.QUICK) return oldMenu.previewRows();
        List<Item<AppInfo>> snapshot = shortcuts.pinned();
        return new Entries(shortcuts, labels, () -> snapshot);
    }

    private static final class Entries extends BaseAdapter {
        private final HomeShortcutPool shortcuts;
        private final Supplier<List<Item<AppInfo>>> rows;
        private final boolean labels;

        Entries(HomeShortcutPool shortcuts, boolean labels, Supplier<List<Item<AppInfo>>> rows) {
            this.shortcuts = shortcuts;
            this.labels = labels;
            this.rows = rows;
        }

        @Override public int getCount() { return rows.get().size(); }
        @Override public Object getItem(int index) { return rows.get().get(index); }
        @Override public long getItemId(int index) { return index; }

        @Override public View getView(int index, View recycled, ViewGroup parent) {
            ShortcutTileView tile = ShortcutTileView.obtain(recycled, parent.getContext());
            Item<AppInfo> item = rows.get().get(index);
            tile.bind(item.preset.id, shortcuts.title(item), shortcuts.description(item), shortcuts.icon(item),
                    labels, item.activity == null || item.activity.currentUser);
            return tile;
        }
    }
}
