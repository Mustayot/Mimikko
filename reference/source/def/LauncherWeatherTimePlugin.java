/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bka
 * 原始类名 : LauncherWeatherTimePlugin
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bka.smali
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
import java.util.Calendar;
import java.util.Locale;

/* compiled from: LauncherWeatherTimePlugin.java */
/* loaded from: classes3.dex */
public class LauncherWeatherTimePlugin extends com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b<bkh> implements ProviousWeatherTimePluginContract.b {
    private static final String TAG = "LauncherWeatherTimePlug";
    private View cZS;
    private TextView cZT;
    private TextView cZU;
    private TextView cZV;
    private TextView cZW;
    private TextView cZX;
    private TextView cZY;
    private ImageView cZZ;
    private ImageView daa;

    @Override // def.bij
    public void aca() {
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a.b
    public int avC() {
        return 1;
    }

    public bka(Context context) {
        super(context);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b
    /* renamed from: avE, reason: merged with bridge method [inline-methods] */
    public bkh avD() {
        return new ProviousWeatherTimePluginPresenter();
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b
    public int getLayoutId() {
        return b.l.widget_weather_time;
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.b
    protected void bG(View view) {
        this.cZS = view.findViewById(b.i.widget_panel);
        this.cZT = (TextView) view.findViewById(b.i.widget_time);
        this.cZU = (TextView) view.findViewById(b.i.widget_date);
        this.cZV = (TextView) view.findViewById(b.i.widget_week);
        this.cZW = (TextView) view.findViewById(b.i.widget_temp);
        this.cZX = (TextView) view.findViewById(b.i.widget_city);
        this.cZY = (TextView) view.findViewById(b.i.widget_weather);
        this.cZZ = (ImageView) view.findViewById(b.i.widget_weather_icon);
        this.daa = (ImageView) view.findViewById(b.i.widget_weather_bg);
    }

    @Override // def.bij
    @SuppressLint({"CheckResult"})
    public void acf() {
        aX(this.cZX).filter(new Predicate() { // from class: def.-$$Lambda$bka$5uQgiKol5LrJR1WUhwTNyjbpd_A
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean aT;
                aT = bka.this.aT(obj);
                return aT;
            }
        }).filter(new Predicate() { // from class: def.-$$Lambda$bka$QhIHhmhZavA_6Ccq6qRSZySw6lw
            @Override // io.reactivex.functions.Predicate
            public final boolean test(Object obj) {
                boolean aS;
                aS = bka.this.aS(obj);
                return aS;
            }
        }).map(new Function() { // from class: def.-$$Lambda$bka$XCMynONJmaDGi3Fx7yAJeaXO4S4
            @Override // io.reactivex.functions.Function
            public final Object apply(Object obj) {
                Activity aR;
                aR = bka.this.aR(obj);
                return aR;
            }
        }).subscribe((Consumer<? super R>) new Consumer() { // from class: def.-$$Lambda$bka$wijmhCd5iaTHETmIl3roXzCEMl8
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                bka.this.aj((Activity) obj);
            }
        });
        aX(this.cZW).subscribe(new Consumer() { // from class: def.-$$Lambda$bka$QqX-SCBPGzxrnI05YP3qItKQm58
            @Override // io.reactivex.functions.Consumer
            public final void accept(Object obj) {
                bka.this.aU(obj);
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

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a.b
    public void setCity(String str) {
        if (this.cZX != null) {
            this.cZX.setText(str);
        }
    }

    @Override // def.bke.b
    public void c(String str, String str2, String str3) {
        if (this.cZT != null) {
            this.cZT.setText(str);
        }
        if (this.cZU != null) {
            this.cZU.setText(str2);
        }
        if (this.cZV != null) {
            this.cZV.setText(str3);
        }
        avF();
    }

    @Override // def.bke.b
    public void a(String str, String str2, int i, int i2) {
        if (this.cZZ == null || this.cZW == null) {
            return;
        }
        this.cZY.setText(str);
        this.cZW.setText(str2);
        if (i == 0) {
            this.cZZ.setVisibility(4);
            return;
        }
        this.cZZ.setVisibility(0);
        this.cZZ.setImageResource(i);
        this.daa.setImageResource(i2);
    }

    private void avF() {
        int color;
        int i = Calendar.getInstance(Locale.getDefault()).get(11);
        if (8 <= i && i < 20) {
            this.cZS.setBackgroundResource(b.h.ui_weather_panel_day);
            color = getContext().getResources().getColor(b.f.dark);
        } else {
            this.cZS.setBackgroundResource(b.h.ui_weather_panel_night);
            color = getContext().getResources().getColor(b.f.weather_night_text);
        }
        this.cZT.setTextColor(color);
        this.cZU.setTextColor(color);
        this.cZV.setTextColor(color);
        this.cZW.setTextColor(color);
        this.cZX.setTextColor(color);
        this.cZY.setTextColor(color);
    }
}
