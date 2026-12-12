/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bew
 * 原始类名 : IThemePlugin
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bew.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ComponentName;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.support.annotation.IntRange;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import java.io.InputStream;

/* compiled from: IThemePlugin.java */
/* loaded from: classes3.dex */
public interface IThemePlugin {
    Bitmap a(@Nullable ComponentName componentName, @IntRange(from = 0, to = 30) int i);

    Bitmap a(@NonNull Bitmap bitmap, @Nullable ComponentName componentName);

    boolean a(@NonNull Context context, bfa bfaVar);

    boolean atl();

    Resources atm();

    Bitmap atn();

    InputStream ato();

    Bitmap f(@NonNull ComponentName componentName);

    Bitmap nG(int i);

    Bitmap nH(int i);

    void onDestroy();
}
