package com.android.launcher3;

import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.Drawable;
import android.os.Process;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;

import com.android.launcher3.OldQuickMenu.Activity;
import com.android.launcher3.OldQuickMenu.Picker;
import com.android.launcher3.OldQuickMenu.Row;
import com.android.launcher3.OldQuickMenu.Slots;

import org.mimikko.launcher.planner.PlannerActivity;

import java.util.ArrayList;
import java.util.List;
import java.util.function.BiPredicate;
import java.util.function.BooleanSupplier;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.function.Supplier;

/** Renders only declared Old slots and resolves them against this Home's visible catalog. */
final class HomeOldQuickMenu {
    private static final String KEY = "home.quick-menu.slots.v1";
    static final int SCRIM = 0xff36363d; // Solid ordinary contrast surface, no wallpaper read.
    private final Launcher home;
    private final SharedPreferences prefs;
    private final Supplier<List<AppInfo>> visible;
    private final Function<AppInfo, String> exactKey;
    private final Predicate<AppInfo> launchable;
    private final BooleanSupplier systemSettings;
    private final BiPredicate<View, BooleanSupplier> openAssistant;
    private final BiPredicate<View, BooleanSupplier> openWallpaper;

    HomeOldQuickMenu(Launcher home, Supplier<List<AppInfo>> visible, Function<AppInfo, String> exactKey,
            Predicate<AppInfo> launchable, BooleanSupplier systemSettings,
            BiPredicate<View, BooleanSupplier> openAssistant,
            BiPredicate<View, BooleanSupplier> openWallpaper) {
        this.home = home;
        prefs = Utilities.getPrefs(home);
        this.visible = visible;
        this.exactKey = exactKey;
        this.launchable = launchable;
        this.systemSettings = systemSettings;
        this.openAssistant = openAssistant;
        this.openWallpaper = openWallpaper;
    }

    List<Row<AppInfo>> rows() {
        return projection().rows(state());
    }

    Picker<AppInfo> offer(Row<AppInfo> expected) {
        return projection().offer(state(), expected);
    }

    Picker<AppInfo> exchange(Picker<AppInfo> picker, Row<AppInfo> option) {
        if (option.activity != null && !launchable.test(option.activity.value)) return null;
        OldQuickMenu<AppInfo> current = projection();
        Slots changed = current.exchange(state(), picker, option);
        if (changed == null) return null;
        prefs.edit().putString(KEY, changed.encoded()).apply();
        return current.afterExchange(changed, picker);
    }

    boolean launch(View source, Row<AppInfo> expected) {
        Row<AppInfo> row = projection().resolve(state(), expected);
        if (row == null || !row.available()) return false;
        if (row.activity != null) {
            AppInfo app = row.activity.value;
            return launchable.test(app) && home.startActivitySafely(source, new Intent(app.intent), app);
        }
        try {
            switch (row.preset.destination) {
                case WALLPAPER:
                    return openWallpaper.test(source,
                            () -> projection().resolve(state(), expected) != null);
                case ROSTER:
                    PlannerActivity.openRoster(home);
                    return true;
                case SYSTEM_SETTINGS:
                    return systemSettings.getAsBoolean();
                case MY_ASSISTANT:
                    // The menu closes before Workspace regains focus. Require the same saved slot then.
                    return openAssistant.test(source, () -> projection().resolve(state(), expected) != null);
                default:
                    return false;
            }
        } catch (RuntimeException unavailable) {
            return false;
        }
    }

    CharSequence title(Row<AppInfo> row) {
        if (row.visibleCatalogId() != null && "zh".equals(home.getResources()
                .getConfiguration().getLocales().get(0).getLanguage())) return row.preset.label;
        switch (row.preset.destination) {
            case ROSTER: return home.getText(R.string.service_grid_schedule);
            case SYSTEM_SETTINGS: return home.getText(R.string.desktop_old_menu_system);
            case MY_ASSISTANT: return home.getText(R.string.service_grid_mine);
            case WALLPAPER: return home.getText(R.string.desktop_old_menu_wallpaper);
            default:
                if (row.activity != null) return row.activity.value.title;
                // Do not expose a previously selected but now hidden/removed exact component.
                return row.slot.exact == null ? row.preset.label : home.getText(R.string.desktop_old_menu_empty_slot);
        }
    }

    CharSequence status(Row<AppInfo> row) {
        CharSequence label = title(row);
        return row.available() ? label : home.getString(R.string.service_grid_blocked, label);
    }

    BaseAdapter previewRows() {
        return rowAdapter(rows(), true);
    }

    BaseAdapter poolRows(List<Row<AppInfo>> options, OldQuickMenuWheel wheel) {
        return rowAdapter(options, false, wheel);
    }

    private BaseAdapter rowAdapter(List<Row<AppInfo>> preview, boolean readOnly) {
        return rowAdapter(preview, readOnly, new OldQuickMenuWheel(preview.size(), false));
    }

    private BaseAdapter rowAdapter(List<Row<AppInfo>> preview, boolean readOnly, OldQuickMenuWheel wheel) {
        return new BaseAdapter() {
            @Override public int getCount() { return wheel.count(); }
            @Override public Row<AppInfo> getItem(int position) { return preview.get(wheel.index(position)); }
            @Override public long getItemId(int position) { return position; }
            @Override public boolean areAllItemsEnabled() { return !readOnly; }
            @Override public boolean isEnabled(int position) { return !readOnly; }

            @Override public View getView(int position, View convert, ViewGroup parent) {
                TextView view = convert instanceof TextView ? (TextView) convert
                        : new TextView(parent.getContext());
                bindLabel(view, getItem(position), readOnly, !readOnly);
                view.setClickable(false);
                view.setLongClickable(false);
                view.setFocusable(false);
                return view;
            }
        };
    }

    void bindLabel(TextView text, Row<AppInfo> row, boolean preview) {
        bindLabel(text, row, preview, false);
    }

    private void bindLabel(TextView text, Row<AppInfo> row, boolean preview, boolean pool) {
        int gap = dp(6);
        int iconSize = dp(preview ? 52 : 56);
        int vertical = dp(pool ? 6 : preview ? 4 : 8);
        text.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
        text.setPaddingRelative(dp(pool ? 6 : 48), vertical, gap, vertical);
        text.setMinHeight(iconSize + 2 * vertical);
        text.setCompoundDrawablePadding(gap);
        text.setTextColor(row.available() ? Color.WHITE : 0xffd2d2d2);
        text.setBackgroundColor(SCRIM);
        text.setText(status(row));
        text.setContentDescription(status(row));

        // The original g8 is two translucent white ovals, not an opaque app-icon disk.
        GradientDrawable outside = oval();
        GradientDrawable inside = oval();
        Drawable mark = catalogMark(row.visibleCatalogId());
        if (mark == null) mark = icon(row);
        LayerDrawable layered = new LayerDrawable(mark == null
                ? new Drawable[] {outside, inside} : new Drawable[] {outside, inside, mark.mutate()});
        int ring = dp(4);
        layered.setLayerInset(1, ring, ring, ring, ring);
        int inset = dp(12);
        if (mark != null) layered.setLayerInset(2, inset, inset, inset, inset);
        layered.setBounds(0, 0, iconSize, iconSize);
        text.setCompoundDrawablesRelative(layered, null, null, null);
    }

    private static GradientDrawable oval() {
        GradientDrawable shape = new GradientDrawable();
        shape.setShape(GradientDrawable.OVAL);
        shape.setColor(0x66ffffff);
        return shape;
    }

    private Drawable catalogMark(String id) {
        if (id == null || !BuildConfig.DEBUG || !home.getResources()
                .getBoolean(R.bool.shortcut_tile_original_art)) return null;
        int res = home.getResources().getIdentifier("classic_shortcut_old_" + id, "drawable",
                home.getPackageName());
        if (res == 0) return null;
        Drawable mark = home.getDrawable(res).mutate();
        mark.setTint(0xff333333); // L3 gm/gn @color/dn.
        return mark;
    }

    private int dp(int value) {
        return Math.round(value * home.getResources().getDisplayMetrics().density);
    }

    private Drawable icon(Row<AppInfo> row) {
        if (row.activity != null && row.activity.value.iconBitmap != null) {
            return new BitmapDrawable(home.getResources(), row.activity.value.iconBitmap);
        }
        int res;
        switch (row.preset.destination) {
            case ROSTER: res = android.R.drawable.ic_menu_agenda; break;
            case SYSTEM_SETTINGS: res = android.R.drawable.ic_menu_preferences; break;
            case MY_ASSISTANT: res = android.R.drawable.ic_menu_myplaces; break;
            case WALLPAPER: res = android.R.drawable.ic_menu_gallery; break;
            default: res = android.R.drawable.sym_def_app_icon;
        }
        return home.getDrawable(res);
    }

    private Slots state() {
        try {
            return Slots.read(prefs.getString(KEY, null));
        } catch (ClassCastException invalid) {
            return Slots.read(null);
        }
    }

    private OldQuickMenu<AppInfo> projection() {
        List<Activity<AppInfo>> eligible = new ArrayList<>();
        for (AppInfo app : visible.get()) {
            if (app == null || app instanceof PromiseAppInfo || app.componentName == null || app.user == null
                    || !Process.myUserHandle().equals(app.user) || app.isDisabled != 0 || app.intent == null
                    || !app.componentName.equals(app.intent.getComponent())) continue;
            String key = exactKey.apply(app);
            if (key != null) eligible.add(new Activity<>(key, app.componentName.getPackageName(), app));
        }
        return new OldQuickMenu<>(eligible);
    }
}
