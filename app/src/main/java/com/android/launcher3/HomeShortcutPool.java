package com.android.launcher3;

import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Process;
import android.view.View;

import org.mimikko.launcher.bangumi.BangumiCenterActivity;
import org.mimikko.launcher.planner.PlannerActivity;

import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.function.BiPredicate;
import java.util.function.BooleanSupplier;
import java.util.function.Function;
import java.util.function.Predicate;
import java.util.function.Supplier;

import com.android.launcher3.ShortcutProjection.Item;

/** Bind and launch the recovered New shortcut catalog without using archived artwork or intents. */
final class HomeShortcutPool {
    private static final String KEY = "home.shortcut-order.v1";

    enum Removal { SAVED, LAST, STALE }

    enum Change { SAVED, FULL, STALE, NO_CHANGE }

    static final class ReleasePlan {
        private final List<ShortcutSelection.Pin> pins;

        private ReleasePlan(List<ShortcutSelection.Pin> pins) { this.pins = pins; }

        int count() { return pins.size(); }
    }

    static final class ReorderOffer {
        final List<Item<AppInfo>> shown;
        private final List<ShortcutSelection.Pin> saved;

        private ReorderOffer(List<Item<AppInfo>> shown, ShortcutSelection state) {
            this.shown = Collections.unmodifiableList(new ArrayList<>(shown));
            saved = state.pins();
        }

        boolean allows(List<Item<AppInfo>> proposed) {
            return previewCells(proposed) >= 0;
        }

        boolean hasAdd(List<Item<AppInfo>> proposed) {
            int cells = previewCells(proposed);
            return cells >= 0 && cells < ShortcutSelection.CAPACITY;
        }

        private int previewCells(List<Item<AppInfo>> proposed) {
            if (proposed.size() != shown.size()) return -1;
            List<String> before = new ArrayList<>(), after = new ArrayList<>();
            for (Item<AppInfo> item : shown) before.add(item.preset.id);
            for (Item<AppInfo> item : proposed) {
                Item<AppInfo> offered = selectedSlot(shown, item.preset.id);
                if (offered == null || !sameSlot(offered, item)) return -1;
                after.add(item.preset.id);
            }
            // Invisible reservations keep their positions. Packing visible tiles alone
            // misses a row gap created when a two-cell tile crosses that reserved space.
            ShortcutSelection preview = ShortcutSelection.read(null, saved);
            if (!before.equals(after) && !preview.reorderVisible(before, after)) return -1;
            // Return to the saved order without an edit even when its legacy tail is clipped.
            // reorderVisible already rejects any different order that exceeds capacity.
            return preview.occupied();
        }
    }

    static final class Picker {
        final List<Item<AppInfo>> options;
        final List<Item<AppInfo>> shown;
        private final ShortcutSelection saved;

        private Picker(List<Item<AppInfo>> options, List<Item<AppInfo>> shown, ShortcutSelection saved) {
            this.options = options;
            this.shown = shown;
            this.saved = saved;
        }
    }

    private final Launcher home;
    private final SharedPreferences prefs;
    private final Supplier<List<AppInfo>> visible;
    private final Function<AppInfo, String> exactKey;
    private final Predicate<AppInfo> canLaunch;
    private final BiPredicate<View, BooleanSupplier> openAssistant;
    private final BiPredicate<View, BooleanSupplier> openWallpaper;

    HomeShortcutPool(Launcher home, Supplier<List<AppInfo>> visible,
            Function<AppInfo, String> exactKey, Predicate<AppInfo> canLaunch,
            BiPredicate<View, BooleanSupplier> openAssistant,
            BiPredicate<View, BooleanSupplier> openWallpaper) {
        this.home = home;
        prefs = Utilities.getPrefs(home);
        this.visible = visible;
        this.exactKey = exactKey;
        this.canLaunch = canLaunch;
        this.openAssistant = openAssistant;
        this.openWallpaper = openWallpaper;
    }

    ShortcutDraft<AppInfo> draft(Item<AppInfo> expected) {
        return ShortcutDraft.begin(state(), projection(), expected);
    }

    ShortcutDraft.Result finish(ShortcutDraft<AppInfo> draft) {
        ShortcutSelection state = state();
        ShortcutDraft.Result result = draft.finish(state, projection(), canLaunch);
        if (result == ShortcutDraft.Result.SAVED) save(state);
        return result;
    }

    List<Item<AppInfo>> pinned() {
        return projection().pinned(state());
    }

    List<Item<AppInfo>> choices() {
        return picker().options;
    }

    Picker picker() {
        ShortcutSelection state = state();
        ShortcutProjection<AppInfo> projection = projection();
        List<Item<AppInfo>> pinned = projection.pinned(state);
        List<Item<AppInfo>> result = new ArrayList<>();
        Map<String, Integer> addTargets = new LinkedHashMap<>();
        for (Item<AppInfo> option : projection.options()) {
            int configured = state.find(option.preset.id);
            if (!state.canPin(option.explicitPin()) || containsTarget(pinned, option.target())) continue;
            if (selectedSlot(pinned, option.preset.id) != null) {
                // Replacing a visible slot is a distinct edit from adding the same app.
                result.add(option);
                continue;
            }
            Integer existing = addTargets.putIfAbsent(option.target(), result.size());
            if (existing == null) {
                result.add(option);
            } else if (configured >= 0 && state.find(result.get(existing).preset.id) < 0) {
                // Equivalent adds prefer the already configured slot without showing its old target.
                result.set(existing, option);
            }
        }
        return new Picker(result, pinned, state);
    }

    List<Item<AppInfo>> replacements(Item<AppInfo> expected) {
        ShortcutSelection state = state();
        ShortcutProjection<AppInfo> projection = projection();
        List<Item<AppInfo>> pinned = projection.pinned(state);
        Map<String, Item<AppInfo>> options = new LinkedHashMap<>();
        if (projection.stillPinned(state, expected) != null) {
            for (Item<AppInfo> option : projection.options()) {
                if (containsTarget(pinned, option.target())
                        || !state.canReplace(expected.preset.id, option.explicitPin())) continue;
                boolean samePreset = expected.preset.id.equals(option.preset.id);
                if (!samePreset && state.find(option.preset.id) >= 0) continue;
                if (samePreset) options.put(option.target(), option);
                else options.putIfAbsent(option.target(), option);
            }
        }
        return new ArrayList<>(options.values());
    }

    boolean replace(Item<AppInfo> expected, Item<AppInfo> selection) {
        ShortcutSelection state = state();
        ShortcutProjection<AppInfo> projection = projection();
        Item<AppInfo> replacement = projection.stillAvailable(selection);
        if (projection.stillPinned(state, expected) == null || replacement == null
                || containsTarget(projection.pinned(state), replacement.target())
                || !state.replace(expected.preset.id, replacement.explicitPin())) return false;
        save(state);
        return true;
    }

    Change choose(Picker offered, Item<AppInfo> target) {
        ShortcutSelection state = state();
        ShortcutProjection<AppInfo> projection = projection();
        String id = target.preset.id;
        if (!Objects.equals(offered.saved.byId(id), state.byId(id))) return Change.STALE;

        Item<AppInfo> item = projection.stillAvailable(target);
        if (item == null) return Change.STALE;
        Item<AppInfo> previous = selectedSlot(offered.shown, id);
        List<Item<AppInfo>> now = projection.pinned(state);
        Item<AppInfo> current = selectedSlot(now, id);
        if (previous == null ? current != null
                : current == null || !previous.target().equals(current.target())) {
            return Change.STALE;
        }
        if (containsTarget(now, item.target())) return Change.NO_CHANGE;
        if (!state.canPin(item.explicitPin())) return Change.FULL;
        if (!state.pin(item.explicitPin())) return Change.NO_CHANGE;
        save(state);
        return Change.SAVED;
    }

    Removal remove(Item<AppInfo> expected) {
        ShortcutSelection state = state();
        if (projection().stillPinned(state, expected) == null) return Removal.STALE;
        // The donor editor counts configured slots, including catalog entries without a launchable
        // app. Its virtual Add cell is not itself a shortcut. Do not project or reseed the order.
        if (state.size() == 1) return Removal.LAST;
        if (!state.remove(expected.preset.id) || !state.fitsCapacity()) return Removal.STALE;
        save(state);
        return Removal.SAVED;
    }

    boolean move(Item<AppInfo> expected, int step) {
        if (step != -1 && step != 1) return false;
        ShortcutSelection state = state();
        List<Item<AppInfo>> current = projection().pinned(state);
        for (int i = 0; i < current.size(); i++) {
            Item<AppInfo> item = current.get(i);
            if (!item.preset.id.equals(expected.preset.id) || !item.target().equals(expected.target())) continue;
            int destination = i + step;
            if (destination < 0 || destination >= current.size()
                    || !state.swapVisible(item.preset.id, current.get(destination).preset.id)) return false;
            save(state);
            return true;
        }
        return false;
    }

    ReorderOffer offerReorder() {
        ShortcutSelection selection = state();
        return new ReorderOffer(projection().pinned(selection), selection);
    }

    boolean reorder(ReorderOffer offer, List<Item<AppInfo>> proposed) {
        ShortcutSelection selection = state();
        if (!selection.pins().equals(offer.saved)) return false;
        List<Item<AppInfo>> current = projection().pinned(selection);
        if (current.size() != offer.shown.size() || current.size() != proposed.size()) return false;
        List<String> before = new ArrayList<>();
        List<String> after = new ArrayList<>();
        for (int i = 0; i < current.size(); i++) {
            Item<AppInfo> item = current.get(i);
            if (!sameSlot(item, offer.shown.get(i))) return false;
            Item<AppInfo> candidate = proposed.get(i);
            Item<AppInfo> exact = selectedSlot(current, candidate.preset.id);
            if (exact == null || !sameSlot(candidate, exact)
                    || (!sameSlot(candidate, item) && exact.activity != null
                            && !canLaunch.test(exact.activity.value))) return false;
            before.add(item.preset.id);
            after.add(exact.preset.id);
        }
        if (!selection.reorderVisible(before, after)) return false;
        save(selection);
        return true;
    }

    ReleasePlan unavailable() {
        ShortcutSelection state = state();
        List<Item<AppInfo>> shown = projection().pinned(state);
        List<ShortcutSelection.Pin> missing = new ArrayList<>();
        // A clipped, otherwise valid reservation is not an unavailable app.
        for (ShortcutSelection.Pin pin : state.placedPins()) {
            if (selectedSlot(shown, pin.id) == null) missing.add(pin);
        }
        return new ReleasePlan(missing);
    }

    boolean releaseUnavailable(ReleasePlan offer) {
        ShortcutSelection state = state();
        List<Item<AppInfo>> shown = projection().pinned(state);
        List<ShortcutSelection.Pin> placed = state.placedPins();
        boolean changed = false;
        for (ShortcutSelection.Pin offered : offer.pins) {
            if (placed.contains(offered) && selectedSlot(shown, offered.id) == null) {
                changed |= state.removeIfUnchanged(offered);
            }
        }
        if (!changed || !state.fitsCapacity()) return false;
        save(state);
        return true;
    }

    boolean launch(View view, Item<AppInfo> expected) {
        Item<AppInfo> item = projection().stillPinned(state(), expected);
        if (item == null) return false;
        if (item.activity != null) {
            AppInfo app = item.activity.value;
            if (!canLaunch.test(app) || !app.componentName.equals(app.intent.getComponent())) return false;
            return home.startActivitySafely(view, new Intent(app.intent), app);
        }
        try {
            switch (item.preset.local) {
                case WALLPAPER:
                    return openWallpaper.test(view,
                            () -> projection().stillPinned(state(), expected) != null);
                case TASKS:
                    PlannerActivity.openRoster(home);
                    return true;
                case TODAY_BANGUMI:
                case BANGUMI:
                    home.startActivity(new Intent(home, BangumiCenterActivity.class));
                    return true;
                case BROADCAST:
                    return ShortcutBroadcast.open(home::startActivity);
                case EYE_COMFORT:
                    DesktopTools.openEyeComfort(home);
                    return true;
                case MY_ASSISTANT:
                    // Recheck the selected identity after the New dialog returns Home focus.
                    return openAssistant.test(view,
                            () -> projection().stillPinned(state(), expected) != null);
                case DESKTOP_SETTINGS:
                    DesktopTools.open(home);
                    return true;
                default:
                    return false;
            }
        } catch (RuntimeException unavailable) {
            return false;
        }
    }

    CharSequence title(Item<AppInfo> item) {
        if (item.activity != null) return item.activity.value.title;
        switch (item.preset.local) {
            case WALLPAPER: return home.getText(R.string.shortcut_pool_wallpaper);
            case TASKS: return home.getText(R.string.roster_title);
            case TODAY_BANGUMI: return home.getText(R.string.shortcut_pool_today_bangumi);
            case BROADCAST: return home.getText(R.string.shortcut_pool_broadcast);
            case BANGUMI: return home.getText(R.string.service_grid_bangumi);
            case EYE_COMFORT: return home.getText(R.string.tint_title);
            case DESKTOP_SETTINGS: return home.getText(R.string.launcher_settings_title);
            case MY_ASSISTANT: return home.getText(R.string.service_grid_mine);
            default: throw new AssertionError(item.preset.id);
        }
    }

    CharSequence description(Item<AppInfo> item) {
        if (item.activity != null) {
            CharSequence description = item.activity.value.contentDescription;
            if (description != null) return description;
        }
        return title(item);
    }

    CharSequence targetLabel(Item<AppInfo> item) {
        CharSequence name = description(item);
        if (item.activity == null) return name;
        return home.getString(R.string.shortcut_pool_target, name,
                item.activity.value.componentName.getShortClassName());
    }

    CharSequence choiceLabel(Item<AppInfo> item, List<Item<AppInfo>> pinned) {
        CharSequence name = targetLabel(item);
        Item<AppInfo> previous = selectedSlot(pinned, item.preset.id);
        return previous == null ? home.getString(R.string.shortcut_pool_add_choice, name)
                : home.getString(R.string.shortcut_pool_replace_choice, description(previous), name);
    }

    Drawable icon(Item<AppInfo> item) {
        if (item.activity == null) {
            switch (item.preset.local) {
                case WALLPAPER: return home.getDrawable(android.R.drawable.ic_menu_gallery);
                case TASKS: return home.getDrawable(android.R.drawable.ic_menu_agenda);
                case TODAY_BANGUMI:
                case BANGUMI: return home.getDrawable(android.R.drawable.ic_menu_slideshow);
                case BROADCAST: return home.getDrawable(android.R.drawable.ic_media_play);
                case EYE_COMFORT: return home.getDrawable(android.R.drawable.ic_menu_view);
                case MY_ASSISTANT: return home.getDrawable(android.R.drawable.ic_menu_myplaces);
                case DESKTOP_SETTINGS: return home.getDrawable(android.R.drawable.ic_menu_preferences);
                default: throw new AssertionError(item.preset.id);
            }
        }
        AppInfo app = item.activity.value;
        return app.iconBitmap != null ? new BitmapDrawable(home.getResources(), app.iconBitmap)
                : home.getDrawable(android.R.drawable.sym_def_app_icon);
    }

    private ShortcutSelection state() {
        String saved;
        try {
            saved = prefs.getString(KEY, null);
        } catch (ClassCastException corrupt) {
            saved = "";
        }
        return ShortcutSelection.read(saved, ShortcutPresets.defaults(), id -> ShortcutPresets.get(id) != null);
    }

    private void save(ShortcutSelection state) {
        prefs.edit().putString(KEY, state.encode()).apply();
    }

    private ShortcutProjection<AppInfo> projection() {
        List<ShortcutProjection.Activity<AppInfo>> activities = new ArrayList<>();
        for (AppInfo app : visible.get()) {
            if (app instanceof PromiseAppInfo || app.user == null || app.componentName == null
                    || app.isDisabled != 0 || app.intent == null
                    || !app.componentName.equals(app.intent.getComponent())) continue;
            activities.add(new ShortcutProjection.Activity<>(exactKey.apply(app),
                    app.componentName.getPackageName(), Process.myUserHandle().equals(app.user), app));
        }
        return new ShortcutProjection<>(activities);
    }

    static boolean sameSlot(Item<AppInfo> a, Item<AppInfo> b) {
        return a.preset.id.equals(b.preset.id) && a.target().equals(b.target());
    }

    private static Item<AppInfo> selectedSlot(List<Item<AppInfo>> items, String id) {
        for (Item<AppInfo> item : items) if (item.preset.id.equals(id)) return item;
        return null;
    }

    private static boolean containsTarget(List<Item<AppInfo>> items, String target) {
        for (Item<AppInfo> item : items) if (item.target().equals(target)) return true;
        return false;
    }
}
