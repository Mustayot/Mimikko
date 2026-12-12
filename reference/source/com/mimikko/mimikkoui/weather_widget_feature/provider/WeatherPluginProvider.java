package com.mimikko.mimikkoui.weather_widget_feature.provider;

import android.app.Activity;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import com.android.launcher3.al;
import com.mimikko.mimikkoui.app_widget_providers.IPluginCallback;
import com.mimikko.mimikkoui.app_widget_providers.IPluginProvider;
import com.mimikko.mimikkoui.city_picker.CityPickerActivity;
import com.mimikko.mimikkoui.weather_widget_feature.a;
import com.mimikko.mimikkoui.weather_widget_feature.beans.models.WeatherPluginItemEntity;
import com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b;
import def.bgl;
import def.bjy;
import def.bjz;
import def.bka;
import def.bkb;
import def.bkc;
import def.bkl;
import java.util.UUID;

/* loaded from: classes2.dex */
public class WeatherPluginProvider implements IPluginProvider {
    public static final String TAG = "WeatherPluginMaster";
    private static final int dbk = 8216;
    private b dbl;
    private IPluginCallback dbm;
    private ComponentName dbn = new ComponentName("com.mimikko.mimikkoui.weather_widget_feature.plugins", "com.mimikko.mimikkoui.weather_widget_feature.plugins.LauncherWeatherTimePlugin");
    private ComponentName dbo = new ComponentName("com.mimikko.mimikkoui.weather_widget_feature.plugins", "com.mimikko.mimikkoui.weather_widget_feature.plugins.BottleInWeatherTimePlugin");
    private ComponentName dbp = new ComponentName("com.mimikko.mimikkoui.weather_widget_feature.plugins", "com.mimikko.mimikkoui.weather_widget_feature.plugins.BottleOutWeatherTimePlugin");
    private ComponentName dbq = new ComponentName("com.mimikko.mimikkoui.weather_widget_feature.plugins", "com.mimikko.mimikkoui.weather_widget_feature.plugins.StationBoardWeatherTimePlugin");
    private ComponentName dbr = new ComponentName(a.APPLICATION_ID, "com.mimikko.mimikkoui.weather_widget_feature.plugins.PreviousWeatherTimePlugin");

    @Override // com.mimikko.mimikkoui.app_widget_providers.IPluginProvider
    public int hY() {
        return al.d.EE;
    }

    @Override // com.mimikko.mimikkoui.app_widget_providers.IPluginProvider
    public void m(Activity activity) {
        bkl.awr().init(activity);
    }

    @Override // com.mimikko.mimikkoui.app_widget_providers.IPluginProvider
    public View a(ViewGroup viewGroup, ComponentName componentName, IPluginCallback iPluginCallback) {
        this.dbm = iPluginCallback;
        UUID randomUUID = UUID.randomUUID();
        WeatherPluginItemEntity weatherPluginItemEntity = new WeatherPluginItemEntity();
        weatherPluginItemEntity.setId(randomUUID);
        weatherPluginItemEntity.setName(componentName);
        bkl.awr().c(weatherPluginItemEntity);
        b a = a(componentName, weatherPluginItemEntity, viewGroup);
        bgl.d(TAG, "addPlugin: basePlugin=" + a);
        if (a == null) {
            bgl.e(TAG, "addPlugin, can not found  LauncherBasePlugin, cn=" + componentName);
            return null;
        }
        if (a.awb()) {
            a((Activity) viewGroup.getContext(), a, weatherPluginItemEntity);
        }
        return a.getView();
    }

    @Override // com.mimikko.mimikkoui.app_widget_providers.IPluginProvider
    public View a(ViewGroup viewGroup, String str) {
        WeatherPluginItemEntity f = bkl.awr().f(UUID.fromString(str));
        if (f == null || f.getName() == null) {
            return null;
        }
        b a = a(f.getName(), f, viewGroup);
        View view = a == null ? null : a.getView();
        if (view == null) {
            return null;
        }
        bgl.d(TAG, "restorePlugin: basePlugin=" + a);
        return view;
    }

    @Nullable
    private b a(ComponentName componentName, WeatherPluginItemEntity weatherPluginItemEntity, ViewGroup viewGroup) {
        b bkcVar;
        Context context = viewGroup.getContext();
        if (componentName.equals(this.dbr)) {
            bkcVar = new bkb(context);
        } else if (componentName.equals(this.dbn)) {
            bkcVar = new bka(context);
        } else if (componentName.equals(this.dbo)) {
            bkcVar = new bjy(context);
        } else if (componentName.equals(this.dbp)) {
            bkcVar = new bjz(context);
        } else {
            bkcVar = componentName.equals(this.dbq) ? new bkc(context) : null;
        }
        if (bkcVar != null) {
            bkcVar.b(weatherPluginItemEntity);
            bkcVar.c(this);
            bkcVar.t(viewGroup);
        }
        return bkcVar;
    }

    @Override // com.mimikko.mimikkoui.app_widget_providers.IPluginProvider
    public void eZ(String str) {
        if (TextUtils.isEmpty(str)) {
            return;
        }
        bgl.d(TAG, "removePluginRecord: uuid=" + str);
        UUID fromString = UUID.fromString(str);
        if (str == null) {
            return;
        }
        bkl.awr().e(fromString);
    }

    public void a(Activity activity, b bVar, WeatherPluginItemEntity weatherPluginItemEntity) {
        bgl.d(TAG, "startConfig: basePlugin=" + bVar);
        this.dbl = bVar;
        Intent intent = new Intent(activity, (Class<?>) CityPickerActivity.class);
        intent.putExtra(b.EXTRA_ID, weatherPluginItemEntity.getId().toString());
        com.mimikko.common.utils.b.b(activity, intent, 8216);
    }

    @Override // com.mimikko.mimikkoui.app_widget_providers.IPluginProvider
    public boolean onActivityResult(int i, int i2, Intent intent) {
        if (i != 8216) {
            return false;
        }
        if (i2 == -1 && intent != null) {
            String stringExtra = intent.getStringExtra("picked_city");
            bgl.d(TAG, "onActivityResult: cityName=" + stringExtra + ", mPendingPlugin=" + this.dbl);
            if (this.dbl == null || stringExtra == null) {
                return true;
            }
            WeatherPluginItemEntity awd = this.dbl.awd();
            if (awd != null) {
                awd.setData(stringExtra);
                bkl.awr().c(awd);
                View view = this.dbl.getView();
                if (view == null) {
                    return true;
                }
                if (view.getParent() == null && this.dbm != null) {
                    this.dbm.a(String.valueOf(this.dbl.getId()), view);
                }
                this.dbl.refresh();
            }
        } else {
            if (this.dbm == null) {
                return false;
            }
            bgl.d(TAG, "onActivityResult: mPendingAddCallBack onCanceled");
            this.dbm.onCanceled();
        }
        this.dbl = null;
        this.dbm = null;
        return true;
    }
}
