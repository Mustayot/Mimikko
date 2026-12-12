/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bie
 * 原始类名 : IImageLoader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bie.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.support.annotation.DrawableRes;
import android.widget.ImageView;

/* compiled from: IImageLoader.java */
/* loaded from: classes3.dex */
public interface IImageLoader {
    void a(Context context, String str, ImageView imageView);

    void a(Context context, String str, ImageView imageView, int i);

    void a(Context context, String str, ImageView imageView, int i, int i2);

    Drawable ae(Context context, String str);

    Bitmap af(Context context, String str);

    void b(Context context, String str, ImageView imageView);

    void b(Context context, String str, ImageView imageView, int i, int i2);

    void c(Context context, String str, ImageView imageView);

    void c(Context context, String str, ImageView imageView, @DrawableRes int i, @DrawableRes int i2);

    void d(Context context, String str, ImageView imageView);

    void gw(Context context);

    void gx(Context context);

    void gy(Context context);
}
