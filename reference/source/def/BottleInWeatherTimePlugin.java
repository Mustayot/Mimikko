/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bjy
 * 原始类名 : BottleInWeatherTimePlugin
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bjy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.content.Context;
import android.support.annotation.ColorRes;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;
import com.mimikko.mimikkoui.weather_widget_feature.b;
import def.BottleWeatherPluginContract;
import DoubleSupplier.reactivex.functions.Consumer;
import DoubleSupplier.reactivex.functions.Function;
import DoubleSupplier.reactivex.functions.Predicate;

/* compiled from: BottleInWeatherTimePlugin.java */
/* loaded from: classes3.dex */
public class BottleInWeatherTimePlugin extends com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b<bkg> implements BottleWeatherPluginContract.b {
    private ImageView cZK;
    private ImageView cZL;
    private ImageView cZM;
    private TextView cZN;
    private TextView cZO;
    private TextView cZP;
    private FrameLayout cZQ;

    private boolean om(int i) {
        return i == 100001 || i == 100000;
    }

    private boolean on(int i) {
        return i == 20 || i == 21;
    }

    private boolean oo(int i) {
        return i == 29 || i == 30 || i == 53 || i == 54 || i == 55 || i == 56;
    }

    @Override // def.bij
    public void aca() {
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a.b
    public int avC() {
        return 2;
    }

    public bjy(Context context) {
        super(context);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b
    /* renamed from: avB, reason: merged with bridge method [inline-methods] */
    public bkg avD() {
        return new BottleWeatherPluginPresenter();
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b
    protected int getLayoutId() {
        return b.l.widget_weather_time_bottle_in;
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b
    protected void bG(View view) {
        this.cZQ = (FrameLayout) view.findViewById(b.i.widget_panel);
        this.cZK = (ImageView) view.findViewById(b.i.iv_weather_widget_weather_bg);
        this.cZL = (ImageView) view.findViewById(b.i.iv_weather_widget_weather_icon);
        this.cZM = (ImageView) view.findViewById(b.i.iv_weather_widget_emoji_icon);
        this.cZN = (TextView) view.findViewById(b.i.tv_weather_widget_weather);
        this.cZP = (TextView) view.findViewById(b.i.tv_weather_widget_temp);
        this.cZO = (TextView) view.findViewById(b.i.tv_weather_widget_city);
    }

    @Override // def.bij
    public void acf() {
        aX(this.cZQ).filter(new Predicate() { // from class: def.-$$Lambda$bjy$_krkiyuUkvyZhgrsQncInxwH94w
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean aT;
                aT = bjy.this.aT(obj);
                return aT;
            }
        }).filter(new Predicate() { // from class: def.-$$Lambda$bjy$7XhaUhPfeLcSJvXrkFG78yh3mBY
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean aS;
                aS = bjy.this.aS(obj);
                return aS;
            }
        }).map(new Function() { // from class: def.-$$Lambda$bjy$qxBbYgRZftBjJLkYDgGj5iQ4ZlU
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                Activity aR;
                aR = bjy.this.aR(obj);
                return aR;
            }
        }).subscribe((Consumer<? super R>) new Consumer() { // from class: def.-$$Lambda$bjy$xfkxbbO6OsWXct9qaRVr62dbs9E
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                bjy.this.aj((Activity) obj);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean aT(Object obj) throws Exception {
        return this.daM != null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ boolean aS(Object obj) throws Exception {
        return getContext() instanceof Activity;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ Activity aR(Object obj) throws Exception {
        return (Activity) getContext();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aj(Activity activity) throws Exception {
        if (this.daN != 0 && !((bkg) this.daN).avK()) {
            this.daM.a(activity, this, awd());
        } else {
            refresh();
        }
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a.b
    public void setCity(String str) {
        if (this.cZO != null) {
            this.cZO.setText(str);
        }
    }

    @Override // def.bkd.b
    public void a(int i, String str, String str2, int i2, int i3, int i4) {
        if (this.cZK == null || this.cZP == null) {
            return;
        }
        this.cZO.setVisibility(0);
        this.cZP.setVisibility(0);
        this.cZN.setText(str);
        this.cZP.setText(str2);
        if (i3 == 0) {
            this.cZM.setVisibility(4);
        } else {
            this.cZM.setVisibility(0);
            this.cZM.setImageResource(i3);
        }
        if (i2 == 0) {
            this.cZL.setVisibility(4);
        } else {
            this.cZL.setVisibility(0);
            this.cZL.setImageResource(i2);
            this.cZK.setImageResource(i4);
        }
        if (om(i)) {
            ol(getColor(b.f.weather_new_shadow_color_red));
            this.cZP.setVisibility(8);
            this.cZO.setVisibility(8);
        } else if (on(i)) {
            ol(getColor(b.f.weather_new_shadow_color_orange));
        } else if (oo(i)) {
            ol(getColor(b.f.weather_new_shadow_color_gray));
        } else {
            ol(getColor(b.f.weather_new_shadow_color_blue));
        }
    }

    private void ol(int i) {
        this.cZN.setShadowLayer(10.0f, 0.0f, 0.0f, i);
        this.cZP.setShadowLayer(10.0f, 0.0f, 0.0f, i);
        this.cZO.setShadowLayer(10.0f, 0.0f, 0.0f, i);
    }

    private int getColor(@ColorRes int i) {
        return getContext().getResources().getColor(i);
    }
}
