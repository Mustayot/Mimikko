/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bkb
 * 原始类名 : PreviousWeatherTimePlugin
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bkb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.content.Context;
import android.view.View;
import android.widget.ImageView;
import android.widget.TextView;
import com.mimikko.mimikkoui.weather_widget_feature.b;
import def.ProviousWeatherTimePluginContract;
import DoubleSupplier.reactivex.functions.Consumer;
import DoubleSupplier.reactivex.functions.Function;
import DoubleSupplier.reactivex.functions.Predicate;

/* compiled from: PreviousWeatherTimePlugin.java */
/* loaded from: classes3.dex */
public class PreviousWeatherTimePlugin extends com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b<bkh> implements ProviousWeatherTimePluginContract.b {
    private static final String TAG = "PreviousWeatherTimePlug";
    private TextView cZT;
    private TextView cZU;
    private TextView cZV;
    private TextView cZW;
    private TextView cZX;
    private ImageView dab;

    @Override // def.bij
    public void aca() {
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a.b
    public int avC() {
        return 0;
    }

    public bkb(Context context) {
        super(context);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b
    /* renamed from: avE, reason: merged with bridge method [inline-methods] */
    public bkh avD() {
        return new ProviousWeatherTimePluginPresenter();
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b
    protected int getLayoutId() {
        return b.l.widget_weather_time_old;
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b
    protected void bG(View view) {
        this.cZT = (TextView) view.findViewById(b.i.widget_time);
        this.cZU = (TextView) view.findViewById(b.i.widget_date);
        this.cZV = (TextView) view.findViewById(b.i.widget_week);
        this.cZW = (TextView) view.findViewById(b.i.widget_temp);
        this.cZX = (TextView) view.findViewById(b.i.widget_city);
        this.dab = (ImageView) view.findViewById(b.i.widget_weather);
    }

    @Override // def.bij
    @SuppressLint({"CheckResult"})
    public void acf() {
        aX(this.cZX).filter(new Predicate() { // from class: def.-$$Lambda$bkb$UHXrM3VIRiBP53NghKXzvvItWLg
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean aT;
                aT = bkb.this.aT(obj);
                return aT;
            }
        }).filter(new Predicate() { // from class: def.-$$Lambda$bkb$-9IK21j973yOp839WNWvolyV5TU
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean aS;
                aS = bkb.this.aS(obj);
                return aS;
            }
        }).map(new Function() { // from class: def.-$$Lambda$bkb$TjfacLQ4YZxF1rxKQ8r_fwSOVsw
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                Activity aR;
                aR = bkb.this.aR(obj);
                return aR;
            }
        }).subscribe((Consumer<? super R>) new Consumer() { // from class: def.-$$Lambda$bkb$Eg3kdtJ1my89FSmW1HfTYCc_NkY
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                bkb.this.aj((Activity) obj);
            }
        });
        aX(this.cZW).subscribe(new Consumer() { // from class: def.-$$Lambda$bkb$bCrN_xauI2mMyqjriK_ldfNxp_o
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                bkb.this.aU(obj);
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
        this.daM.a(activity, this, awd());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void aU(Object obj) throws Exception {
        if (this.daN == 0 || !((bkh) this.daN).avK()) {
            return;
        }
        refresh();
    }

    @Override // def.bke.b
    public void c(String str, String str2, String str3) {
        if (this.cZT != null) {
            this.cZT.setText(str);
        }
        if (this.cZU != null) {
            this.cZU.setText(str2);
        }
        if (this.cZU != null) {
            this.cZV.setText(str3);
        }
    }

    @Override // def.bke.b
    public void a(String str, String str2, int i, int i2) {
        if (this.dab == null || this.cZW == null) {
            return;
        }
        this.cZW.setText(str2);
        if (i2 == 0) {
            this.dab.setVisibility(4);
        } else {
            this.dab.setVisibility(0);
            this.dab.setImageResource(i2);
        }
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a.b
    public void setCity(String str) {
        if (this.cZX != null) {
            this.cZX.setText(str);
        }
    }
}
