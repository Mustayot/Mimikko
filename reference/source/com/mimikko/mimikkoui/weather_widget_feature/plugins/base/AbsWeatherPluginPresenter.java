package com.mimikko.mimikkoui.weather_widget_feature.plugins.base;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Build;
import android.os.PowerManager;
import android.os.SystemClock;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.content.LocalBroadcastManager;
import android.text.TextUtils;
import android.util.SparseArray;
import com.mimikko.common.network.ErrorCode;
import com.mimikko.mimikkoui.weather_widget_feature.b;
import com.mimikko.mimikkoui.weather_widget_feature.beans.Weather;
import com.mimikko.mimikkoui.weather_widget_feature.beans.WeatherItem;
import com.mimikko.mimikkoui.weather_widget_feature.beans.models.WeatherPluginItemEntity;
import com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a;
import com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a.b;
import def.bgl;
import def.bgp;
import def.bhc;
import def.bhr;
import def.bjx;
import def.bkm;
import io.reactivex.Observable;
import io.reactivex.disposables.CompositeDisposable;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.List;
import java.util.TimeZone;

/* loaded from: classes.dex */
public abstract class AbsWeatherPluginPresenter<V extends a.b, T> implements a.InterfaceC0078a<V> {
    private static final String TAG = "AbsWeatherPluginPresenter";
    protected String daB;
    private String daC;
    protected V dar;
    protected bjx dat;
    private com.mimikko.common.network.c<T> dau;
    private com.mimikko.common.network.c<String> dav;
    protected WeatherPluginItemEntity daw;
    protected CompositeDisposable das = new CompositeDisposable();
    private SparseArray<WeatherItem> dax = new SparseArray<>();
    protected volatile boolean daz = false;
    protected volatile boolean daA = false;
    private volatile boolean cKW = false;
    private Calendar cxG = Calendar.getInstance();
    private SimpleDateFormat daD = new SimpleDateFormat("HH:mm");
    private SimpleDateFormat daE = new SimpleDateFormat(avZ());
    protected int[] daF = {b.n.sunday, b.n.monday, b.n.tuesday, b.n.wednesday, b.n.thursday, b.n.friday, b.n.saturday};
    protected boolean daG = true;
    private long daH = Long.MIN_VALUE;
    private BroadcastReceiver AJ = new TimeUpdateReceiver();

    protected abstract void a(@Nullable WeatherItem weatherItem, @NonNull Weather weather);

    protected abstract void aV(T t);

    protected abstract String avV();

    protected String avZ() {
        return "MM月dd日";
    }

    protected abstract int awa();

    protected abstract void c(@Nullable String str, @Nullable String str2, @Nullable String str3);

    protected abstract Observable<com.mimikko.common.bean.d<String>> iH(String str);

    protected abstract Observable<com.mimikko.common.bean.d<T>> iI(String str);

    @Override // def.bih
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public void ar(V v) {
        this.dar = v;
        this.dat = (bjx) com.mimikko.common.network.a.cl(this.dar.getContext()).create(bjx.class);
        avS();
        adY();
    }

    @Override // def.bih
    public void onDestroy() {
        this.das.clear();
        avW();
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a.InterfaceC0078a
    public void a(WeatherPluginItemEntity weatherPluginItemEntity) {
        this.daw = weatherPluginItemEntity;
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a.InterfaceC0078a
    public boolean avK() {
        bgl.d(TAG, " is error = " + this.daA + " is request api = " + this.daz);
        return this.daA && !this.daz;
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a.InterfaceC0078a
    public void avL() {
        if (this.dar == null) {
            return;
        }
        Date date = new Date(System.currentTimeMillis());
        String format = this.daD.format(date);
        String format2 = this.daE.format(date);
        this.cxG.setTimeInMillis(date.getTime());
        boolean f = f(this.cxG);
        if (f != this.daG) {
            this.daG = f;
            avM();
        }
        int i = this.cxG.get(7) - 1;
        if (i < 0) {
            i = 0;
        }
        c(format, format2, this.dar.getContext().getResources().getString(this.daF[i]));
    }

    protected void avM() {
        bgl.d(TAG, "doLightDayChange: isLightDay=" + this.daG);
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a.InterfaceC0078a
    public void avN() {
        if (avY()) {
            bgl.d(TAG, "doUpdateWidgetWeather, city changed cityName=" + this.daB);
            this.daC = null;
        }
        if (!iJ(this.daC)) {
            if (this.dav != null) {
                this.dav.aG(true);
            }
            avO();
            return;
        }
        avP();
    }

    private void avO() {
        this.das.clear();
        com.mimikko.common.network.a.a(iH(this.daB), avQ());
        this.daH = SystemClock.elapsedRealtime();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void avP() {
        this.das.clear();
        com.mimikko.common.network.a.a(iI(this.daC), avR());
        this.daH = SystemClock.elapsedRealtime();
    }

    private com.mimikko.common.network.c<String> avQ() {
        final Context context = this.dar.getContext();
        if (this.dav == null && context != null) {
            this.dav = new com.mimikko.common.network.c<String>() { // from class: com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter.1
                @Override // com.mimikko.common.network.c
                public void onStart() {
                    bgl.d(AbsWeatherPluginPresenter.TAG, "CityUrlRequest onStart ");
                    AbsWeatherPluginPresenter.this.das.add(XI());
                }

                @Override // com.mimikko.common.network.c
                /* renamed from: iL, reason: merged with bridge method [inline-methods] */
                public void onSuccess(String str) {
                    bgl.d(AbsWeatherPluginPresenter.TAG, "CityUrlRequest onSuccess data=" + str);
                    if (AbsWeatherPluginPresenter.this.iJ(str)) {
                        AbsWeatherPluginPresenter.this.daC = str;
                        AbsWeatherPluginPresenter.this.avP();
                    } else {
                        AbsWeatherPluginPresenter.this.p(context, false);
                    }
                }

                @Override // com.mimikko.common.network.c
                public void cE(boolean z) {
                    bgl.d(AbsWeatherPluginPresenter.TAG, "CityUrlRequest onEnd success=" + z);
                    AbsWeatherPluginPresenter.this.daA = z ^ true;
                    if (!z) {
                        AbsWeatherPluginPresenter.this.p(context, true);
                    }
                    AbsWeatherPluginPresenter.this.das.remove(XI());
                }
            };
        }
        return this.dav;
    }

    private com.mimikko.common.network.c<T> avR() {
        final Context context = this.dar.getContext();
        if (this.dau == null && context != null) {
            this.dau = new com.mimikko.common.network.c<T>() { // from class: com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter.2
                @Override // com.mimikko.common.network.c
                public void onStart() {
                    bgl.d(AbsWeatherPluginPresenter.TAG, "getWeatherRequestObserver onStart ");
                    AbsWeatherPluginPresenter.this.daz = true;
                    AbsWeatherPluginPresenter.this.das.add(XI());
                }

                @Override // com.mimikko.common.network.c
                public void onSuccess(T t) {
                    bgl.d(AbsWeatherPluginPresenter.TAG, "WeatherRequest onSuccess data=" + t);
                    if (t == null) {
                        AbsWeatherPluginPresenter.this.p(context, false);
                    } else {
                        AbsWeatherPluginPresenter.this.aV(t);
                    }
                }

                @Override // com.mimikko.common.network.c, io.reactivex.Observer
                public void onError(Throwable th) {
                    AbsWeatherPluginPresenter.this.daA = true;
                    AbsWeatherPluginPresenter.this.daz = false;
                    AbsWeatherPluginPresenter.this.p(context, false);
                    bgl.e(AbsWeatherPluginPresenter.TAG, "WeatherRequest onError error=" + th);
                }

                @Override // com.mimikko.common.network.c
                public void a(ErrorCode.Error error) {
                    AbsWeatherPluginPresenter.this.daA = true;
                    AbsWeatherPluginPresenter.this.daz = false;
                    AbsWeatherPluginPresenter.this.p(context, true);
                    bgl.e(AbsWeatherPluginPresenter.TAG, "WeatherRequest onErrorServer error=" + error);
                }

                @Override // com.mimikko.common.network.c
                public void cE(boolean z) {
                    bgl.d(AbsWeatherPluginPresenter.TAG, "WeatherRequest onEnd success=" + z);
                    AbsWeatherPluginPresenter.this.daz = false;
                    AbsWeatherPluginPresenter.this.daA = z ^ true;
                    AbsWeatherPluginPresenter.this.das.remove(XI());
                }
            };
        }
        return this.dau;
    }

    private void avS() {
        if (this.dax.size() == 0) {
            bhr.ix("parseWeatherItem");
            List<WeatherItem> P = bkm.P(this.dar.getContext(), awa());
            if (P != null) {
                for (WeatherItem weatherItem : P) {
                    this.dax.put(weatherItem.getId(), weatherItem);
                }
            }
            bhr.end("parseWeatherItem");
        }
    }

    protected WeatherItem op(int i) {
        return this.dax.get(i);
    }

    protected boolean iJ(String str) {
        return !TextUtils.isEmpty(str) && (str.startsWith("http://") || str.startsWith("https://"));
    }

    protected boolean f(Calendar calendar) {
        int i = calendar.get(11);
        return 8 <= i && i < 20;
    }

    protected String avT() {
        String string = bkm.getPrefs(this.dar.getContext()).getString(avV() + this.daB, "");
        if (TextUtils.isEmpty(string)) {
            return null;
        }
        bhr.ix("AbsWeatherPluginPresenter#getSpCityWeather");
        String decrypt = com.mimikko.common.utils.a.decrypt(string);
        bhr.af("AbsWeatherPluginPresenter#getSpCityWeather", "denUrl=" + decrypt);
        return decrypt;
    }

    protected void avU() {
        bhr.ix("AbsWeatherPluginPresenter#setSpCityWeather");
        String eE = com.mimikko.common.utils.a.eE(this.daC);
        bhr.af("AbsWeatherPluginPresenter#setSpCityWeather", "url=" + this.daC);
        bkm.getPrefs(this.dar.getContext()).edit().putString(avV() + this.daB, eE).apply();
    }

    protected int a(Context context, WeatherItem weatherItem) {
        if (this.daG) {
            return weatherItem.getBgDay();
        }
        int bgNight = weatherItem.getBgNight();
        return bgNight == 0 ? weatherItem.getBgDay() : bgNight;
    }

    protected int b(Context context, WeatherItem weatherItem) {
        if (this.daG) {
            return weatherItem.getIcon();
        }
        int weatherNightIcon = weatherItem.getWeatherNightIcon();
        return weatherNightIcon == 0 ? weatherItem.getIcon() : weatherNightIcon;
    }

    private void adY() {
        bgl.d(TAG, "register");
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction("android.intent.action.TIME_TICK");
        intentFilter.addAction("android.intent.action.TIMEZONE_CHANGED");
        intentFilter.addAction("android.intent.action.TIME_SET");
        intentFilter.addAction("android.net.conn.CONNECTIVITY_CHANGE");
        if (Build.VERSION.SDK_INT >= 23) {
            intentFilter.addAction("android.os.action.DEVICE_IDLE_MODE_CHANGED");
        }
        if (bgp.afV()) {
            intentFilter.addAction(com.mimikko.mimikkoui.weather_widget_feature.c.cZG);
        }
        this.dar.getContext().registerReceiver(this.AJ, intentFilter);
        IntentFilter intentFilter2 = new IntentFilter();
        intentFilter2.addAction(com.mimikko.mimikkoui.weather_widget_feature.c.cZH);
        LocalBroadcastManager.getInstance(this.dar.getContext()).registerReceiver(this.AJ, intentFilter2);
    }

    private void avW() {
        bgl.d(TAG, "unregister");
        try {
            this.dar.getContext().unregisterReceiver(this.AJ);
            LocalBroadcastManager.getInstance(this.dar.getContext()).unregisterReceiver(this.AJ);
        } catch (Exception e) {
            bgl.e(TAG, "unregisterReceiver: ", e);
        }
    }

    protected final Weather avX() {
        return new Weather();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void p(Context context, boolean z) {
        WeatherItem op = op(z ? com.mimikko.mimikkoui.weather_widget_feature.c.cZt : com.mimikko.mimikkoui.weather_widget_feature.c.cZu);
        if (op != null) {
            a(op, avX());
        }
    }

    private boolean avY() {
        if (this.daw == null || TextUtils.equals(this.daB, this.daw.getData())) {
            return false;
        }
        this.daB = this.daw.getData();
        iK(bkm.ai(this.dar.getContext(), this.daB));
        return true;
    }

    protected void iK(String str) {
        this.dar.setCity(str);
    }

    /* loaded from: classes2.dex */
    public class TimeUpdateReceiver extends BroadcastReceiver {
        public TimeUpdateReceiver() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            boolean z;
            String action = intent.getAction();
            boolean z2 = false;
            if ("android.intent.action.TIME_SET".equals(action) || "android.intent.action.TIME_TICK".equals(action) || "android.intent.action.TIMEZONE_CHANGED".equals(action)) {
                z = false;
            } else {
                z = com.mimikko.mimikkoui.weather_widget_feature.c.cZG.equals(action);
                if (!z) {
                    if (com.mimikko.mimikkoui.weather_widget_feature.c.cZH.equals(action)) {
                        AbsWeatherPluginPresenter.this.avL();
                        if (SystemClock.elapsedRealtime() - AbsWeatherPluginPresenter.this.daH <= 120000 || !bhc.bf(context)) {
                            return;
                        }
                        bgl.d(AbsWeatherPluginPresenter.TAG, "Retry get widget weather...doUpdateWidgetWeather...WIDGET_RESUME_ACTION");
                        AbsWeatherPluginPresenter.this.avN();
                        return;
                    }
                    if ("android.net.conn.CONNECTIVITY_CHANGE".equals(action)) {
                        if (bhc.bf(context) && AbsWeatherPluginPresenter.this.daA) {
                            bgl.d(AbsWeatherPluginPresenter.TAG, "onReceive net is available and is error, retry...doUpdateWidgetWeather");
                            AbsWeatherPluginPresenter.this.avN();
                            return;
                        }
                        return;
                    }
                    if (Build.VERSION.SDK_INT < 23 || !"android.os.action.DEVICE_IDLE_MODE_CHANGED".equals(action)) {
                        return;
                    }
                    PowerManager powerManager = (PowerManager) context.getSystemService("power");
                    StringBuilder sb = new StringBuilder();
                    sb.append("onReceive DEVICE_IDLE_MODE_CHANGED isDeviceIdleMode=");
                    if (powerManager != null && powerManager.isDeviceIdleMode()) {
                        z2 = true;
                    }
                    sb.append(z2);
                    sb.append(", isConnected=");
                    sb.append(bhc.bf(context));
                    sb.append(", isNetworkAvailable=");
                    sb.append(bhc.isNetworkAvailable(context));
                    bgl.d(AbsWeatherPluginPresenter.TAG, sb.toString());
                    if (powerManager == null || powerManager.isDeviceIdleMode() || !bhc.isNetworkAvailable(context)) {
                        return;
                    }
                    bgl.d(AbsWeatherPluginPresenter.TAG, "onReceive DEVICE_IDLE_MODE_CHANGED, isAvailable...doUpdateWidgetWeather");
                    AbsWeatherPluginPresenter.this.avN();
                    return;
                }
            }
            if ("android.intent.action.TIMEZONE_CHANGED".equals(action)) {
                AbsWeatherPluginPresenter.this.cxG.setTimeZone(TimeZone.getDefault());
                AbsWeatherPluginPresenter.this.daD.setTimeZone(TimeZone.getDefault());
                AbsWeatherPluginPresenter.this.daE.setTimeZone(TimeZone.getDefault());
            }
            AbsWeatherPluginPresenter.this.avL();
            if (z) {
                bgl.d(AbsWeatherPluginPresenter.TAG, "Retry get widget weather...doUpdateWidgetWeather...forceRefresh=" + z + ", isConnected=" + bhc.bf(context) + ", isNetworkAvailable=" + bhc.isNetworkAvailable(context));
                AbsWeatherPluginPresenter.this.avN();
            }
        }
    }
}
