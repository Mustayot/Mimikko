package com.android.launcher3;

import android.content.Context;
import android.os.Build;
import android.view.View;
import android.widget.Button;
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
        ICON_PACK(Section.HOME, R.id.launcher_settings_icon_pack, R.string.launcher_icon_pack),
        ICON_CACHE(Section.HOME, R.id.launcher_settings_icon_cache, R.string.launcher_icon_cache_clear),
        ICONS(Section.HOME, R.id.launcher_settings_icons, R.string.launcher_settings_icons),
        DOCK(Section.HOME, R.id.launcher_settings_dock, R.string.dock_icon_label),
        DRAWER(Section.HOME, R.id.launcher_settings_drawer, R.string.launcher_settings_drawer),
        SCROLL(Section.HOME, R.id.launcher_settings_scroll, R.string.launcher_settings_scroll),
        SHORTCUTS(Section.HOME, R.id.launcher_settings_shortcuts, R.string.launcher_settings_shortcuts),
        DEFAULT_HOME(Section.SYSTEM, R.id.launcher_settings_default_home, R.string.launcher_settings_default_home),
        BACKUPS(Section.SYSTEM, R.id.launcher_settings_backups, R.string.launcher_settings_backups),
        APP_INFO(Section.APP, R.id.launcher_settings_app_info, R.string.launcher_settings_app_info),
        ABOUT(Section.APP, R.id.launcher_settings_about, R.string.launcher_about_title),
        TOOLS(Section.FOOTER, R.id.launcher_settings_tools, R.string.desktop_tools);

        final Section section;
        final int viewId;
        final int label;

        Action(Section section, int viewId, int label) {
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
        float density = context.getResources().getDisplayMetrics().density;
        for (Section section : Section.values()) {
            if (section.title != 0) {
                TextView heading = new TextView(context);
                heading.setText(section.title);
                heading.setTextColor(0xff45243d);
                heading.setTextSize(16);
                heading.setPaddingRelative(0, Math.round(20 * density), 0, Math.round(4 * density));
                markHeading(heading);
                body.addView(heading);
            }
            for (Action action : actionsIn(section)) {
                Button row = new Button(context);
                row.setId(action.viewId);
                row.setText(action.label);
                row.setAllCaps(false);
                row.setTextAlignment(View.TEXT_ALIGNMENT_VIEW_START);
                row.setMinimumHeight(Math.round(48 * density));
                row.setFocusable(true);
                row.setOnClickListener(view -> open.accept(action));
                LinearLayout.LayoutParams layout = new LinearLayout.LayoutParams(-1, -2);
                if (section == Section.FOOTER) layout.topMargin = Math.round(16 * density);
                body.addView(row, layout);
            }
        }
    }

    static void markHeading(TextView heading) {
        if (Build.VERSION.SDK_INT >= 28) heading.setAccessibilityHeading(true);
    }
}
