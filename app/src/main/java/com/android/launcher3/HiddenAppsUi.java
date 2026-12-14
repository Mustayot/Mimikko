package com.android.launcher3;

import static com.android.launcher3.HiddenAppCredential.Mode.GESTURE;
import static com.android.launcher3.HiddenAppSession.State.*;

import android.app.AlertDialog;
import android.content.Intent;
import android.content.SharedPreferences;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

import com.android.launcher3.allapps.AppInfoComparator;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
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

    private AlertDialog dialog;
    private LinearLayout body;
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
        ScrollView scroll = new ScrollView(home);
        body = new LinearLayout(home);
        body.setOrientation(LinearLayout.VERTICAL);
        int pad = dp(16);
        body.setPadding(pad, pad, pad, pad);
        scroll.addView(body);
        AlertDialog opened = new AlertDialog(home) {
            @Override @SuppressWarnings("deprecation")
            public void onBackPressed() {
                if (currentRow != null && currentRow.hasAction()) closeRow();
                else super.onBackPressed();
            }
        };
        opened.setTitle(R.string.menu_hidden);
        opened.setView(scroll);
        dialog = opened;
        opened.setOnDismissListener(d -> {
            if (dialog == opened) dismiss();
        });
        if (opened.getWindow() != null) {
            opened.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
        }
        renderGate(0);
        opened.show();
    }

    void dismiss() {
        AlertDialog closing = dialog;
        dialog = null;
        currentRow = null;
        surface++;
        if (session != null) session.close();
        session = null;
        clearInput();
        busy = false;
        if (closing != null) closing.dismiss();
    }

    private void renderGate(int feedback) {
        newSurface();
        clearInput();
        HiddenAppSession.State state = session.state();
        boolean gesture = session.mode() == GESTURE;
        if (state == UNAVAILABLE) {
            info(R.string.hider_unavailable);
            button(R.string.hider_close, this::dismiss);
            return;
        }
        int label;
        switch (state) {
            case SETUP: label = R.string.hider_setup; break;
            case CONFIRM: label = R.string.hider_confirm; break;
            case VERIFY_CHANGE: label = R.string.hider_previous; break;
            case VERIFY_SWITCH: label = gesture ? R.string.hider_previous_pattern
                    : R.string.hider_previous_pin; break;
            default: label = gesture ? R.string.hider_enter_pattern : R.string.hider_enter_pin;
        }
        info(label);
        if (state == SETUP && gesture) info(R.string.hider_pattern_minimum);
        if (feedback != 0) info(feedback);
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
            button(gesture ? R.string.hider_use_pin : R.string.hider_use_pattern, () -> {
                session.toggleMode();
                renderGate(0);
            });
        }
        if (state == UNLOCK) {
            button(R.string.hider_change, () -> {
                session.change();
                renderGate(0);
            });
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
        TextView status = new TextView(home);
        status.setText(R.string.hider_mask_empty);
        body.addView(status);
        int rows = gesture ? 3 : 4;
        for (int y = 0; y < rows; y++) {
            LinearLayout line = new LinearLayout(home);
            body.addView(line);
            for (int x = 0; x < 3; x++) {
                int index = y * 3 + x;
                if (index == 9) {
                    line.addView(new View(home), new LinearLayout.LayoutParams(0, dp(48), 1));
                    continue;
                }
                boolean erase = index == 11;
                char digit = index == 10 ? '0' : (char) ('1' + index);
                Button key = new Button(home);
                if (erase) key.setText(R.string.hider_delete_digit);
                else key.setText(String.valueOf(digit));
                key.setOnClickListener(v -> {
                    if (shown != surface || busy) return;
                    if (erase) {
                        if (used > 0) entry[--used] = '\0';
                    } else if (gesture) {
                        used = HiddenPatternPath.append(entry, used, digit);
                    } else if (used < 4) {
                        entry[used++] = digit;
                    }
                    status.setText(home.getString(R.string.hider_mask, used));
                    if (!gesture && used == 4) submit(Arrays.copyOf(entry, 4));
                });
                line.addView(key, new LinearLayout.LayoutParams(0, dp(48), 1));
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
        info(R.string.hider_checking);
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
            button(R.string.hider_add, this::addApps);
            int shown = surface;
            List<AppInfo> apps = listing(true);
            if (apps.isEmpty()) info(R.string.hider_empty);
            for (AppInfo app : apps) {
                String key = exactKey.apply(app);
                HiddenAppSwipeRow row = new HiddenAppSwipeRow(home, title(app),
                        next -> {
                            if (shown != surface || currentRow == next) return;
                            closeRow();
                            currentRow = next;
                        }, () -> {
                            if (shown != surface) return;
                            if (currentRow != null && currentRow.hasAction()) closeRow();
                            else launch(key);
                        }, () -> {
                            if (shown != surface) return;
                            guarded(() -> {
                                apply(java.util.Collections.singleton(key), false);
                                manage();
                            });
                        });
                body.addView(row);
            }
            button(R.string.hider_close, this::dismiss);
        });
    }

    private void closeRow() {
        HiddenAppSwipeRow row = currentRow;
        currentRow = null;
        if (row != null) row.close();
    }

    private void addApps() {
        guarded(() -> {
            newSurface();
            int shown = surface;
            List<AppInfo> apps = listing(false);
            Set<String> choices = new HashSet<>();
            if (apps.isEmpty()) info(R.string.menu_empty);
            for (AppInfo app : apps) {
                String key = exactKey.apply(app);
                CheckBox check = new CheckBox(home);
                check.setText(title(app));
                check.setOnCheckedChangeListener((v, checked) -> {
                    if (shown != surface) return;
                    if (checked) choices.add(key);
                    else choices.remove(key);
                });
                body.addView(check);
            }
            button(android.R.string.ok, () -> guarded(() -> {
                apply(choices, true);
                manage();
            }));
            button(android.R.string.cancel, this::manage);
        });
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

    private void apply(Set<String> changes, boolean hide) {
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
            return;
        }
        if (desired.equals(previous)) return;
        if (!prefs.edit().putStringSet(hiddenKey, desired).commit()) {
            prefs.edit().putStringSet(hiddenKey, previous).apply();
            android.widget.Toast.makeText(home, R.string.tool_failed, android.widget.Toast.LENGTH_SHORT).show();
            return;
        }
        for (String key : desired) if (!previous.contains(key)) catalog.hide(key, true);
        for (String key : previous) if (!desired.contains(key)) catalog.hide(key, false);
        publish.run();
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

    private CharSequence title(AppInfo app) {
        CharSequence label = app.contentDescription == null ? app.title : app.contentDescription;
        return label + "\n" + app.componentName.flattenToShortString();
    }

    private void info(int resource) {
        TextView message = new TextView(home);
        message.setText(resource);
        body.addView(message);
    }

    private void newSurface() {
        currentRow = null;
        surface++;
        body.removeAllViews();
    }

    private void button(int label, Runnable action) {
        int shown = surface;
        Button button = new Button(home);
        button.setText(label);
        button.setOnClickListener(v -> {
            if (shown == surface && dialog != null) action.run();
        });
        body.addView(button);
    }

    private int dp(int value) {
        return Math.round(value * home.getResources().getDisplayMetrics().density);
    }
}
