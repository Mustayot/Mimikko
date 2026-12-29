package com.android.launcher3;

import static com.android.launcher3.HiddenAppCredential.Mode.GESTURE;
import static com.android.launcher3.HiddenAppSession.State.*;

import android.app.Dialog;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.Insets;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Build;
import android.graphics.Paint;
import android.text.Layout;
import android.text.SpannableString;
import android.text.Spanned;
import android.text.style.RelativeSizeSpan;
import android.view.DisplayCutout;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.ImageButton;
import android.widget.Space;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.launcher3.allapps.AppInfoComparator;
import com.android.launcher3.allapps.HiddenPickerIndex;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.List;
import java.util.Set;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;
import java.util.function.Function;
import java.util.function.Predicate;

/** Kept inside the active Home instance; closing or pausing Home revokes the panel. */
final class HiddenAppsUi {
    private static final Executor WORKER = Executors.newSingleThreadExecutor(r -> {
        Thread t = new Thread(r, "hidden-apps-auth");
        t.setDaemon(true);
        return t;
    });

    private final Launcher home;
    private final DrawerCatalog<AppInfo> catalog;
    private final SharedPreferences prefs;
    private final String hiddenKey;
    private final Function<AppInfo, String> exactKey;
    private final Predicate<AppInfo> available;
    private final Predicate<AppInfo> exactLaunchable;
    private final Runnable publish;
    private final HiddenAppCredential.Store store;

    private Dialog dialog;
    private LinearLayout panel;
    private ScrollView scroll;
    private LinearLayout body;
    private HiddenAppPicker picker;
    private HiddenPickerIndex pickerIndex;
    private HiddenAppSwipeRow currentRow;
    private HiddenAppSession session;
    private boolean busy;
    private boolean buttonsOnly;
    private int surface;
    private final char[] entry = new char[9];
    private int used;

    HiddenAppsUi(Launcher home, DrawerCatalog<AppInfo> catalog, SharedPreferences prefs,
            String hiddenKey, Function<AppInfo, String> exactKey, Predicate<AppInfo> available,
            Predicate<AppInfo> exactLaunchable, Runnable publish) {
        this.home = home;
        this.catalog = catalog;
        this.prefs = prefs;
        this.hiddenKey = hiddenKey;
        this.exactKey = exactKey;
        this.available = available;
        this.exactLaunchable = exactLaunchable;
        this.publish = publish;
        store = new HiddenAppCredential.Store(
                home.getFilesDir().toPath().resolve("hidden-apps-credential.v1"));
    }

    void show() {
        dismiss();
        buttonsOnly = false;
        session = new HiddenAppSession(store);
        panel = new LinearLayout(home);
        panel.setOrientation(LinearLayout.VERTICAL);
        panel.setOnApplyWindowInsetsListener(HiddenAppsUi::fitSystemBars);
        scroll = new ManagerScroll(home);
        scroll.setFillViewport(true);
        scroll.setOverScrollMode(View.OVER_SCROLL_NEVER);
        body = new LinearLayout(home);
        body.setOrientation(LinearLayout.VERTICAL);
        int pad = dp(16);
        body.setPadding(pad, pad, pad, pad);
        scroll.addView(body);
        // The list fills only what remains below the toolbar; the toolbar never scrolls.
        panel.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        Dialog opened = new Dialog(home, R.style.HiddenAppsPage) {
            @Override @SuppressWarnings("deprecation")
            public void onBackPressed() {
                if (dialog != this || !isShowing()) return;
                if (picker != null) cancelPicker();
                else if (currentRow != null && currentRow.hasAction()) closeRow();
                else super.onBackPressed();
            }
        };
        dialog = opened;
        opened.setOnDismissListener(d -> {
            if (dialog == opened) dismiss();
        });
        Window window = opened.getWindow();
        if (window == null) {
            dismiss();
            return;
        }
        window.addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        window.setBackgroundDrawable(new ColorDrawable(HiddenGateChrome.BACKDROP));
        opened.setCanceledOnTouchOutside(false);
        // A stock AlertDialog custom panel remains wrap-content even in a large Window.
        int match = ViewGroup.LayoutParams.MATCH_PARENT;
        opened.setContentView(panel, new ViewGroup.LayoutParams(match, match));
        renderGate(0);
        opened.show();
    }

    @SuppressWarnings("deprecation") // Stable pre-30 insets on the supported legacy API levels.
    private static WindowInsets fitSystemBars(View page, WindowInsets insets) {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            Insets safe = insets.getInsets(WindowInsets.Type.systemBars() | WindowInsets.Type.displayCutout());
            page.setPadding(safe.left, safe.top, safe.right, safe.bottom);
        } else {
            int left = insets.getSystemWindowInsetLeft();
            int top = insets.getSystemWindowInsetTop();
            int right = insets.getSystemWindowInsetRight();
            int bottom = insets.getSystemWindowInsetBottom();
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                DisplayCutout cutout = insets.getDisplayCutout();
                if (cutout != null) {
                    left = Math.max(left, cutout.getSafeInsetLeft());
                    top = Math.max(top, cutout.getSafeInsetTop());
                    right = Math.max(right, cutout.getSafeInsetRight());
                    bottom = Math.max(bottom, cutout.getSafeInsetBottom());
                }
            }
            page.setPadding(left, top, right, bottom);
        }
        return insets;
    }

    void dismiss() {
        Dialog closing = dialog;
        dialog = null;
        closePickerIndex(false);
        if (picker != null) picker.cancel();
        picker = null;
        currentRow = null;
        surface++;
        if (session != null) session.close();
        session = null;
        clearInput();
        busy = false;
        if (closing != null) closing.dismiss();
        if (body != null) body.removeAllViews();
        body = null;
        panel = null;
        scroll = null;
    }

    private void renderGate(int feedback) {
        newSurface();
        clearInput();
        HiddenAppSession.State state = session.state();
        boolean gesture = session.mode() == GESTURE;
        body.setBackgroundColor(HiddenGateChrome.BACKDROP);
        if (state == UNAVAILABLE) {
            gateLabel(R.string.hider_unavailable);
            button(R.string.hider_close, this::dismiss);
            return;
        }
        gateLabel(R.string.menu_hidden);
        int label;
        switch (state) {
            case SETUP: label = R.string.hider_setup; break;
            case CONFIRM: label = R.string.hider_confirm; break;
            case VERIFY_CHANGE: label = R.string.hider_previous; break;
            case VERIFY_SWITCH: label = gesture ? R.string.hider_previous_pattern
                    : R.string.hider_previous_pin; break;
            default: label = gesture ? R.string.hider_enter_pattern : R.string.hider_enter_pin;
        }
        gateLabel(label);
        if (state == SETUP && gesture) gateLabel(R.string.hider_pattern_minimum);
        if (feedback != 0) gateLabel(feedback);
        if (gesture && !buttonsOnly) {
            int shown = surface;
            body.addView(new HiddenPatternView(home, attempt -> {
                if (shown == surface) submit(attempt);
                else Arrays.fill(attempt, '\0');
            }),
                    new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(210)));
            button(R.string.hider_pattern_buttons, () -> {
                buttonsOnly = true;
                renderGate(0);
            });
        } else {
            keypad(gesture);
        }
        if (state == SETUP || state == UNLOCK) {
            LinearLayout actions = HiddenGateChrome.actionStrip(home, state == UNLOCK);
            body.addView(actions);
            gateButton(actions, gesture ? R.string.hider_use_pin : R.string.hider_use_pattern, () -> {
                session.toggleMode();
                renderGate(0);
            });
            if (state == UNLOCK) {
                gateButton(actions, R.string.hider_change, () -> {
                    session.change();
                    renderGate(0);
                });
            }
        }
        if (state == VERIFY_CHANGE || state == VERIFY_SWITCH || state == SETUP || state == CONFIRM) {
            button(R.string.hider_cancel_change, () -> {
                session.cancelChange();
                if (state == session.state() && state == SETUP) dismiss();
                else if (session.state() == CONFIRM) dismiss();
                else renderGate(0);
            });
        }
        button(R.string.hider_close, this::dismiss);
    }

    private void keypad(boolean gesture) {
        int shown = surface;
        HiddenGateChrome.Dots dots = gesture ? null : new HiddenGateChrome.Dots(home);
        TextView status = gesture ? HiddenGateChrome.label(home, R.string.hider_mask_empty) : null;
        if (gesture) body.addView(status);
        else body.addView(dots);
        LinearLayout pad = new HiddenGateChrome.Keypad(home);
        LinearLayout.LayoutParams padPosition = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        padPosition.gravity = Gravity.CENTER_HORIZONTAL;
        body.addView(pad, padPosition);
        int rows = gesture ? HiddenGateGeometry.COLUMNS : HiddenGateGeometry.PIN_ROWS;
        for (int y = 0; y < rows; y++) {
            LinearLayout line = new LinearLayout(home);
            line.setLayoutDirection(View.LAYOUT_DIRECTION_LTR);
            pad.addView(line, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            for (int x = 0; x < HiddenGateGeometry.COLUMNS; x++) {
                int index = y * HiddenGateGeometry.COLUMNS + x;
                if (index == 9) {
                    line.addView(new View(home), new LinearLayout.LayoutParams(0, dp(48), 1));
                    continue;
                }
                boolean erase = index == 11;
                char digit = index == 10 ? '0' : (char) ('1' + index);
                Button key = new HiddenGateChrome.Key(home, erase);
                if (!erase) key.setText(String.valueOf(digit));
                key.setOnClickListener(v -> {
                    if (shown != surface || busy) return;
                    if (erase) {
                        if (used > 0) entry[--used] = '\0';
                    } else if (gesture) {
                        used = HiddenPatternPath.append(entry, used, digit);
                    } else if (used < 4) {
                        entry[used++] = digit;
                    }
                    if (dots != null) dots.count(used);
                    else status.setText(home.getString(R.string.hider_mask, used));
                    if (!gesture && used == 4) submit(Arrays.copyOf(entry, 4));
                });
                line.addView(key, new LinearLayout.LayoutParams(
                        0, ViewGroup.LayoutParams.MATCH_PARENT, 1));
            }
        }
        if (gesture) {
            button(R.string.hider_confirm_pattern, () -> submit(Arrays.copyOf(entry, used)));
            button(R.string.hider_draw_pattern, () -> {
                buttonsOnly = false;
                renderGate(0);
            });
        }
    }

    private void clearInput() {
        Arrays.fill(entry, '\0');
        used = 0;
    }

    private void submit(char[] attempt) {
        HiddenAppSession run = session;
        clearInput();
        if (run == null || busy) {
            Arrays.fill(attempt, '\0');
            return;
        }
        busy = true;
        newSurface();
        body.setBackgroundColor(HiddenGateChrome.BACKDROP);
        gateLabel(R.string.hider_checking);
        button(R.string.hider_close, this::dismiss);
        WORKER.execute(() -> {
            HiddenAppSession.Outcome outcome = run.submit(attempt);
            home.runOnUiThread(() -> {
                if (session != run || dialog == null) return;
                busy = false;
                if (outcome == HiddenAppSession.Outcome.UNLOCKED) manage();
                else renderGate(outcome == HiddenAppSession.Outcome.REJECTED ? R.string.hider_retry
                        : outcome == HiddenAppSession.Outcome.UNAVAILABLE ? R.string.hider_unavailable
                        : outcome == HiddenAppSession.Outcome.UPDATED ? R.string.hider_updated : 0);
            });
        });
    }

    private void guarded(Runnable action) {
        if (session == null || dialog == null) return;
        if (!session.withUnlocked(action)) renderGate(0);
    }

    private void manage() {
        guarded(() -> {
            newSurface();
            View add = header(R.string.menu_hidden, R.string.hider_close, this::dismiss,
                    R.string.hider_add, R.drawable.desktop_hidden_add, false, this::addApps);
            if (!add.isInTouchMode()) add.requestFocus();
            int shown = surface;
            List<AppInfo> apps = listing(true);
            HiddenAppPresentation labels = labels();
            if (apps.isEmpty()) info(R.string.hider_empty);
            for (AppInfo app : apps) {
                String key = exactKey.apply(app);
                HiddenAppSwipeRow row = new HiddenAppSwipeRow(home, display(label(app, labels)),
                        description(app, labels), icon(app),
                        next -> {
                            if (shown != surface || currentRow == next) return;
                            closeRow();
                            currentRow = next;
                        }, () -> {
                            if (shown != surface) return;
                            if (currentRow != null && currentRow.hasAction()) closeRow();
                            else launch(key);
                        }, restored -> restoreFromManager(restored, shown, key));
                body.addView(row);
                divider();
            }
        });
    }

    private void restoreFromManager(HiddenAppSwipeRow row, int shown, String key) {
        if (shown != surface || row != currentRow || row.getParent() != body) return;
        guarded(() -> {
            if (!apply(java.util.Collections.singleton(key), false)
                    || shown != surface || row.getParent() != body) return;
            // M76 removes a row from the current list rather than rebinding the manager.
            // This body pairs each managed row with its following divider.
            int index = body.indexOfChild(row);
            if (currentRow == row) currentRow = null;
            body.removeViewAt(index + 1);
            body.removeViewAt(index);
            if (body.getChildCount() == 0) info(R.string.hider_empty);
        });
    }

    private void closeRow() {
        HiddenAppSwipeRow row = currentRow;
        currentRow = null;
        if (row != null) row.close();
    }

    /** The list consumes the first off-row press before any neighbor can select an action. */
    private final class ManagerScroll extends ScrollView {
        private boolean dismissingRow;

        ManagerScroll(Context context) {
            super(context);
        }

        @Override public boolean onInterceptTouchEvent(MotionEvent event) {
            if (event.getActionMasked() == MotionEvent.ACTION_DOWN) {
                dismissingRow = false;
                HiddenAppSwipeRow shown = openRow();
                if (shown != null && !hits(shown, event)) {
                    dismissingRow = true;
                    closeRow();
                    return true;
                }
            }
            return dismissingRow || super.onInterceptTouchEvent(event);
        }

        @Override public boolean onTouchEvent(MotionEvent event) {
            int action = event.getActionMasked();
            if (dismissingRow) {
                if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                    dismissingRow = false;
                }
                return true;
            }
            // A child-owned horizontal gesture does not enter the list's own MOVE path.
            if (action == MotionEvent.ACTION_MOVE && openRow() != null) closeRow();
            return super.onTouchEvent(event);
        }

        private HiddenAppSwipeRow openRow() {
            HiddenAppSwipeRow row = currentRow;
            return scroll == this && body != null && body.getParent() == this && row != null
                    && row.getParent() == body && row.hasAction() ? row : null;
        }

        private boolean hits(HiddenAppSwipeRow row, MotionEvent event) {
            // Convert from the visible viewport to the body's child coordinates.
            float x = event.getX() + getScrollX() - body.getLeft() + body.getScrollX();
            float y = event.getY() + getScrollY() - body.getTop() + body.getScrollY();
            return x >= row.getLeft() && x < row.getRight()
                    && y >= row.getTop() && y < row.getBottom();
        }
    }

    private void addApps() {
        guarded(() -> {
            // Use the manager's measured width. No extra drawer instance or private-app data
            // enters Launcher3's normal recycler. Narrow or magnified panels keep list rows.
            float density = home.getResources().getDisplayMetrics().density;
            int widthPx = body.getWidth() - body.getPaddingLeft() - body.getPaddingRight();
            newSurface();
            int shown = surface;
            Map<String, AppInfo> offered = new LinkedHashMap<>();
            for (AppInfo app : listing(false)) offered.put(exactKey.apply(app), app);
            Map<String, List<Map.Entry<String, AppInfo>>> sections = HiddenPickerIndex.sections(
                    home, offered.entrySet(), option -> option.getValue().title);
            boolean indexed = sections.size() > 1 && widthPx >= dp(176);
            int railWidth = indexed ? dp(32) : 0;
            widthPx -= railWidth;
            int widthDp = (int) (widthPx / density);
            int preferred = DesktopStore.drawerColumns(home);
            int columns = HiddenAppPresentation.pickerColumns(preferred, widthDp,
                    home.getResources().getConfiguration().fontScale);
            if (!indexed) sections = java.util.Collections.singletonMap("",
                    new ArrayList<>(offered.entrySet()));
            HiddenAppPicker selection = new HiddenAppPicker(offered.keySet());
            picker = selection;
            // L3 mode 8: select ordinary visible apps, commit through the confirm action,
            // then return to the same hidden-app manager. Keep the selection in this secure
            // Window instead of lending an unlocked session to the background drawer.
            View confirm = header(R.string.hider_add, android.R.string.cancel, this::cancelPicker,
                    android.R.string.ok, R.drawable.desktop_batch_confirm, true, () -> guarded(() -> {
                        if (picker == selection && selection.canConfirm()
                                && apply(selection.selection(), true)) manage();
                    }));
            updateConfirm(confirm, selection);
            if (offered.isEmpty()) info(R.string.menu_empty);
            HiddenAppPresentation labels = labels();
            Map<String, View> starts = new LinkedHashMap<>();
            for (Map.Entry<String, List<Map.Entry<String, AppInfo>>> section : sections.entrySet()) {
                if (indexed) starts.put(section.getKey(), addPickerSection(section.getKey()));
                LinearLayout row = null;
                int used = 0;
                for (Map.Entry<String, AppInfo> option : section.getValue()) {
                    String key = option.getKey();
                    AppInfo app = option.getValue();
                    boolean compact = columns > 1 && !labels.needsDetail(app.title);
                    CheckBox check = pickerCell(app, labels, compact);
                    if (compact && !fitsCompactLabel(check, widthPx / columns)) {
                        compact = false;
                        check = pickerCell(app, labels, false);
                    }
                    check.setOnCheckedChangeListener((view, checked) -> {
                        if (shown != surface || picker != selection) return;
                        selection.choose(key, checked);
                        updateConfirm(confirm, selection);
                    });

                    // Same count as the normal drawer where it fits. An ambiguous card spans
                    // one row to keep its exact detail readable instead of truncating a badge.
                    if (!compact) {
                        finishPickerRow(row, used, columns);
                        row = null;
                        used = 0;
                        body.addView(check);
                        divider();
                    } else {
                        if (row == null) {
                            row = new LinearLayout(home);
                            row.setOrientation(LinearLayout.HORIZONTAL);
                            body.addView(row);
                        }
                        row.addView(check, new LinearLayout.LayoutParams(
                                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));
                        if (++used == columns) {
                            row = null;
                            used = 0;
                        }
                    }
                }
                finishPickerRow(row, used, columns);
            }
            if (indexed) {
                pickerIndex = HiddenPickerIndex.mount(panel, scroll, railWidth, starts,
                        () -> ownsPickerIndex(shown, selection));
            }
        });
    }

    private View addPickerSection(String section) {
        TextView heading = new TextView(home);
        heading.setText(section);
        heading.setTextSize(13);
        heading.setTextColor(0xff666666);
        heading.setPaddingRelative(dp(12), dp(8), dp(8), dp(4));
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) heading.setAccessibilityHeading(true);
        body.addView(heading);
        return heading;
    }

    private boolean ownsPickerIndex(int shown, HiddenAppPicker selection) {
        if (surface != shown || picker != selection || session == null || session.state() != OPEN
                || dialog == null || !dialog.isShowing()) return false;
        Window window = dialog.getWindow();
        return window != null && (window.getAttributes().flags
                & WindowManager.LayoutParams.FLAG_SECURE) != 0 && window.getDecorView().hasWindowFocus()
                && scroll != null && scroll.getRootView() == window.getDecorView();
    }

    private void closePickerIndex(boolean restoreScroll) {
        HiddenPickerIndex previous = pickerIndex;
        pickerIndex = null;
        if (previous != null) previous.close(restoreScroll);
    }

    private void finishPickerRow(LinearLayout row, int used, int columns) {
        if (row == null || used == columns) return;
        Space remainder = new Space(home);
        row.addView(remainder, new LinearLayout.LayoutParams(0, 0, columns - used));
    }

    /** The bound CheckBox supplies the actual font, size, padding, and app-icon decoration. */
    private boolean fitsCompactLabel(CheckBox cell, int columnWidthPx) {
        int availableWidth = columnWidthPx - cell.getCompoundPaddingLeft()
                - cell.getCompoundPaddingRight() - dp(2); // Round down with a small edge reserve.
        int availableHeight = cell.getMinHeight() - cell.getCompoundPaddingTop()
                - cell.getCompoundPaddingBottom();
        Paint.FontMetricsInt metrics = cell.getPaint().getFontMetricsInt();
        int lineHeight = Math.max(cell.getLineHeight(), metrics.bottom - metrics.top);
        CharSequence label = cell.getText();
        float desiredWidth = Layout.getDesiredWidth(label, cell.getPaint());
        return HiddenAppPresentation.fitsCompact(label, availableWidth, availableHeight,
                desiredWidth, lineHeight);
    }

    private CheckBox pickerCell(AppInfo app, HiddenAppPresentation labels, boolean compact) {
        boolean sourceArt = home.getResources().getBoolean(R.bool.desktop_drawer_art);
        CheckBox check = compact && !sourceArt ? new HiddenAppPickerCell(home) : new CheckBox(home);
        check.setAllCaps(false);
        check.setText(display(label(app, labels)));
        check.setContentDescription(description(app, labels));
        check.setTextColor(0xff666666);
        check.setTextSize(compact ? 12 : 14);
        check.setMinHeight(dp(compact ? 88 : 72));
        int inset = dp(compact ? 8 : 12);
        check.setPaddingRelative(inset, dp(compact ? 8 : 13), inset, dp(compact ? 6 : 13));
        Drawable icon = icon(app);
        if (icon != null) {
            int size = dp(compact ? 40 : 46);
            icon.setBounds(0, 0, size, size);
            if (compact) check.setCompoundDrawablesRelative(null, icon, null, null);
            else check.setCompoundDrawablesRelative(icon, null, null, null);
            check.setCompoundDrawablePadding(dp(compact ? 5 : 16));
        }
        if (compact) {
            // The native CheckBox remains the only action and supplies accessibility state.
            check.setButtonDrawable((Drawable) null);
            check.setGravity(Gravity.CENTER_HORIZONTAL | Gravity.TOP);
            if (sourceArt) {
                StateListDrawable marks = new StateListDrawable();
                marks.addState(new int[]{android.R.attr.state_checked},
                        home.getDrawable(R.drawable.desktop_hidden_checked));
                marks.addState(new int[0], home.getDrawable(R.drawable.desktop_hidden_unchecked));
                check.setForeground(new InsetDrawable(marks, dp(4)));
                check.setForegroundGravity(Gravity.TOP | Gravity.END);
            }
        }
        return check;
    }

    private static void updateConfirm(View confirm, HiddenAppPicker selection) {
        boolean ready = selection.canConfirm();
        confirm.setEnabled(ready);
        confirm.setAlpha(ready ? 1f : 0.38f);
    }

    private void cancelPicker() {
        if (picker != null) manage();
    }

    private Drawable icon(AppInfo app) {
        return app.iconBitmap == null ? null : new BitmapDrawable(home.getResources(), app.iconBitmap);
    }

    private void divider() {
        View divider = new View(home);
        divider.setBackgroundColor(0xffeeeeee);
        body.addView(divider, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(1)));
    }

    private View header(int label, int backLabel, Runnable back, int actionLabel,
            int actionIcon, boolean picking, Runnable action) {
        body.setPadding(0, 0, 0, 0);
        body.setBackgroundColor(Color.WHITE);
        LinearLayout bar = new LinearLayout(home);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setBackgroundColor(0xff79618d);
        panel.addView(bar, 0, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        Button goBack = new Button(home, null, android.R.attr.borderlessButtonStyle);
        goBack.setText(backLabel);
        goBack.setTextColor(Color.WHITE);
        goBack.setAllCaps(false);
        goBack.setMinHeight(dp(48));
        bar.addView(goBack, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        boolean originalArt = home.getResources().getBoolean(R.bool.desktop_drawer_art);
        if (originalArt && picking) {
            android.widget.ImageView mode = new android.widget.ImageView(home);
            mode.setImageResource(R.drawable.desktop_hidden_mode);
            mode.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
            LinearLayout.LayoutParams mark = new LinearLayout.LayoutParams(dp(20), dp(20));
            mark.setMarginEnd(dp(8));
            bar.addView(mode, mark);
        }
        TextView title = new TextView(home);
        title.setText(label);
        title.setTextColor(Color.WHITE);
        title.setTextSize(16);
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) title.setAccessibilityHeading(true);
        bar.addView(title, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1));

        View control;
        boolean ordinaryAdd = !picking && home.getResources().getConfiguration().fontScale <= 1.3f;
        if (originalArt || ordinaryAdd) {
            ImageButton mark = new ImageButton(home, null, android.R.attr.borderlessButtonStyle);
            mark.setImageResource(originalArt ? actionIcon : R.drawable.hidden_gate_add);
            int inset = dp(originalArt ? 11 : 14);
            mark.setPadding(inset, inset, inset, inset);
            mark.setScaleType(android.widget.ImageView.ScaleType.FIT_CENTER);
            mark.setContentDescription(home.getText(actionLabel));
            mark.setTooltipText(home.getText(actionLabel));
            bar.addView(mark, new LinearLayout.LayoutParams(dp(48), dp(48)));
            control = mark;
        } else {
            Button button = new Button(home, null, android.R.attr.borderlessButtonStyle);
            button.setText(actionLabel);
            button.setTextColor(Color.WHITE);
            button.setAllCaps(false);
            button.setMinHeight(dp(48));
            bar.addView(button);
            control = button;
        }
        int shown = surface;
        goBack.setOnClickListener(view -> {
            if (surface == shown && dialog != null) back.run();
        });
        control.setOnClickListener(view -> {
            if (surface == shown && dialog != null) action.run();
        });
        if (picking && !goBack.isInTouchMode()) goBack.requestFocus();
        return control;
    }

    private List<AppInfo> listing(boolean hidden) {
        Set<String> current = catalog.snapshot();
        List<AppInfo> apps = new ArrayList<>(catalog.editable());
        apps.removeIf(app -> {
            String key = exactKey.apply(app);
            return key == null || current.contains(key) != hidden || !available.test(app);
        });
        apps.sort(new AppInfoComparator(home));
        return apps;
    }

    private boolean apply(Set<String> changes, boolean hide) {
        Set<String> previous = catalog.snapshot();
        Set<String> desired = new HashSet<>(previous);
        Set<String> unresolved = new HashSet<>(changes);
        for (AppInfo app : listing(!hide)) {
            String key = exactKey.apply(app);
            if (!changes.contains(key) || !exactLaunchable.test(app)) continue;
            unresolved.remove(key);
            if (hide) desired.add(key);
            else desired.remove(key);
        }
        // An interrupted selection cannot hide the wrong or partially updated set.
        if (!unresolved.isEmpty()) {
            android.widget.Toast.makeText(home, R.string.activity_not_found,
                    android.widget.Toast.LENGTH_SHORT).show();
            return false;
        }
        if (desired.equals(previous)) return true;
        if (!prefs.edit().putStringSet(hiddenKey, desired).commit()) {
            prefs.edit().putStringSet(hiddenKey, previous).apply();
            android.widget.Toast.makeText(home, R.string.tool_failed, android.widget.Toast.LENGTH_SHORT).show();
            return false;
        }
        for (String key : desired) if (!previous.contains(key)) catalog.hide(key, true);
        for (String key : previous) if (!desired.contains(key)) catalog.hide(key, false);
        publish.run();
        return true;
    }

    private void launch(String key) {
        guarded(() -> {
            for (AppInfo app : listing(true)) {
                if (!key.equals(exactKey.apply(app))) continue;
                Intent intent = new Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER)
                        .setComponent(app.componentName);
                if (home.startActivitySafely(null, intent, app)) dismiss();
                return;
            }
            android.widget.Toast.makeText(home, R.string.activity_not_found,
                    android.widget.Toast.LENGTH_SHORT).show();
            manage();
        });
    }

    private HiddenAppPresentation labels() {
        HiddenAppPresentation labels = new HiddenAppPresentation();
        for (AppInfo app : catalog.editable()) {
            if (available.test(app) && exactKey.apply(app) != null) {
                labels.add(app.title, app.componentName.flattenToShortString());
            }
        }
        return labels;
    }

    private CharSequence label(AppInfo app, HiddenAppPresentation labels) {
        if (app.title == null || app.title.toString().trim().isEmpty()) return detail(app, labels);
        if (!labels.needsDetail(app.title)) return app.title;
        return app.title + "\n" + detail(app, labels);
    }

    private CharSequence display(CharSequence label) {
        int line = label.toString().indexOf('\n');
        if (line < 0) return label;
        SpannableString value = new SpannableString(label);
        value.setSpan(new RelativeSizeSpan(0.84f), line + 1, value.length(),
                Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        return value;
    }

    private CharSequence description(AppInfo app, HiddenAppPresentation labels) {
        CharSequence name = app.contentDescription == null ? app.title : app.contentDescription;
        return name == null || name.length() == 0 ? detail(app, labels)
                : name + "\n" + detail(app, labels);
    }

    private String detail(AppInfo app, HiddenAppPresentation labels) {
        String component = app.componentName.flattenToShortString();
        return labels.needsProfile(component)
                ? home.getString(R.string.desktop_hidden_profile, component,
                        HiddenAppPresentation.profile(exactKey.apply(app)))
                : component;
    }

    private void info(int resource) {
        TextView message = new TextView(home);
        message.setText(resource);
        body.addView(message);
    }

    private void gateLabel(int resource) {
        body.addView(HiddenGateChrome.label(home, resource));
    }

    private void newSurface() {
        closePickerIndex(true);
        if (picker != null) picker.cancel();
        picker = null;
        currentRow = null;
        surface++;
        body.removeAllViews();
        if (panel.getChildCount() > 1) panel.removeViewAt(0);
        scroll.scrollTo(0, 0);
        body.setBackground(null);
        int inset = dp(16);
        body.setPadding(inset, inset, inset, inset);
    }

    private void button(int label, Runnable action) {
        gateButton(body, label, action);
    }

    private void gateButton(LinearLayout parent, int label, Runnable action) {
        int shown = surface;
        Button button = HiddenGateChrome.action(home, label);
        button.setOnClickListener(v -> {
            if (shown == surface && dialog != null) action.run();
        });
        HiddenGateChrome.addAction(parent, button);
    }

    private int dp(int value) {
        return Math.round(value * home.getResources().getDisplayMetrics().density);
    }
}
