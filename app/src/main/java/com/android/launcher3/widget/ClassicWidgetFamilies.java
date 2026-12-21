package com.android.launcher3.widget;

import android.content.ComponentName;
import android.content.Context;
import android.os.Process;
import android.os.UserHandle;

import com.android.launcher3.R;
import com.android.launcher3.model.PackageItemInfo;
import com.android.launcher3.model.WidgetItem;

import org.mimikko.launcher.assistant.BottleInWeather;
import org.mimikko.launcher.assistant.BottleOutWeather;
import org.mimikko.launcher.assistant.TallWeatherClock;
import org.mimikko.launcher.assistant.WeatherClock;

import java.util.ArrayList;
import java.util.EnumMap;
import java.util.LinkedHashMap;
import java.util.Map;

/** Presentation-only membership. WidgetItem, provider and user identities never change. */
final class ClassicWidgetFamilies {
    enum Family {
        TIME(TallWeatherClock.class, WeatherClock.class),
        BOTTLES(BottleInWeather.class, BottleOutWeather.class);

        final Class<?> first;
        final Class<?> second;

        Family(Class<?> first, Class<?> second) {
            this.first = first;
            this.second = second;
        }
    }

    static final class Rows {
        final ArrayList<WidgetItem> others = new ArrayList<>();
        private final Map<Family, ArrayList<WidgetItem>> families = new EnumMap<>(Family.class);

        ArrayList<WidgetItem> family(Family family) {
            return families.get(family);
        }
    }

    static Rows take(Context context, Iterable<WidgetItem> fromOwnerPackage) {
        UserHandle current = Process.myUserHandle();
        Map<ComponentName, WidgetItem> choices = new LinkedHashMap<>();
        for (Family family : Family.values()) {
            choices.put(new ComponentName(context, family.first), null);
            choices.put(new ComponentName(context, family.second), null);
        }
        Rows rows = new Rows();
        for (WidgetItem item : fromOwnerPackage) {
            if (item.widgetInfo == null || !current.equals(item.user)
                    || !choices.containsKey(item.widgetInfo.provider)) {
                rows.others.add(item);
                continue;
            }
            ComponentName component = item.widgetInfo.provider;
            if (choices.get(component) == null) choices.put(component, item);
        }
        for (Family family : Family.values()) {
            ArrayList<WidgetItem> members = new ArrayList<>(2);
            WidgetItem first = choices.get(new ComponentName(context, family.first));
            WidgetItem second = choices.get(new ComponentName(context, family.second));
            if (first != null) members.add(first);
            if (second != null) members.add(second);
            rows.families.put(family, members);
        }
        return rows;
    }

    /** The same native app icon, with a presentation title and an independent family identity. */
    static final class Header extends PackageItemInfo {
        final Family family;

        Header(Context context, PackageItemInfo owner, Family family) {
            super(owner.packageName);
            this.family = family;
            user = owner.user;
            iconBitmap = owner.iconBitmap;
            title = context.getText(R.string.classic_widget_weather_family);
            contentDescription = title;
            // Do not start the stock high-resolution package title/icon reload on this label.
            usingLowResIcon = false;
        }
    }

    static int ordinaryRank() {
        return Family.values().length;
    }

    static int rank(PackageItemInfo info) {
        return info instanceof Header ? ((Header) info).family.ordinal() : ordinaryRank();
    }

    static boolean sameMembers(WidgetListRowEntry before, WidgetListRowEntry after) {
        if (!(before.pkgItem instanceof Header)) return before.widgets.equals(after.widgets);
        // WidgetItem.equals uses component/user only; updated provider metadata still needs binding.
        if (before.widgets.size() != after.widgets.size()) return false;
        for (int index = 0; index < before.widgets.size(); index++) {
            if (before.widgets.get(index) != after.widgets.get(index)) return false;
        }
        return true;
    }

    private ClassicWidgetFamilies() {}
}
