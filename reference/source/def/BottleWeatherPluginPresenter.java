/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bkg
 * 原始类名 : BottleWeatherPluginPresenter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bkg.smali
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
import def.BottleWeatherPluginContract;

/* compiled from: BottleWeatherPluginPresenter.java */
/* loaded from: classes3.dex */
public class BottleWeatherPluginPresenter extends com.mimikko.mimikkoui.weather_widget_feature.plugins.base.d<bkd.b> implements BottleWeatherPluginContract.a {
    public static final String daQ = "°";

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    protected void c(String str, String str2, String str3) {
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    protected void a(@Nullable WeatherItem weatherItem, @NonNull Weather weather) {
        if (this.dar == 0) {
            return;
        }
        String valueOf = String.valueOf(weather.getTemp());
        String valueOf2 = String.valueOf(weather.getWeather());
        String str = valueOf + daQ;
        if (weatherItem == null) {
            return;
        }
        int b = b(((bkd.b) this.dar).getContext(), weatherItem);
        int a = a(((bkd.b) this.dar).getContext(), weatherItem);
        int emojiIcon = weatherItem.getEmojiIcon();
        if (weatherItem.getId() == 100001 || weatherItem.getId() == 100000) {
            if (((bkd.b) this.dar).avC() == 2) {
                valueOf2 = weatherItem.getId() == 100001 ? "无网络" : "异常";
            } else {
                str = weatherItem.getId() == 100001 ? "无网络" : "异常";
            }
        }
        ((bkd.b) this.dar).a(weatherItem.getId(), valueOf2, str, b, emojiIcon, a);
    }

    @Override // com.mimikko.mimikkoui.weather_widget_feature.plugins.base.AbsWeatherPluginPresenter
    protected int awa() {
        return b.q.weather_bottle;
    }
}
