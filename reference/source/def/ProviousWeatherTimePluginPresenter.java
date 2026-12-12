/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bkh
 * 原始类名 : ProviousWeatherTimePluginPresenter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bkh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import com.mimikko.mimikkoui.weather_widget_feature.b;
import com.mimikko.mimikkoui.weather_widget_feature.beans.Weather;
import com.mimikko.mimikkoui.weather_widget_feature.beans.WeatherItem;
import def.ProviousWeatherTimePluginContract;

/* compiled from: ProviousWeatherTimePluginPresenter.java */
/* loaded from: classes3.dex */
public class ProviousWeatherTimePluginPresenter extends com.mimikko.mimikkoui.weather_widget_feature.plugins.base.d<bke.b> implements ProviousWeatherTimePluginContract.a {
    public static final String daQ = "℃";
    public static final String daR = "--";

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    protected void c(String str, String str2, String str3) {
        if (this.dar == 0 || ((bke.b) this.dar).getContext() == null) {
            return;
        }
        ((bke.b) this.dar).c(str, str2, ((bke.b) this.dar).getContext().getResources().getString(b.n.dateformat_date_week, str3));
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    protected void a(@Nullable WeatherItem weatherItem, @NonNull Weather weather) {
        if (this.dar == 0) {
            return;
        }
        String valueOf = String.valueOf(weather.getTemp());
        String weather2 = weather.getWeather();
        String str = valueOf + daQ;
        if (weatherItem == null) {
            ((bke.b) this.dar).a(weather2, str, 0, 0);
            return;
        }
        int b = b(((bke.b) this.dar).getContext(), weatherItem);
        int a = a(((bke.b) this.dar).getContext(), weatherItem);
        if (weatherItem.getId() == 100001 || weatherItem.getId() == 100000) {
            ((bke.b) this.dar).a(daR, ((bke.b) this.dar).getContext().getString(b.n.weather_info_not_found_hint), b, a);
        } else {
            ((bke.b) this.dar).a(weather2, str, b, a);
        }
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    protected int awa() {
        return ((bke.b) this.dar).avC() == 1 ? b.q.weather_launcher : b.q.weather_previous;
    }
}
