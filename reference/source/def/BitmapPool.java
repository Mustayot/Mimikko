/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ml
 * 原始类名 : BitmapPool
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/ml.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Bitmap;
import android.support.annotation.NonNull;

/* compiled from: BitmapPool.java */
/* loaded from: classes.dex */
public interface BitmapPool {
    void ac(float f);

    @NonNull
    Bitmap b(int i, int i2, Bitmap.Config config);

    void cg(int i);

    @NonNull
    Bitmap g(int i, int i2, Bitmap.Config config);

    long getMaxSize();

    void n(Bitmap bitmap);

    void vL();
}
