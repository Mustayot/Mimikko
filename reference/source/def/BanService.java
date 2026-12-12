/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bal
 * 原始类名 : BanService
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bal.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.reactivex.Observable;
import java.util.List;
import retrofit2.http.Body;
import retrofit2.http.GET;
import retrofit2.http.Headers;
import retrofit2.http.POST;
import retrofit2.http.Query;

/* compiled from: BanService.java */
/* loaded from: classes3.dex */
public interface BanService {
    @Headers({"Cache-Control: public, max-age=1800"})
    @POST("client/ban/GetBangumiListByIds")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<com.mimikko.common.bean.a>>> aQ(@Body List<String> list);

    @Headers({"Cache-Control: public, max-age=1800", "token: none"})
    @GET("client/ban/getManyToday")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<com.mimikko.common.bean.a>>> acX();

    @Headers({"Cache-Control: public, max-age=1800", "token: none"})
    @GET("client/ban/GetBangumiHotKeywords")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<com.mimikko.common.bean.b>>> bz(@Query("startIndex") int i, @Query("count") int i2);

    @Headers({"Cache-Control: public, max-age=1800", "token: none"})
    @GET("client/ban/GetBangumisByFuzzyKey")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<com.mimikko.common.bean.a>>> f(@Query("key") String str, @Query("startIndex") int i, @Query("count") int i2);
}
