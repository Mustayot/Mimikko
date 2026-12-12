/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axa
 * 原始类名 : HelpService
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axa.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.mimikko.mimikkoui.feature_launcher_settings.beans.HelpModel;
import com.mimikko.mimikkoui.feature_launcher_settings.beans.HelpTypeModel;
import DoubleSupplier.reactivex.Observable;
import retrofit2.http.GET;
import retrofit2.http.Headers;
import retrofit2.http.Query;

/* compiled from: HelpService.java */
/* loaded from: classes3.dex */
public interface HelpService {
    @Headers({"Content-Type: application/json", "Accept: application/json", "Cache-Control: public, max-age=600", "token: none"})
    @GET("client/HelpEntry/GetIntroduction")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.c<HelpModel>>> aec();

    @Headers({"Content-Type: application/json", "Accept: application/json", "Cache-Control: public, max-age=600", "token: none"})
    @GET("client/HelpEntry/GetHelpEntryTypeIsCommon")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<HelpTypeModel>>> bj(@Query("startIndex") int i, @Query("count") int i2);

    @Headers({"Content-Type: application/json", "Accept: application/json", "Cache-Control: public, max-age=600", "token: none"})
    @GET("client/HelpEntry/GetHelpEntryIsCommon")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<HelpModel>>> bk(@Query("startIndex") int i, @Query("count") int i2);

    @Headers({"Content-Type: application/json", "Accept: application/json", "Cache-Control: public, max-age=600", "token: none"})
    @GET("client/HelpEntry/GetHelpEntriesByTypeId")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<HelpModel>>> e(@Query("helpEntryTypeId") String str, @Query("startIndex") int i, @Query("count") int i2);
}
