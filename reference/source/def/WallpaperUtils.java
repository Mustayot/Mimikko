/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bhw
 * 原始类名 : WallpaperUtils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bhw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.WallpaperManager;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;

/* compiled from: WallpaperUtils.java */
/* loaded from: classes3.dex */
public final class WallpaperUtils {
    private static final String TAG = "WallpaperUtils";

    public static Drawable gv(Context context) {
        Drawable drawable;
        Exception e;
        WallpaperManager wallpaperManager = WallpaperManager.getInstance(context.getApplicationContext());
        Drawable drawable2 = null;
        try {
        } catch (Exception e2) {
            drawable = null;
            e = e2;
        }
        if (wallpaperManager.getWallpaperInfo() != null) {
            bgl.d(TAG, "getCurrentWallpaper live wallpaper");
            return null;
        }
        drawable = wallpaperManager.getDrawable();
        try {
        } catch (Exception e3) {
            e = e3;
        }
        if (drawable == null) {
            bgl.e(TAG, "getCurrentWallpaper is null");
        } else if ((drawable instanceof BitmapDrawable) && E(drawable) == null) {
            bgl.e(TAG, "getCurrentWallpaper is isRecycled, retry get wallpaper...");
            wallpaperManager.forgetLoadedWallpaper();
            Drawable drawable3 = wallpaperManager.getDrawable();
            try {
                if (E(drawable3) == null) {
                    bgl.e(TAG, "getCurrentWallpaper is isRecycled, retry get wallpaper...still is null!");
                } else {
                    drawable2 = drawable3;
                }
            } catch (Exception e4) {
                e = e4;
                drawable = drawable3;
                bgl.e(TAG, "getCurrentWallpaper has exception", e);
                drawable2 = drawable;
                wallpaperManager.forgetLoadedWallpaper();
                return drawable2;
            }
            wallpaperManager.forgetLoadedWallpaper();
            return drawable2;
        }
        drawable2 = drawable;
        wallpaperManager.forgetLoadedWallpaper();
        return drawable2;
    }

    public static Bitmap E(Drawable drawable) {
        Bitmap bitmap;
        if (drawable == null || !(drawable instanceof BitmapDrawable) || (bitmap = ((BitmapDrawable) drawable).getBitmap()) == null || bitmap.isRecycled()) {
            return null;
        }
        return bitmap;
    }
}
