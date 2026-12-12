package com.mimikko.mimikkoui.weather_widget_feature.plugins.base;

import android.content.Context;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import com.mimikko.mimikkoui.weather_widget_feature.beans.models.WeatherPluginItemEntity;
import com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter;
import com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a;
import com.mimikko.mimikkoui.weather_widget_feature.provider.WeatherPluginProvider;
import def.ahz;
import def.bgl;
import def.bht;
import io.reactivex.Observable;
import io.reactivex.ObservableSource;
import io.reactivex.functions.Function;
import io.reactivex.functions.Predicate;
import java.util.UUID;
import java.util.concurrent.TimeUnit;

/* compiled from: LauncherBasePlugin.java */
/* loaded from: classes2.dex */
public abstract class b<P extends AbsWeatherPluginPresenter> implements View.OnAttachStateChangeListener, a.b {
    public static final String EXTRA_ID = "config";
    public static final String daJ = "config_name";
    public static final int daK = 8216;
    public static final int daL = 8217;
    protected Context context;
    protected WeatherPluginProvider daM;
    protected P daN = avD();
    protected WeatherPluginItemEntity daw;
    protected View itemView;
    protected LayoutInflater mLayoutInflater;

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ boolean cl(View view) throws Exception {
        return view != null;
    }

    @Override // def.bij
    public void abY() {
    }

    protected abstract P avD();

    public boolean awb() {
        return true;
    }

    protected abstract void bG(View view);

    protected abstract int getLayoutId();

    @Override // def.bij
    public void onFinish() {
    }

    public b(Context context) {
        this.context = context;
        this.mLayoutInflater = LayoutInflater.from(context);
    }

    @Override // def.bij
    public Context getContext() {
        return this.context;
    }

    public void t(ViewGroup viewGroup) {
        View inflate = this.mLayoutInflater.inflate(getLayoutId(), viewGroup, false);
        inflate.addOnAttachStateChangeListener(this);
        this.itemView = inflate;
        this.itemView.setTag(this.daw.getId());
        bG(inflate);
        aca();
        acf();
    }

    public void refresh() {
        if (this.daN != null) {
            this.daN.avL();
            this.daN.avN();
        }
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a.b
    public UUID getId() {
        return (UUID) this.itemView.getTag();
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a.b
    public String getTag() {
        if (getId() != null) {
            return getId().toString();
        }
        return null;
    }

    public View getView() {
        return this.itemView;
    }

    public void c(WeatherPluginProvider weatherPluginProvider) {
        this.daM = weatherPluginProvider;
    }

    public WeatherPluginProvider awc() {
        return this.daM;
    }

    public WeatherPluginItemEntity awd() {
        return this.daw;
    }

    public void b(WeatherPluginItemEntity weatherPluginItemEntity) {
        this.daw = weatherPluginItemEntity;
        if (this.daN != null) {
            this.daN.a(weatherPluginItemEntity);
        }
    }

    @Override // def.bij
    public void fB(String str) {
        bht.a(this.context, str);
    }

    public Observable<Object> aX(View view) {
        return Observable.just(view).filter(new Predicate() { // from class: com.mimikko.mimikkoui.weather_widget_feature.plugins.base.-$$Lambda$b$egDE6g5rt676kVKj7DAW8rmMNFs
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean cl;
                cl = b.cl((View) obj);
                return cl;
            }
        }).flatMap(new Function() { // from class: com.mimikko.mimikkoui.weather_widget_feature.plugins.base.-$$Lambda$b$YMJRr-y2ibZcI-O1GahqPhGQK6M
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                ObservableSource ck;
                ck = b.ck((View) obj);
                return ck;
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ ObservableSource ck(View view) throws Exception {
        return ahz.af(view).throttleFirst(500L, TimeUnit.MILLISECONDS);
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public void onViewAttachedToWindow(View view) {
        bgl.d("LauncherBasePlugin", "onViewAttachedToWindow: ");
        this.daN.ar(this);
        refresh();
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public void onViewDetachedFromWindow(View view) {
        bgl.d("LauncherBasePlugin", "onViewDetachedFromWindow: ");
        this.daN.onDestroy();
    }

    public String toString() {
        return getClass().getSimpleName() + "{mEntity=" + this.daw + '}';
    }
}
