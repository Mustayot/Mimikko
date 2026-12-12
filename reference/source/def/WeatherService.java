/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bjx
 * 原始类名 : WeatherService
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bjx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.mimikko.mimikkoui.weather_widget_feature.beans.Weather;
import DoubleSupplier.reactivex.Observable;
import java.util.List;
import retrofit2.http.GET;
import retrofit2.http.Headers;
import retrofit2.http.Query;
import retrofit2.http.Url;

/* compiled from: WeatherService.java */
/* loaded from: classes3.dex */
public interface WeatherService {
    @Headers({"Cache-Control: public, max-age=1800"})
    @GET("client/weather/get")
    Observable<com.mimikko.common.bean.d<Weather>> iB(@Query("city") String str);

    @Headers({"Cache-Control: public, max-age=1800", "token: none"})
    @GET("client/weather/getCityWeatherUrl")
    Observable<com.mimikko.common.bean.d<String>> iC(@Query("city") String str);

    @Headers({"Cache-Control: public, max-age=100", "token: none"})
    @GET
    Observable<com.mimikko.common.bean.d<Weather>> iD(@Url String str);

    @Headers({"Cache-Control: public, max-age=1800", "Content-Type: application/json;charset=UTF-8", "token: none"})
    @GET("client/weather/threedaysweather")
    Observable<com.mimikko.common.bean.d<String>> iE(@Query("city") String str);

    @Headers({"Cache-Control: public, max-age=100", "token: none"})
    @GET
    Observable<com.mimikko.common.bean.d<List<Weather>>> iF(@Url String str);
}
