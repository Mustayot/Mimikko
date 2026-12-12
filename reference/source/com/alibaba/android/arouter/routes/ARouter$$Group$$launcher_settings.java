package com.alibaba.android.arouter.routes;

import com.alibaba.android.arouter.facade.enums.RouteType;
import com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.AboutActivity;
import com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.BackupListActivity;
import com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.DesktopSettingActivity;
import com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.DevelopActivity;
import com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.DrawerSettingActivity;
import com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.FloatBallSettingActivity;
import com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.HelpActivity;
import com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.HelpListActivity;
import com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.HomeWifiActivity;
import com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.LauncherLabActivity;
import com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.LauncherSettingActivity;
import com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.LocationPremissionActivity;
import com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.QuestionActivity;
import com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.QuickMenuSettingActivity;
import com.mimikko.mimikkoui.feature_launcher_settings.ui.activity.ScrollSettingActivity;
import def.fj;
import def.fx;
import java.util.HashMap;
import java.util.Map;

/* loaded from: classes.dex */
public class ARouter$$Group$$launcher_settings implements fx {
    @Override // def.fx
    public void loadInto(Map<String, fj> map) {
        map.put("/launcher_settings/about", fj.a(RouteType.ACTIVITY, AboutActivity.class, "/launcher_settings/about", "launcher_settings", null, -1, Integer.MIN_VALUE));
        map.put("/launcher_settings/backup_list", fj.a(RouteType.ACTIVITY, BackupListActivity.class, "/launcher_settings/backup_list", "launcher_settings", null, -1, Integer.MIN_VALUE));
        map.put("/launcher_settings/desktop_setting", fj.a(RouteType.ACTIVITY, DesktopSettingActivity.class, "/launcher_settings/desktop_setting", "launcher_settings", null, -1, Integer.MIN_VALUE));
        map.put("/launcher_settings/develop", fj.a(RouteType.ACTIVITY, DevelopActivity.class, "/launcher_settings/develop", "launcher_settings", null, -1, Integer.MIN_VALUE));
        map.put("/launcher_settings/drawer", fj.a(RouteType.ACTIVITY, DrawerSettingActivity.class, "/launcher_settings/drawer", "launcher_settings", null, -1, Integer.MIN_VALUE));
        map.put("/launcher_settings/float_ball", fj.a(RouteType.ACTIVITY, FloatBallSettingActivity.class, "/launcher_settings/float_ball", "launcher_settings", null, -1, Integer.MIN_VALUE));
        map.put("/launcher_settings/help/list", fj.a(RouteType.ACTIVITY, HelpListActivity.class, "/launcher_settings/help/list", "launcher_settings", new HashMap<String, Integer>() { // from class: com.alibaba.android.arouter.routes.ARouter$$Group$$launcher_settings.1
            {
                put("typeId", 8);
                put("title", 8);
            }
        }, -1, Integer.MIN_VALUE));
        map.put("/launcher_settings/help/main", fj.a(RouteType.ACTIVITY, HelpActivity.class, "/launcher_settings/help/main", "launcher_settings", null, -1, Integer.MIN_VALUE));
        map.put("/launcher_settings/homewifi", fj.a(RouteType.ACTIVITY, HomeWifiActivity.class, "/launcher_settings/homewifi", "launcher_settings", null, -1, Integer.MIN_VALUE));
        map.put("/launcher_settings/launcher_lab", fj.a(RouteType.ACTIVITY, LauncherLabActivity.class, "/launcher_settings/launcher_lab", "launcher_settings", null, -1, Integer.MIN_VALUE));
        map.put("/launcher_settings/locationpermission", fj.a(RouteType.ACTIVITY, LocationPremissionActivity.class, "/launcher_settings/locationpermission", "launcher_settings", null, -1, Integer.MIN_VALUE));
        map.put("/launcher_settings/main", fj.a(RouteType.ACTIVITY, LauncherSettingActivity.class, "/launcher_settings/main", "launcher_settings", null, -1, Integer.MIN_VALUE));
        map.put("/launcher_settings/question", fj.a(RouteType.ACTIVITY, QuestionActivity.class, "/launcher_settings/question", "launcher_settings", new HashMap<String, Integer>() { // from class: com.alibaba.android.arouter.routes.ARouter$$Group$$launcher_settings.2
            {
                put("title", 8);
                put("content", 8);
            }
        }, -1, Integer.MIN_VALUE));
        map.put("/launcher_settings/quick_menu_setting", fj.a(RouteType.ACTIVITY, QuickMenuSettingActivity.class, "/launcher_settings/quick_menu_setting", "launcher_settings", null, -1, Integer.MIN_VALUE));
        map.put("/launcher_settings/scroll_setting", fj.a(RouteType.ACTIVITY, ScrollSettingActivity.class, "/launcher_settings/scroll_setting", "launcher_settings", null, -1, Integer.MIN_VALUE));
    }
}
