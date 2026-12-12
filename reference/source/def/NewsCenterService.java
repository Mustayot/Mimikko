/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axy
 * 原始类名 : NewsCenterService
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.mimikko.mimikkoui.information_feature.beans.DailySuggestionModel;
import com.mimikko.mimikkoui.information_feature.beans.NewsModel;
import com.mimikko.mimikkoui.information_feature.beans.TabModel;
import DoubleSupplier.reactivex.Observable;
import java.util.List;
import retrofit2.http.GET;
import retrofit2.http.Headers;
import retrofit2.http.Query;

/* compiled from: NewsCenterService.java */
/* loaded from: classes3.dex */
public interface NewsCenterService {
    @Headers({"Cache-Control: public, max-age=600", "token: none"})
    @GET("client/News/GetNewsByDate")
    Observable<com.mimikko.common.bean.d<NewsModel>> a(@Query("newsType") String str, @Query("startIndex") int i, @Query("count") int i2, @Query("isChoiceness") boolean z);

    @Headers({"Cache-Control: public, max-age=600", "token: none"})
    @GET("client/News/GetLastedDayRecommend")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.c<DailySuggestionModel>>> ahN();

    @Headers({"Cache-Control: public, max-age=600", "token: none"})
    @GET("booklet/daily_buzz/articles/latest")
    Observable<com.mimikko.common.bean.d<List<com.mimikko.mimikkoui.information_feature.function.dailyshare.a>>> ahO();

    @Headers({"Cache-Control: public, max-age=86400", "token: none"})
    @GET("client/News/GetNewsTypes")
    Observable<com.mimikko.common.bean.d<TabModel>> bo(@Query("startIndex") int i, @Query("count") int i2);

    @Headers({"Cache-Control: public, max-age=600", "token: none"})
    @GET("client/News/GetDayRecommends")
    Observable<com.mimikko.common.bean.d<com.mimikko.mimikkoui.information_feature.function.amway.a>> bp(@Query("startIndex") int i, @Query("count") int i2);

    @Headers({"Cache-Control: public, max-age=600", "token: none"})
    @GET("client/News/GetNewsByFuzzyKey")
    Observable<com.mimikko.common.bean.d<NewsModel>> c(@Query("key") String str, @Query("fuzzy") int i, @Query("startIndex") int i2, @Query("count") int i3);
}
