/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.lk
 * 原始类名 : GifHeader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/lk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.ColorInt;
import java.util.ArrayList;
import java.util.List;

/* compiled from: GifHeader.java */
/* loaded from: classes3.dex */
public class GifHeader {
    public static final int awu = 0;
    public static final int awv = -1;
    boolean awA;
    int awB;
    int awC;
    int awD;
    lj awy;

    @ColorInt
    int bgColor;
    int height;
    int width;

    @ColorInt
    int[] aww = null;
    int status = 0;
    int awx = 0;
    final List<lj> awz = new ArrayList();
    int awE = -1;

    public int getHeight() {
        return this.height;
    }

    public int getWidth() {
        return this.width;
    }

    public int wF() {
        return this.awx;
    }

    public int getStatus() {
        return this.status;
    }
}
