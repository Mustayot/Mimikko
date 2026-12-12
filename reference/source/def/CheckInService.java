/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.awc
 * 原始类名 : CheckInService
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/awc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.mimikko.common.bean.ShareInfo;
import com.mimikko.mimikkoui.feature_checkin.beans.GamesInformation;
import com.mimikko.mimikkoui.feature_checkin.beans.ReSignTimes;
import com.mimikko.mimikkoui.feature_checkin.beans.ServantSignStatus;
import com.mimikko.mimikkoui.feature_checkin.beans.SignInformation;
import com.mimikko.mimikkoui.feature_checkin.beans.SignRecordWrapper;
import com.mimikko.mimikkoui.feature_checkin.beans.WeekSignStatus;
import DoubleSupplier.reactivex.Observable;
import java.util.List;
import retrofit2.http.Body;
import retrofit2.http.Field;
import retrofit2.http.FormUrlEncoded;
import retrofit2.http.GET;
import retrofit2.http.Headers;
import retrofit2.http.POST;
import retrofit2.http.Path;
import retrofit2.http.Query;

/* compiled from: CheckInService.java */
/* loaded from: classes3.dex */
public interface CheckInService {
    @Headers({"Cache-Control: no-cache"})
    @POST("client/love/resign")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<WeekSignStatus>>> a(@Body okhttp3.ac acVar, @Query("servantId") String str);

    @Headers({"Cache-Control: no-cache"})
    @GET("client/RewardRuleInfo/SignAndSignInformationV3")
    Observable<com.mimikko.common.bean.d<SignInformation>> acS();

    @Headers({"Cache-Control: no-cache"})
    @GET("client/love/getcanresigntimes")
    Observable<com.mimikko.common.bean.d<ReSignTimes>> acT();

    @Headers({"Cache-Control: no-cache"})
    @GET("client/love/getsignoperation")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<WeekSignStatus>>> acU();

    @Headers({"Cache-Control: no-cache"})
    @GET("client/RewardRuleInfo/GetSignInformation")
    Observable<com.mimikko.common.bean.d<SignInformation>> acV();

    @Headers({"Cache-Control: no-cache"})
    @GET("client/love/GetSharingInfomation")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.c<ShareInfo>>> acW();

    @Headers({"Cache-Control: public, max-age=1800", "token: none"})
    @GET("client/ban/getManyToday")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<com.mimikko.common.bean.a>>> acX();

    @Headers({"Cache-Control: public, max-age=1800", "token: none"})
    @GET("client/Game/GetGamesByMonth")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<GamesInformation>>> d(@Query("date") String str, @Query("startIndex") int i, @Query("count") int i2);

    @Headers({"Cache-Control: no-cache"})
    @POST("client/love/resign")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<WeekSignStatus>>> e(@Body List<String> list, @Query("servantId") String str);

    @FormUrlEncoded
    @Headers({"Cache-Control: no-cache"})
    @POST("client/love/share")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.c<Integer>>> fA(@Field("servantId") String str);

    @Headers({"Cache-Control: no-cache"})
    @GET("client/user/GetUserSignedInformation")
    Observable<com.mimikko.common.bean.d<ServantSignStatus>> fx(@Query("servantId") String str);

    @Headers({"Cache-Control: no-cache"})
    @GET("client/RewardRuleInfo/SignAndSignInformationV2/{userName}")
    Observable<com.mimikko.common.bean.d<SignInformation>> fy(@Path("userName") String str);

    @FormUrlEncoded
    @Headers({"Cache-Control: no-cache"})
    @POST("client/RewardRuleInfo/SignAndSignInformationV2")
    Observable<com.mimikko.common.bean.d<SignInformation>> fz(@Field("servantId") String str);

    @Headers({"Cache-Control: no-cache"})
    @GET("client/dailysignin/log/{days}/{startTime}")
    Observable<com.mimikko.common.bean.d<SignRecordWrapper>> k(@Path("startTime") long j, @Path("days") int i);
}
