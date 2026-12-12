/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.beu
 * 原始类名 : ITheme
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/beu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ComponentName;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import java.util.Set;

/* compiled from: ITheme.java */
/* loaded from: classes3.dex */
public interface ITheme {
    Bitmap D(@NonNull Context context, int i);

    void E(@NonNull Context context, int i);

    Bitmap a(@NonNull Context context, @Nullable ComponentName componentName, Bitmap bitmap, int i, int i2);

    Bitmap a(@NonNull Context context, @Nullable ComponentName componentName, Drawable drawable, int i, int i2);

    Bitmap a(@NonNull Context context, @NonNull bet betVar, int i, int i2, int i3);

    boolean b(@NonNull Context context, @NonNull bfa bfaVar);

    Bitmap fL(@NonNull Context context);

    Bitmap fM(@NonNull Context context);

    @Nullable
    Set<String> fN(@NonNull Context context);
}
