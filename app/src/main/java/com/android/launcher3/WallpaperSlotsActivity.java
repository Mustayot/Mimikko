package com.android.launcher3;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.KeyguardManager;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ResolveInfo;
import android.graphics.Bitmap;
import android.graphics.Point;
import android.net.Uri;
import android.os.Bundle;
import android.os.CancellationSignal;
import android.view.Gravity;
import android.view.View;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;

import org.mimikko.launcher.discover.WallpaperSearchPane;

import java.io.IOException;
import java.time.Instant;
import java.util.EnumMap;
import java.util.List;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.function.BooleanSupplier;
import java.util.function.Consumer;

/** Private M235 with offline M233 search and M234 Wallpaper Settings. */
public class WallpaperSlotsActivity extends Activity {
    private static final String SETTINGS = "local_wallpaper_settings";
    private static final String INTERRUPTED = "local_wallpaper_interrupted";
    private static final String SEARCH_STATE = "local_wallpaper_search_state";
    private static final String DECK_STATE = "local_wallpaper_deck_position";
    private static final int SLOT_WIDTH_DP = 140;
    private static final int SLOT_MARGIN_DP = 4;
    private static final AtomicInteger NEXT_PICK = new AtomicInteger(0x6300);
    private static final ThreadPoolExecutor IO = worker();
    private static final ThreadPoolExecutor ABORT = worker();

    private static ThreadPoolExecutor worker() {
        ThreadPoolExecutor pool = new ThreadPoolExecutor(1, 1, 20, TimeUnit.SECONDS,
                new ArrayBlockingQueue<>(2));
        pool.allowCoreThreadTimeOut(true);
        return pool;
    }

    private static final class Ticket {
        final CancellationSignal cancel = new CancellationSignal();
        final View writeWindow;
        final AlertDialog confirmation;
        private final BooleanSupplier active, locked;
        private ViewTreeObserver observer;
        volatile boolean retired;
        private final ViewTreeObserver.OnWindowFocusChangeListener focus = focused -> {
            if (!focused) revoke();
        };
        private final View.OnAttachStateChangeListener attachment = new View.OnAttachStateChangeListener() {
            @Override public void onViewAttachedToWindow(View view) { }
            @Override public void onViewDetachedFromWindow(View view) { revoke(); }
        };

        Ticket(View writeWindow, AlertDialog confirmation, BooleanSupplier active, BooleanSupplier locked) {
            this.writeWindow = writeWindow;
            this.confirmation = confirmation;
            this.active = active;
            this.locked = locked;
        }

        boolean writing() { return writeWindow != null; }

        void watch() {
            if (!writing()) return;
            observer = writeWindow.getViewTreeObserver();
            if (!observer.isAlive()) throw new IllegalStateException();
            observer.addOnWindowFocusChangeListener(focus);
            writeWindow.addOnAttachStateChangeListener(attachment);
            if (!writeWindow.isAttachedToWindow() || !writeWindow.hasWindowFocus()) revoke();
        }

        void unwatch() {
            if (observer != null) {
                if (observer.isAlive()) observer.removeOnWindowFocusChangeListener(focus);
                writeWindow.removeOnAttachStateChangeListener(attachment);
                observer = null;
            }
        }

        void revoke() { retired = true; }

        void check() throws IOException {
            if (retired) throw new WallpaperSlotStore.Interrupted();
            cancel.throwIfCanceled();
        }

        void checkMutation() throws IOException {
            check();
            if (!writing() || !active.getAsBoolean() || locked.getAsBoolean() || !active.getAsBoolean()) {
                throw new WallpaperSlotStore.Interrupted();
            }
            // The lock query may itself cross Binder. Focus/attachment retirement is one-shot.
            check();
        }
    }

    private static final class Pick {
        final int request, slot;
        final long generation;
        final WallpaperSlots.Mode deck;
        Pick(int request, long generation, WallpaperSlots.Mode deck, int slot) {
            this.request = request;
            this.generation = generation;
            this.deck = deck;
            this.slot = slot;
        }
    }

    private interface Action<T> { T run(Ticket ticket) throws IOException; }

    private WallpaperSlotStore files;
    private WallpaperSlots state;
    private LinearLayout toolbar, list;
    private AlertDialog dialog;
    private AlertDialog readOnlyHelp;
    private Ticket work;
    private Pick pending;
    private AlertDialog sourceChoice;
    private final OwnedStillCapture capture = new OwnedStillCapture(this, this::captureForeground);
    private WallpaperSearchPane search;
    private final ThreadPoolExecutor thumbnailWorker = worker();
    private ImageView[] visibleThumbnails;
    private final EnumMap<WallpaperSlots.Mode, Integer> deckPositions =
            new EnumMap<>(WallpaperSlots.Mode.class);
    private WallpaperDeckViewport visibleDeck;
    private int deckSlotWidth, deckSlotMargin;
    private final WallpaperDeckThumbnails thumbnails = new WallpaperDeckThumbnails();

    private void retireThumbnails() {
        thumbnails.retire();
        thumbnailWorker.getQueue().clear();
        if (visibleThumbnails != null) {
            for (ImageView image : visibleThumbnails) {
                if (image != null) image.setImageDrawable(null);
            }
            visibleThumbnails = null;
        }
    }

    private boolean settings;
    private volatile boolean resumed, closed;
    private int message;

    public static void open(Context context) {
        context.startActivity(new Intent(context, WallpaperSlotsActivity.class)
                .addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP));
    }

    @Override protected void onCreate(Bundle saved) {
        super.onCreate(saved);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        files = new WallpaperSlotStore(getNoBackupFilesDir().toPath());
        settings = saved != null && saved.getBoolean(SETTINGS);
        message = saved != null && saved.getBoolean(INTERRUPTED) ? R.string.local_wallpaper_interrupted : 0;
        // Keep the laid-out strip's unit, even if Resources changes before this owner saves.
        deckSlotWidth = dp(SLOT_WIDTH_DP);
        deckSlotMargin = dp(SLOT_MARGIN_DP);
        restoreDeckPositions(saved);
        Bundle previousSearch = saved == null || settings ? null : saved.getBundle(SEARCH_STATE);
        if (previousSearch != null) {
            search = WallpaperSearchPane.restore(this, pane -> search == pane && ready(),
                    this::render, previousSearch);
        }
        list = column();
        list.setPadding(dp(16), dp(12), dp(16), dp(24));
        ScrollView scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.addView(list);
        LinearLayout shell = column();
        toolbar = new LinearLayout(this);
        shell.addView(toolbar, new LinearLayout.LayoutParams(-1, -2));
        shell.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1));
        setContentView(shell);
        render();
    }

    @Override protected void onResume() {
        super.onResume();
        resumed = true;
        prepareCapture();
        if (search != null && search.editing()) render();
        if (settings && pending == null && work == null && dialog == null) reload(message);
    }

    @Override public void onWindowFocusChanged(boolean focused) {
        super.onWindowFocusChanged(focused);
        if (focused) prepareCapture();
        else interruptCaptureDecode();
    }

    @Override protected void onPause() {
        resumed = false;
        interruptCaptureDecode();
        retireThumbnails();
        Ticket current = work;
        if (current != null && current.writing()) current.revoke();
        super.onPause();
    }

    @Override protected void onSaveInstanceState(Bundle saved) {
        super.onSaveInstanceState(saved);
        saved.putBoolean(SETTINGS, settings);
        saved.putBoolean(INTERRUPTED, work != null || pending != null
                || (dialog != null && dialog != readOnlyHelp));
        if (search != null) saved.putBundle(SEARCH_STATE, search.saveState());
        saveDeckPositions(saved);
    }

    @Override protected void onDestroy() {
        retire();
        super.onDestroy();
    }

    @Override public void onBackPressed() {
        if (search != null) {
            if (!search.back()) {
                closeSearch();
                render();
            }
            return;
        }
        if (settings && work == null && pending == null) {
            settings = false;
            message = 0;
            render();
        } else {
            retire();
            finish();
        }
    }

    private boolean owns() { return !closed && !isDestroyed() && !isFinishing(); }

    private boolean ready() { return owns() && resumed && pending == null && work == null && dialog == null; }

    private void retire() {
        closed = true;
        retireThumbnails();
        thumbnailWorker.shutdownNow();
        closeSearch();
        pending = null;
        sourceChoice = null;
        capture.close();
        if (dialog != null) dialog.dismiss();
        Ticket stopped = work;
        work = null;
        if (stopped != null) {
            stopped.revoke();
            stopped.unwatch();
            try { ABORT.execute(stopped.cancel::cancel); } catch (RuntimeException unavailable) { }
        }
    }

    private LinearLayout column() {
        LinearLayout column = new LinearLayout(this);
        column.setOrientation(LinearLayout.VERTICAL);
        return column;
    }

    private int dp(int value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }

    private TextView text(LinearLayout group, int resource, int size) {
        TextView label = new TextView(this);
        label.setTextSize(size);
        label.setText(resource);
        group.addView(label);
        return label;
    }

    private void action(LinearLayout group, int resource, Runnable choice) {
        Button control = new Button(this);
        control.setAllCaps(false);
        control.setText(resource);
        control.setEnabled(work == null && pending == null);
        control.setOnClickListener(v -> {
            if (ready() && v.isAttachedToWindow() && v.isShown() && v.hasWindowFocus()) choice.run();
        });
        group.addView(control);
    }

    private void bindWallpaperToolbar(int heading, boolean catalog) {
        View bar = getLayoutInflater().inflate(R.layout.wallpaper_toolbar, toolbar, false);
        TextView label = bar.findViewById(R.id.wallpaper_toolbar_title);
        label.setText(heading);
        ImageButton leading = bar.findViewById(R.id.wallpaper_toolbar_leading);
        leading.setImageTintList(label.getTextColors());
        ImageButton settingsAction = bar.findViewById(R.id.wallpaper_toolbar_settings);
        if (catalog) {
            // M235 replaces the normal navigation slot with Search, not a second Back icon.
            leading.setImageResource(R.drawable.drawer_search_mark);
            leading.setContentDescription(getString(R.string.discover_search_wallpapers));
            bindToolbarAction(bar, leading, this::openSearch);
            settingsAction.setImageTintList(label.getTextColors());
            bindToolbarAction(bar, settingsAction, this::openSettings);
        } else {
            bindToolbarAction(bar, leading, this::onBackPressed);
            settingsAction.setVisibility(View.INVISIBLE); // Keep an equal title gutter on both sides.
        }
        toolbar.addView(bar);
    }

    private void bindToolbarAction(View bar, View button, Runnable choice) {
        button.setEnabled(work == null && pending == null);
        button.setOnClickListener(v -> {
            if (bar.getParent() == toolbar && v.getParent() == bar && ready() && v.isEnabled()
                    && v.isAttachedToWindow() && v.isShown() && v.hasWindowFocus()) choice.run();
        });
    }

    private void render() {
        if (!owns()) return;
        retainDeckPosition();
        retireThumbnails();
        list.removeAllViews();
        toolbar.removeAllViews();
        if (search != null) {
            setTitle(search.title());
            if (!search.editing()) bindWallpaperToolbar(R.string.discover_search_wallpapers, false);
            search.render(list, toolbar, this::cancelSearch);
            return;
        }
        int heading = settings ? R.string.local_wallpaper_settings : R.string.local_wallpaper_catalog_title;
        setTitle(heading);
        bindWallpaperToolbar(heading, !settings);
        if (!settings) {
            text(list, R.string.local_wallpaper_catalog_unavailable, 16);
            return;
        }
        action(list, R.string.local_wallpaper_gallery, this::gallery);
        text(list, R.string.local_wallpaper_scope, 14);
        if (message != 0) {
            TextView status = text(list, message, 14);
            status.setAccessibilityLiveRegion(View.ACCESSIBILITY_LIVE_REGION_POLITE);
        }
        if (state == null) {
            action(list, R.string.local_wallpaper_retry, () -> reload(0));
            return;
        }
        WallpaperSlots current = state;
        deck(current, WallpaperSlots.Mode.WEEKLY, R.string.local_wallpaper_weekly);
        deck(current, WallpaperSlots.Mode.ROTATING, R.string.local_wallpaper_rotating);
    }

    private void openSettings() {
        if (settings || search != null || !ready()) return;
        settings = true;
        reload(0);
    }

    private void cancelSearch() {
        if (search == null || !search.editing() || !ready()) return;
        closeSearch();
        render();
    }

    private void openSearch() {
        if (settings || search != null || !ready()) return;
        search = new WallpaperSearchPane(this, pane -> search == pane && ready(), this::render);
        render();
        search.focusOnEntry();
    }

    private void closeSearch() {
        WallpaperSearchPane retired = search;
        search = null;
        if (retired != null) retired.close();
    }

    private void gallery() {
        if (!settings || !ready() || !hasWindowFocus()) return;
        try {
            Intent request = WallpaperSlotsPlatform.gallery();
            List<ResolveInfo> matches = getPackageManager().queryIntentActivities(request, 0);
            if (matches.size() > 1) {
                // Original M234 opens the first resolved Gallery's ordinary app entry.
                String first = matches.get(0).activityInfo.packageName;
                if (first == null || first.isEmpty()) throw new IllegalStateException("Missing Gallery package");
                request = new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER).setPackage(first);
            }
            if (settings && ready() && hasWindowFocus()) startActivity(request);
            return;
        } catch (RuntimeException unavailable) {
            // The original fallback passes only the image MIME type, never a file or grant.
        }
        if (!settings || !ready() || !hasWindowFocus()) return;
        try {
            startActivity(new Intent(Intent.ACTION_VIEW).setType("image/*"));
        } catch (RuntimeException unsupported) {
            if (!settings || !ready() || !hasWindowFocus()) return;
            message = R.string.local_wallpaper_gallery_unavailable;
            render();
        }
    }

    private void reload(int notification) {
        perform(ticket -> files.load(), fresh -> {
            state = fresh;
            message = notification;
            render();
        }, R.string.local_wallpaper_state_error);
    }

    private void bindDeckHeader(WallpaperSlots snapshot, WallpaperSlots.Mode mode, int name) {
        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setMinimumHeight(dp(48));

        TextView title = new TextView(this);
        title.setText(name);
        title.setTextSize(16);
        // The trailing Switch exposes this name and its checked state.
        title.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
        header.addView(title, new LinearLayout.LayoutParams(0, -2, 1));

        boolean weekly = mode == WallpaperSlots.Mode.WEEKLY;
        ImageButton help = new ImageButton(this);
        help.setImageResource(android.R.drawable.ic_menu_help);
        help.setImageTintList(title.getTextColors());
        help.setScaleType(ImageView.ScaleType.FIT_CENTER);
        // 14dp mark inside its own 48dp touch target, adapting c6.
        help.setPadding(dp(17), dp(17), dp(17), dp(17));
        help.setContentDescription(getString(weekly ? R.string.local_wallpaper_weekly_help
                : R.string.local_wallpaper_rotating_help));
        help.setEnabled(settings && ready());
        help.setOnClickListener(v -> {
            if (state != snapshot || !settings || !ready() || !v.isEnabled()
                    || v.getParent() != header || header.getParent() != list || !v.isAttachedToWindow()
                    || !v.isShown() || !v.hasWindowFocus()) return;
            showDeckHelp(weekly ? R.string.local_wallpaper_weekly_help_body
                    : R.string.local_wallpaper_rotating_help_body);
        });
        header.addView(help, new LinearLayout.LayoutParams(dp(48), dp(48)));

        Switch select = new Switch(this);
        select.setShowText(false);
        select.setContentDescription(getString(name));
        select.setMinimumWidth(dp(48));
        select.setMinimumHeight(dp(48));
        bindOwnedSwitch(select, snapshot, () -> state != null && state.mode == mode,
                selected -> performWrite(null, ticket -> files.mode(snapshot.generation,
                        selected ? mode : WallpaperSlots.Mode.OFF, ticket::checkMutation),
                        changed -> updated(changed, 0), R.string.local_wallpaper_state_error), header);
        header.addView(select, new LinearLayout.LayoutParams(-2, -2));
        list.addView(header);
    }

    private void showDeckHelp(int explanation) {
        AlertDialog choice = new AlertDialog.Builder(this).setTitle(R.string.local_wallpaper_help_title)
                .setMessage(explanation).setPositiveButton(R.string.local_wallpaper_help_done, null).create();
        readOnlyHelp = choice;
        confirm(choice, AlertDialog::dismiss, () -> {
            if (readOnlyHelp == choice) readOnlyHelp = null;
        });
    }

    private void retainDeckPosition() {
        if (settings) rememberVisibleDeck();
        else deckPositions.clear();
        visibleDeck = null;
    }

    private void rememberVisibleDeck() {
        if (visibleDeck != null && visibleDeck.getParent() == list) {
            deckPositions.put(visibleDeck.mode, visibleDeck.offsetFromStart());
        }
    }

    private int deckPitch() {
        return deckSlotWidth + deckSlotMargin;
    }

    private void saveDeckPositions(Bundle saved) {
        if (!settings) return;
        rememberVisibleDeck();
        // Just the two logical positions and their measurement unit, not a picker or deck state.
        saved.putIntArray(DECK_STATE, new int[] {deckPitch(),
                deckPositions.getOrDefault(WallpaperSlots.Mode.WEEKLY, 0),
                deckPositions.getOrDefault(WallpaperSlots.Mode.ROTATING, 0)});
    }

    private void restoreDeckPositions(Bundle saved) {
        if (!settings || saved == null) return;
        int[] offsets = saved.getIntArray(DECK_STATE);
        if (offsets == null || offsets.length != 3 || offsets[0] <= 0) return;
        long previousStrip = (long) offsets[0] * WallpaperSlots.COUNT;
        if (offsets[1] < 0 || offsets[1] > previousStrip
                || offsets[2] < 0 || offsets[2] > previousStrip) return;
        int pitch = deckPitch();
        if (pitch <= 0) return;
        deckPositions.put(WallpaperSlots.Mode.WEEKLY, scaleDeckOffset(offsets[1], offsets[0], pitch));
        deckPositions.put(WallpaperSlots.Mode.ROTATING, scaleDeckOffset(offsets[2], offsets[0], pitch));
    }

    private static int scaleDeckOffset(int value, int oldPitch, int pitch) {
        // Preserve the slot and the fractional distance into it if density changes.
        return (int) Math.min(Integer.MAX_VALUE, ((long) value * pitch + oldPitch / 2) / oldPitch);
    }

    private WallpaperDeckViewport mountDeckViewport(WallpaperSlots.Mode mode) {
        visibleDeck = new WallpaperDeckViewport(this, mode, deckPositions.getOrDefault(mode, 0));
        return visibleDeck;
    }

    private void deck(WallpaperSlots snapshot, WallpaperSlots.Mode mode, int name) {
        bindDeckHeader(snapshot, mode, name);
        if (snapshot.mode != mode) return;
        automation(snapshot, mode);
        action(list, mode == WallpaperSlots.Mode.WEEKLY ? R.string.local_wallpaper_today
                : R.string.local_wallpaper_next, () -> showSaved(snapshot, mode, -1));
        WallpaperDeckViewport scroll = mountDeckViewport(mode);
        scroll.setFillViewport(false);
        LinearLayout row = new LinearLayout(this);
        scroll.addView(row);
        String[] days = getResources().getStringArray(R.array.local_wallpaper_days);
        ImageView[] images = visibleThumbnails = new ImageView[WallpaperSlots.COUNT];
        for (int i = 0; i < WallpaperSlots.COUNT; i++) {
            int slot = i;
            LinearLayout column = column();
            boolean weekly = mode == WallpaperSlots.Mode.WEEKLY;
            String label = weekly ? days[i] : getString(R.string.local_wallpaper_position, i + 1);
            boolean filled = snapshot.get(mode, slot) != null;
            View tile = getLayoutInflater().inflate(R.layout.wallpaper_slot_tile, column, false);
            ImageView image = tile.findViewById(R.id.wallpaper_tile_picture);
            images[i] = image;
            image.setScaleType(filled ? ImageView.ScaleType.FIT_CENTER : ImageView.ScaleType.CENTER);
            if (!filled) image.setImageResource(android.R.drawable.ic_input_add);
            TextView day = tile.findViewById(R.id.wallpaper_tile_day);
            day.setText(label);
            day.setVisibility(weekly ? View.VISIBLE : View.GONE);
            View clear = tile.findViewById(R.id.wallpaper_tile_clear);
            clear.setVisibility(filled ? View.VISIBLE : View.GONE);
            bindSlotControl(image, snapshot, label, filled ? R.string.local_wallpaper_change
                    : R.string.local_wallpaper_choose, () -> chooseSource(snapshot, mode, slot));
            if (filled) bindSlotControl(clear, snapshot, label, R.string.local_wallpaper_clear,
                    () -> confirmClear(snapshot, mode, slot, label));
            column.addView(tile);
            if (filled) action(column, R.string.local_wallpaper_preview,
                    () -> showSaved(snapshot, mode, slot));
            LinearLayout.LayoutParams position = new LinearLayout.LayoutParams(deckSlotWidth, -2);
            position.setMarginStart(deckSlotMargin);
            row.addView(column, position);
        }
        list.addView(scroll);
        if (ready()) {
            thumbnails.load(snapshot, mode, thumbnailWorker, this::runOnUiThread,
                    slot -> WallpaperSlotThumbnail.decode(files.preview(
                            files.offer(snapshot.generation, mode, slot))),
                    (slot, bitmap) -> {
                        if (state == snapshot && settings && resumed && owns()) {
                            images[slot].setImageBitmap(bitmap);
                        }
                    });
        }
    }

    private void bindSlotControl(View control, WallpaperSlots snapshot, String label,
            int verb, Runnable action) {
        control.setContentDescription(label + ": " + getString(verb));
        control.setEnabled(ready());
        control.setOnClickListener(v -> {
            if (state == snapshot && settings && ready() && v.isEnabled()
                    && v.isAttachedToWindow() && v.isShown() && v.hasWindowFocus()) action.run();
        });
    }

    private void automation(WallpaperSlots snapshot, WallpaperSlots.Mode mode) {
        boolean weekly = mode == WallpaperSlots.Mode.WEEKLY;
        Switch automatic = new Switch(this);
        automatic.setMinimumHeight(dp(48));
        automatic.setText(weekly ? R.string.local_wallpaper_weekly_automatic
                : R.string.local_wallpaper_rotating_automatic);
        bindOwnedSwitch(automatic, snapshot,
                () -> state != null && state.mode == mode
                        && (weekly ? state.automaticWeekly : state.automaticRotating),
                enabled -> performWrite(null, ticket -> weekly
                        ? files.automaticWeekly(snapshot.generation, enabled, ticket::checkMutation)
                        : files.automaticRotating(snapshot.generation, enabled, ticket::checkMutation),
                        changed -> updated(changed, 0), R.string.local_wallpaper_state_error), list);
        list.addView(automatic);
        text(list, weekly ? R.string.local_wallpaper_weekly_automatic_hint
                : R.string.local_wallpaper_rotating_automatic_hint, 13);
    }

    private void bindOwnedSwitch(Switch control, WallpaperSlots snapshot,
            BooleanSupplier persisted, Consumer<Boolean> change, LinearLayout owner) {
        control.setChecked(persisted.getAsBoolean());
        control.setEnabled(settings && ready());
        boolean[] rebinding = {false};
        // Dragging the native thumb can change checked state without a click.
        control.setOnCheckedChangeListener((button, requested) -> {
            if (rebinding[0]) return;
            boolean confirmed = persisted.getAsBoolean();
            boolean admit = requested != confirmed && settings && state == snapshot && ready()
                    && (owner == list || owner.getParent() == list) && button.getParent() == owner
                    && button.isAttachedToWindow() && button.isShown() && button.hasWindowFocus();
            // Show only the stored choice until a successful worker result rebinds.
            // Reverting the visual thumb is not another user operation.
            rebinding[0] = true;
            try {
                button.setChecked(confirmed);
            } finally {
                rebinding[0] = false;
            }
            if (admit) change.accept(requested);
        });
    }

    private void updated(WallpaperSlots changed, int notification) {
        state = changed;
        message = notification;
        render();
    }

    private void confirmClear(WallpaperSlots snapshot, WallpaperSlots.Mode deck, int slot, String label) {
        AlertDialog choice = new AlertDialog.Builder(this).setTitle(R.string.local_wallpaper_clear)
                .setMessage(getString(R.string.local_wallpaper_clear_prompt, label))
                .setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(R.string.local_wallpaper_clear, null).create();
        confirm(choice, window -> performWrite(window,
                ticket -> files.clear(snapshot.generation, deck, slot, ticket::checkMutation),
                changed -> updated(changed, R.string.local_wallpaper_cleared), R.string.local_wallpaper_state_error));
    }

    // Original M234 px opens a single-image album with camera enabled for either deck.
    // The native source sheet keeps the existing document route without enumerating media.
    private void chooseSource(WallpaperSlots snapshot, WallpaperSlots.Mode deck, int slot) {
        if (!settings || state != snapshot || !ready() || !hasWindowFocus() || locked()) return;
        AlertDialog source = new AlertDialog.Builder(this).setTitle(R.string.local_wallpaper_pick_title)
                .setPositiveButton(R.string.local_wallpaper_choose, null)
                .setNeutralButton(R.string.photo_capture, null)
                .setNegativeButton(android.R.string.cancel, null).create();
        dialog = sourceChoice = source;
        source.setOnDismissListener(d -> {
            if (sourceChoice == source) sourceChoice = null;
            if (dialog == source) dialog = null;
        });
        try {
            secure(source);
            source.show();
            source.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> {
                if (!ownsSource(source, v, snapshot)) return;
                sourceChoice = dialog = null;
                source.dismiss();
                choose(snapshot, deck, slot);
            });
            source.getButton(AlertDialog.BUTTON_NEUTRAL).setOnClickListener(v -> {
                if (!ownsSource(source, v, snapshot)) return;
                // begin() validates the still-focused source sheet before launching the camera.
                boolean started = takePhoto(snapshot, deck, slot);
                sourceChoice = dialog = null;
                source.dismiss();
                if (!started) {
                    // The failed launch leaves the Activity live. Rebind after clearing
                    // the modal owner; otherwise ready() disables every slot tile.
                    message = R.string.local_wallpaper_picker_error;
                    render();
                }
            });
        } catch (RuntimeException unavailable) {
            sourceChoice = dialog = null;
            if (source.isShowing()) source.dismiss();
            message = R.string.local_wallpaper_picker_error;
            render();
        }
    }

    private boolean ownsSource(AlertDialog source, View button, WallpaperSlots snapshot) {
        return sourceChoice == source && dialog == source && source.isShowing() && owns() && resumed
                && settings && state == snapshot && pending == null && work == null && !locked()
                && button.isAttachedToWindow() && button.isShown() && button.hasWindowFocus();
    }

    private boolean captureForeground() {
        if (!owns() || !settings || !resumed) return false;
        if (sourceChoice == null) return dialog == null && hasWindowFocus();
        Window window = sourceChoice.getWindow();
        return dialog == sourceChoice && sourceChoice.isShowing() && window != null
                && window.getDecorView().hasWindowFocus();
    }

    private void prepareCapture() {
        if (pending == null || pending.request != -1) return;
        capture.deliver(); // Results can precede resume/focus; never replay a capture on recreation.
        if (pending != null && pending.request == -1 && captureForeground() && !capture.pending()) {
            pending = null;
            message = R.string.local_wallpaper_interrupted;
            render();
        }
    }

    private void interruptCaptureDecode() {
        if (capture.cancelDecode()) {
            pending = null;
            message = R.string.local_wallpaper_interrupted;
            render();
        }
    }

    private boolean takePhoto(WallpaperSlots snapshot, WallpaperSlots.Mode deck, int slot) {
        if (pending != null || work != null || state != snapshot || !captureForeground() || locked()) return false;
        WallpaperCenterCrop frame;
        try {
            frame = importFrame();
        } catch (RuntimeException unavailable) {
            return false;
        }
        capture.reapAbandoned();
        Pick target = new Pick(-1, snapshot.generation, deck, slot);
        pending = target;
        // One private camera file, one worker, one framed output. Never accept receipt pixels or URI.
        final WallpaperImportFrame.Result[] encoded = new WallpaperImportFrame.Result[1];
        boolean started = capture.begin(input -> {
            Bitmap pixels = WallpaperImportDecode.decode(input, frame);
            try {
                encoded[0] = WallpaperImportFrame.encodeImport(pixels, frame);
            } finally {
                pixels.recycle();
            }
            return WallpaperSlotsPlatform.preview(encoded[0].imageBytes);
        }, preview -> {
            if (pending != target || state != snapshot || !captureForeground() || locked()) {
                if (preview != null) preview.recycle();
                if (pending == target) pending = null;
                return;
            }
            pending = null;
            if (preview == null || encoded[0] == null) {
                if (preview != null) preview.recycle();
                message = R.string.local_wallpaper_picker_error;
                render();
                return;
            }
            showImported(target, new Imported(preview, encoded[0].imageBytes, encoded[0].reduced));
        });
        if (!started) pending = null;
        return started;
    }

    private void choose(WallpaperSlots snapshot, WallpaperSlots.Mode deck, int slot) {
        if (state != snapshot || !ready()) return;
        int request = NEXT_PICK.getAndIncrement();
        if (request < 0x6300 || request >= 0x7000) {
            message = R.string.local_wallpaper_picker_error;
            render();
            return;
        }
        pending = new Pick(request, snapshot.generation, deck, slot);
        try {
            startActivityForResult(WallpaperSlotsPlatform.pick(), request);
        } catch (RuntimeException unavailable) {
            pending = null;
            message = R.string.local_wallpaper_picker_error;
            render();
        }
    }

    @Override protected void onActivityResult(int request, int result, Intent receipt) {
        super.onActivityResult(request, result, receipt);
        if (capture.receive(request, result)) return;
        Pick target = pending;
        if (!owns() || target == null || target.request < 0 || request != target.request) return;
        pending = null;
        if (result != RESULT_OK) { render(); return; }
        Uri uri;
        try {
            uri = WallpaperSlotsPlatform.selected(receipt, getPackageName());
        } catch (RuntimeException malformed) {
            uri = null;
        }
        if (uri == null) {
            message = R.string.local_wallpaper_picker_error;
            render();
            return;
        }
        WallpaperCenterCrop frame;
        try {
            frame = importFrame();
        } catch (RuntimeException unavailable) {
            message = R.string.local_wallpaper_picker_error;
            render();
            return;
        }
        Uri selected = uri;
        performImport(ticket -> {
            WallpaperImportFrame.Result framed;
            Bitmap bitmap = WallpaperSlotsPlatform.read(getContentResolver(), selected, ticket.cancel, frame);
            try {
                ticket.check();
                framed = WallpaperImportFrame.encodeImport(bitmap, frame);
            } finally {
                bitmap.recycle();
            }
            ticket.check();
            Bitmap exact = WallpaperSlotsPlatform.preview(framed.imageBytes);
            try {
                ticket.check();
                return new Imported(exact, framed.imageBytes, framed.reduced);
            } catch (IOException | RuntimeException rejected) {
                exact.recycle();
                throw rejected;
            }
        }, copy -> showImported(target, copy), R.string.local_wallpaper_picker_error);
    }

    private void showImported(Pick target, Imported copy) {
        preview(copy.bitmap, R.string.local_wallpaper_save,
                copy.reduced ? R.string.local_wallpaper_import_reduced : R.string.local_wallpaper_import_frame,
                window -> performWrite(window,
                ticket -> files.save(target.generation, target.deck, target.slot, copy.imageBytes, ticket::checkMutation),
                changed -> updated(changed, R.string.local_wallpaper_saved), R.string.local_wallpaper_state_error));
    }

    private WallpaperCenterCrop importFrame() {
        // Original M234 uses the owning display's full pixel aspect, not the picker/window bounds.
        Point display = new Point();
        getWindowManager().getDefaultDisplay().getRealSize(display);
        return new WallpaperCenterCrop(display.x, display.y);
    }

    private static final class Imported {
        final Bitmap bitmap;
        final byte[] imageBytes;
        final boolean reduced;
        Imported(Bitmap bitmap, byte[] imageBytes, boolean reduced) {
            this.bitmap = bitmap; this.imageBytes = imageBytes; this.reduced = reduced;
        }
    }

    private static final class SavedPreview {
        final Bitmap bitmap;
        final WallpaperSlotStore.Offer offer;
        SavedPreview(Bitmap bitmap, WallpaperSlotStore.Offer offer) {
            this.bitmap = bitmap;
            this.offer = offer;
        }
    }

    private void showSaved(WallpaperSlots snapshot, WallpaperSlots.Mode deck, int slot) {
        perform(ticket -> {
            WallpaperSlotStore.Offer offer = slot < 0 ? files.next(snapshot.generation, Instant.now())
                    : files.offer(snapshot.generation, deck, slot);
            return new SavedPreview(WallpaperSlotsPlatform.preview(files.preview(offer)), offer);
        }, copy -> preview(copy.bitmap, R.string.local_wallpaper_apply, R.string.local_wallpaper_apply_prompt,
                window -> performWrite(window,
                ticket -> files.apply(copy.offer, Instant.now(), ticket::checkMutation,
                        imageBytes -> WallpaperSlotsPlatform.applyHome(this, imageBytes, ticket::checkMutation)),
                applied -> updated(applied.state, applied.cursorRecorded ? R.string.local_wallpaper_applied
                        : R.string.local_wallpaper_applied_cursor_failed), R.string.local_wallpaper_apply_failed)),
                R.string.local_wallpaper_missing);
    }

    private void preview(Bitmap bitmap, int accept, int explanation, Consumer<AlertDialog> confirmed) {
        if (!ready()) { bitmap.recycle(); return; }
        // The asynchronous read disabled the underlying controls. Restore them before the modal.
        render();
        ImageView image = new ImageView(this);
        image.setScaleType(ImageView.ScaleType.FIT_CENTER);
        image.setImageBitmap(bitmap);
        LinearLayout content = column();
        content.addView(image, -1, dp(280));
        text(content, explanation, 14);
        AlertDialog choice = new AlertDialog.Builder(this).setTitle(R.string.local_wallpaper_preview)
                .setView(content).setNegativeButton(android.R.string.cancel, null)
                .setPositiveButton(accept, null).create();
        confirm(choice, confirmed, () -> {
            image.setImageDrawable(null);
            bitmap.recycle();
        });
    }

    private void confirm(AlertDialog choice, Consumer<AlertDialog> action) { confirm(choice, action, () -> { }); }

    private void confirm(AlertDialog choice, Consumer<AlertDialog> action, Runnable released) {
        if (!ready()) { released.run(); return; }
        dialog = choice;
        choice.setOnDismissListener(d -> {
            if (dialog == choice) dialog = null;
            released.run();
        });
        try {
            secure(choice);
            choice.show();
            choice.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> {
                if (dialog != choice || !owns() || !resumed || !choice.isShowing() || !v.hasWindowFocus()) return;
                // Retain the focused dialog until its write finishes: dismissing it first would
                // either launch during a focus gap or incorrectly retire the valid confirmation.
                action.accept(choice);
            });
        } catch (RuntimeException unavailable) {
            dialog = null;
            if (choice.isShowing()) choice.dismiss();
            else released.run();
            message = R.string.local_wallpaper_state_error;
            render();
        }
    }

    private boolean locked() {
        KeyguardManager keyguard = getSystemService(KeyguardManager.class);
        return keyguard == null || keyguard.isKeyguardLocked() || keyguard.isDeviceLocked();
    }

    private <T> void perform(Action<T> action, Consumer<T> success, int failure) {
        runWork(null, null, action, success, failure, null);
    }

    private void performImport(Action<Imported> action, Consumer<Imported> success, int failure) {
        runWork(null, null, action, success, failure, copy -> copy.bitmap.recycle());
    }

    private <T> void performWrite(AlertDialog confirmation, Action<T> action, Consumer<T> success, int failure) {
        if (!owns() || !resumed || pending != null || work != null) return;
        if (confirmation == null ? dialog != null : dialog != confirmation || !confirmation.isShowing()) return;
        Window window = confirmation == null ? getWindow() : confirmation.getWindow();
        View owner = window == null ? null : window.getDecorView();
        if (owner == null || !owner.isAttachedToWindow() || !owner.hasWindowFocus()) {
            closeConfirmation(confirmation);
            message = R.string.local_wallpaper_interrupted;
            render();
            return;
        }
        if (confirmation != null) {
            confirmation.setCancelable(false);
            confirmation.getButton(AlertDialog.BUTTON_NEGATIVE).setEnabled(false);
            confirmation.getButton(AlertDialog.BUTTON_POSITIVE).setEnabled(false);
        }
        runWork(owner, confirmation, action, success, failure, null);
    }

    private void closeConfirmation(AlertDialog confirmation) {
        if (confirmation != null && dialog == confirmation) {
            dialog = null;
            confirmation.dismiss();
        }
    }

    private <T> void runWork(View writeWindow, AlertDialog confirmation, Action<T> action,
            Consumer<T> success, int failure, Consumer<T> discarded) {
        if (!owns() || pending != null || work != null) return;
        Ticket ticket = new Ticket(writeWindow, confirmation, () -> resumed && !closed, this::locked);
        work = ticket;
        message = R.string.local_wallpaper_busy;
        try {
            ticket.watch();
            render();
            IO.execute(() -> {
                T value = null;
                int denied = failure;
                try {
                    if (ticket.writing()) ticket.checkMutation();
                    else ticket.check();
                    value = action.run(ticket);
                } catch (WallpaperSlotStore.Stale stale) {
                    denied = R.string.local_wallpaper_stale;
                } catch (WallpaperSlotStore.Interrupted interrupted) {
                    denied = R.string.local_wallpaper_interrupted;
                } catch (IOException | RuntimeException unavailable) {
                    // No filename, URI, note, or decoded image content in diagnostics.
                }
                T result = value;
                int status = denied;
                runOnUiThread(() -> {
                    if (!owns() || work != ticket) {
                        if (result != null && discarded != null) discarded.accept(result);
                        return;
                    }
                    finishWork(ticket);
                    if (result != null && (resumed || ticket.writing())) {
                        // An already acknowledged write is a receipt, not a pending effect to retry.
                        message = 0;
                        success.accept(result);
                    } else if (status == R.string.local_wallpaper_stale && resumed) {
                        reload(status);
                    } else {
                        if (result != null && discarded != null) discarded.accept(result);
                        message = result == null ? status : R.string.local_wallpaper_interrupted;
                        render();
                    }
                });
            });
        } catch (RuntimeException unavailable) {
            finishWork(ticket);
            message = failure;
            render();
        }
    }

    private void finishWork(Ticket ticket) {
        ticket.unwatch();
        work = null;
        closeConfirmation(ticket.confirmation);
    }

    /** Set the private flag before creating any preview surface. */
    private static void secure(AlertDialog dialog) {
        if (dialog.getWindow() == null) throw new IllegalStateException();
        dialog.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        if ((dialog.getWindow().getAttributes().flags & WindowManager.LayoutParams.FLAG_SECURE) == 0) {
            throw new IllegalStateException();
        }
    }
}
