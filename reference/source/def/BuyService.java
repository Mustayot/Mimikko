/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axr
 * 原始类名 : BuyService
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.reactivex.Observable;
import retrofit2.http.GET;
import retrofit2.http.Headers;
import retrofit2.http.Query;

/* compiled from: BuyService.java */
/* loaded from: classes3.dex */
public interface BuyService {
    @Headers({"Cache-Control: public, no-cache"})
    @GET("client/Commodity/BuyVip")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.c<com.google.gson.n>>> a(@Query("vipPriceId") String str, @Query("channel") int i, @Query("type") int i2, @Query("num") int i3);

    @Headers({"Cache-Control: public, no-cache"})
    @GET("client/Commodity/BuyCommodity")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.c<com.google.gson.n>>> b(@Query("commodityId") String str, @Query("channel") int i, @Query("type") int i2, @Query("num") int i3);
}
