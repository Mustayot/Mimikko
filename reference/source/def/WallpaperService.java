/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bmi
 * 原始类名 : WallpaperService
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bmi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.mimikko.wallpaper.beans.Wallpaper;
import com.mimikko.wallpaper.beans.WallpaperCategory;
import com.mimikko.wallpaper.beans.WallpaperCollection;
import DoubleSupplier.reactivex.Observable;
import java.util.List;
import retrofit2.http.Body;
import retrofit2.http.GET;
import retrofit2.http.Headers;
import retrofit2.http.POST;
import retrofit2.http.Query;

/* compiled from: WallpaperService.java */
/* loaded from: classes3.dex */
public interface WallpaperService {
    @Headers({"Cache-Control: public, max-age=3600", "token: none"})
    @GET("client/wallpaperCategoryV2/GetWallpaperCategories")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<WallpaperCategory>>> a(@Query("order") int i, @Query("startIndex") int i2, @Query("count") int i3, @Query("IsSpecial") boolean z);

    @Headers({"Cache-Control: public, max-age=3600", "token: none"})
    @POST("client/wallpaperCollectionV2/GetWallpaperCollectionsByTags")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<WallpaperCollection>>> a(@Body List<String> list, @Query("order") int i, @Query("startIndex") int i2, @Query("count") int i3);

    @Headers({"Cache-Control: public, max-age=3600", "token: none"})
    @GET("client/wallpaperCollectionV2/GetHotKeywordsList")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<com.mimikko.common.bean.b>>> bz(@Query("startIndex") int i, @Query("count") int i2);

    @Headers({"Cache-Control: public, max-age=3600", "token: none"})
    @GET("client/wallpaperV2/GetWallpapersByCollectionId")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<Wallpaper>>> f(@Query("collectionId") String str, @Query("order") int i, @Query("startIndex") int i2, @Query("count") int i3);

    @Headers({"Cache-Control: public, max-age=3600", "token: none"})
    @GET("client/wallpaperV2/GetWallpapersByCategoryId")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<Wallpaper>>> g(@Query("categoryId") String str, @Query("order") int i, @Query("startIndex") int i2, @Query("count") int i3);

    @Headers({"Cache-Control: public, max-age=3600", "token: none"})
    @GET("client/wallpaperCollectionV2/GetWallpaperCollectionsByCategoryId")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<WallpaperCollection>>> h(@Query("categoryId") String str, @Query("order") int i, @Query("startIndex") int i2, @Query("count") int i3);

    @Headers({"Cache-Control: public, max-age=3600", "token: none"})
    @GET("client/wallpaperCategoryV2/GetAllWallpaperCategories")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<WallpaperCategory>>> t(@Query("order") int i, @Query("startIndex") int i2, @Query("count") int i3, @Query("collectionCount") int i4);

    @Headers({"Cache-Control: public, max-age=3600", "token: none"})
    @GET("client/wallpaperCollectionV2/GetAllWallpaperCollections")
    Observable<com.mimikko.common.bean.d<com.mimikko.common.bean.f<WallpaperCollection>>> w(@Query("order") int i, @Query("startIndex") int i2, @Query("count") int i3);
}
