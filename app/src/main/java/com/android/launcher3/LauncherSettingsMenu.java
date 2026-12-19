package com.android.launcher3;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.Build;
import android.view.LayoutInflater;
import android.view.View;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.util.ArrayList;
import java.util.List;
import java.util.function.Consumer;

/** Ordered, supported M150 launcher settings. Maintained desktop tools are separate. */
final class LauncherSettingsMenu {
    enum Section {
        HOME(R.string.launcher_settings_home),
        SYSTEM(R.string.launcher_settings_system),
        APP(R.string.derived_app_name),
        FOOTER(0);

        final int title;

        Section(int title) {
            this.title = title;
        }
    }

    enum Action {
        ICON_PACK(Section.HOME, R.id.launcher_settings_icon_pack, R.string.launcher_icon_pack,
                R.string.launcher_summary_icon_pack, R.drawable.ic_launcher_setting_icon_pack_28dp),
        ICON_CACHE(Section.HOME, R.id.launcher_settings_icon_cache, R.string.launcher_icon_cache_clear,
                R.string.launcher_summary_icon_cache, R.drawable.ic_launcher_setting_icon_cache_28dp),
        ICONS(Section.HOME, R.id.launcher_settings_icons, R.string.launcher_settings_icons,
                R.string.launcher_summary_icon_layout, R.drawable.ic_launcher_setting_icon_layout_28dp),
        DOCK(Section.HOME, R.id.launcher_settings_dock, R.string.dock_icon_label,
                R.string.launcher_summary_drawer_icon, R.drawable.ic_launcher_setting_drawer_icon_28dp),
        DRAWER(Section.HOME, R.id.launcher_settings_drawer, R.string.launcher_settings_drawer,
                R.string.launcher_summary_drawer_layout, R.drawable.ic_launcher_setting_drawer_layout_28dp),
        SCROLL(Section.HOME, R.id.launcher_settings_scroll, R.string.launcher_settings_scroll,
                R.string.launcher_summary_slide_effect, R.drawable.ic_launcher_setting_slide_effect_28dp),
        SHORTCUTS(Section.HOME, R.id.launcher_settings_shortcuts, R.string.launcher_settings_shortcuts,
                R.string.launcher_summary_quick_menu, R.drawable.ic_launcher_setting_quick_menu_28dp),
        EYE_COMFORT(Section.HOME, R.id.launcher_settings_eye_comfort, R.string.tint_title,
                R.string.tint_scope, R.drawable.ic_launcher_setting_eye_shield_28dp),
        DEFAULT_HOME(Section.SYSTEM, R.id.launcher_settings_default_home, R.string.launcher_settings_default_home,
                R.string.launcher_summary_default_desktop, R.drawable.ic_launcher_setting_default_desktop_28dp),
        BACKUPS(Section.SYSTEM, R.id.launcher_settings_backups, R.string.launcher_settings_backups,
                R.string.launcher_summary_backup, R.drawable.ic_launcher_setting_backup_28dp),
        LAB(Section.SYSTEM, R.id.desktop_wallpaper_lab_entry, R.string.desktop_wallpaper_lab,
                R.string.desktop_wallpaper_lab_summary, R.drawable.desktop_wallpaper_lab_mark),
        APP_INFO(Section.APP, R.id.launcher_settings_app_info, R.string.launcher_settings_app_info,
                R.string.launcher_summary_application_info, R.drawable.ic_launcher_setting_application_info_28dp),
        ABOUT(Section.APP, R.id.launcher_settings_about, R.string.launcher_about_title,
                R.string.launcher_summary_about, R.drawable.ic_launcher_setting_about_28dp),
        TOOLS(Section.FOOTER, R.id.launcher_settings_tools, R.string.desktop_tools, 0, 0);

        final Section section;
        final int viewId;
        final int label;
        final int summary;
        final int icon;

        Action(Section section, int viewId, int label, int summary, int icon) {
            this.summary = summary;
            this.icon = icon;
            this.section = section;
            this.viewId = viewId;
            this.label = label;
        }
    }

    private LauncherSettingsMenu() {}

    static List<Action> actionsIn(Section section) {
        List<Action> actions = new ArrayList<>();
        for (Action action : Action.values()) {
            if (action.section == section) actions.add(action);
        }
        return actions;
    }

    static void bind(Context context, LinearLayout body, Consumer<Action> open) {
        View.AccessibilityDelegate buttonRole = new View.AccessibilityDelegate() {
            @Override public void onInitializeAccessibilityNodeInfo(View view, AccessibilityNodeInfo info) {
                super.onInitializeAccessibilityNodeInfo(view, info);
                info.setClassName(Button.class.getName());
            }
        };

        LayoutInflater inflater = LayoutInflater.from(context);
        boolean originalArt = context.getResources().getBoolean(R.bool.launcher_settings_original_art);
        for (Section section : Section.values()) {
            if (section.title != 0) {
                TextView heading = (TextView) inflater.inflate(R.layout.launcher_settings_category, body, false);
                heading.setText(section.title);
                markHeading(heading);
                add(body, heading, section != Section.HOME);
            }
            for (Action action : actionsIn(section)) {
                View row = inflater.inflate(R.layout.launcher_setting_row, body, false);
                row.setId(action.viewId);
                TextView title = row.findViewById(R.id.launcher_setting_title);
                TextView summary = row.findViewById(R.id.launcher_setting_summary);
                title.setText(action.label);
                if (action.summary != 0) {
                    summary.setText(action.summary);
                    row.setContentDescription(title.getText() + "\n" + summary.getText());
                } else {
                    summary.setVisibility(View.GONE);
                    row.setContentDescription(title.getText());
                }
                if (originalArt && action.icon != 0) {
                    ImageView icon = row.findViewById(R.id.launcher_settings_icon);
                    icon.setImageResource(action.icon);
                    icon.setVisibility(View.VISIBLE);
                }
                row.setAccessibilityDelegate(buttonRole);
                row.setOnClickListener(view -> open.accept(action));
                add(body, row, section == Section.FOOTER);
            }
            if (section == Section.APP) addInstalledVersion(context, inflater, body);
        }
    }

    private static void addInstalledVersion(Context context, LayoutInflater inflater, LinearLayout body) {
        View row = inflater.inflate(R.layout.launcher_setting_version, body, false);
        TextView title = row.findViewById(R.id.launcher_setting_version_title);
        TextView value = row.findViewById(R.id.launcher_setting_version_value);
        String version = installedVersionName(context);
        value.setText(version == null ? context.getText(R.string.launcher_settings_version_unavailable)
                : context.getString(R.string.launcher_settings_version_value, version));
        row.setContentDescription(title.getText() + "\n" + value.getText());
        body.addView(row);
    }

    private static String installedVersionName(Context context) {
        try {
            // M150 reads this package's installed versionName, not the reference version.
            PackageInfo info = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
            String version = info == null ? null : info.versionName;
            return version == null || version.trim().isEmpty() ? null : version;
        } catch (PackageManager.NameNotFoundException | SecurityException unavailable) {
            return null;
        }
    }

    private static void add(LinearLayout body, View child, boolean space) {
        if (space) {
            LinearLayout.LayoutParams layout = (LinearLayout.LayoutParams) child.getLayoutParams();
            layout.topMargin = Math.round(10 * body.getResources().getDisplayMetrics().density);
        }
        body.addView(child);
    }

    static void markHeading(TextView heading) {
        if (Build.VERSION.SDK_INT >= 28) heading.setAccessibilityHeading(true);
    }
}
