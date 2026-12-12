/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.mm
 * 原始类名 : BitmapPoolAdapter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/mm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Bitmap;
import android.support.annotation.NonNull;

/* compiled from: BitmapPoolAdapter.java */
/* loaded from: classes.dex */
public class BitmapPoolAdapter implements BitmapPool {
    @Override // def.ml
    public void ac(float f) {
    }

    @Override // def.ml
    public void cg(int i) {
    }

    @Override // def.ml
    public long getMaxSize() {
        return 0L;
    }

    @Override // def.ml
    public void vL() {
    }

    @Override // def.ml
    public void n(Bitmap bitmap) {
        bitmap.recycle();
    }

    @Override // def.ml
    @NonNull
    public Bitmap b(int i, int i2, Bitmap.Config config) {
        return Bitmap.createBitmap(i, i2, config);
    }

    @Override // def.ml
    @NonNull
    public Bitmap g(int i, int i2, Bitmap.Config config) {
        return b(i, i2, config);
    }
}
