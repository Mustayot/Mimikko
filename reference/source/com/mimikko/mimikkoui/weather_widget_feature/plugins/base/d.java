package com.mimikko.mimikkoui.weather_widget_feature.plugins.base;

import com.mimikko.mimikkoui.weather_widget_feature.beans.Weather;
import com.mimikko.mimikkoui.weather_widget_feature.beans.WeatherItem;
import com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a;
import com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a.b;
import io.reactivex.Observable;

/* compiled from: SingleWeatherPluginPresenter.java */
/* loaded from: classes2.dex */
public abstract class d<V extends a.b> extends AbsWeatherPluginPresenter<V, Weather> {
    private WeatherItem daO;
    private Weather daP;

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    protected String avV() {
        return com.mimikko.mimikkoui.weather_widget_feature.c.cZD;
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    protected Observable<com.mimikko.common.bean.d<Weather>> iI(String str) {
        return this.dat.iD(str);
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    protected Observable<com.mimikko.common.bean.d<String>> iH(String str) {
        return this.dat.iC(str);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void aV(Weather weather) {
        WeatherItem op = op(weather.getImg());
        if (op != null) {
            a(op, weather);
            this.daO = op;
            this.daP = weather;
            return;
        }
        a((WeatherItem) null, weather);
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    protected void avM() {
        super.avM();
        if (this.daO == null || this.daP == null) {
            return;
        }
        a(this.daO, this.daP);
    }
}
