package com.mimikko.mimikkoui.weather_widget_feature.plugins.base;

import com.mimikko.mimikkoui.weather_widget_feature.beans.Weather;
import com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a;
import com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a.b;
import io.reactivex.Observable;
import java.util.List;

/* compiled from: MultiWeatherPluginPresenter.java */
/* loaded from: classes.dex */
public abstract class c<V extends a.b> extends AbsWeatherPluginPresenter<V, List<Weather>> {
    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    protected String avV() {
        return com.mimikko.mimikkoui.weather_widget_feature.c.cZE;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    /* renamed from: bj, reason: merged with bridge method [inline-methods] */
    public void aV(List<Weather> list) {
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    protected Observable<com.mimikko.common.bean.d<List<Weather>>> iI(String str) {
        return this.dat.iF(str);
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    protected Observable<com.mimikko.common.bean.d<String>> iH(String str) {
        return this.dat.iE(str);
    }
}
