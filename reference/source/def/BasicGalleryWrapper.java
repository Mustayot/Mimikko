/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bbo
 * 原始类名 : BasicGalleryWrapper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bbo.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.IntRange;
import def.BasicGalleryWrapper;
import java.util.ArrayList;

/* compiled from: BasicGalleryWrapper.java */
/* loaded from: classes3.dex */
public abstract class BasicGalleryWrapper<Returner extends BasicGalleryWrapper, Result, Cancel, Checked> extends BasicAlbumWrapper<Returner, ArrayList<Result>, Cancel, ArrayList<Checked>> {
    boolean cEm;

    @IntRange(from = 0, to = 255)
    int cEn;

    @IntRange(from = 1, to = 2147483647L)
    int mCurrentPosition;

    public bbo(Object obj) {
        super(obj);
        this.mCurrentPosition = 0;
        this.cEm = true;
        this.cEn = 80;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final Returner v(ArrayList<Checked> arrayList) {
        this.cEc = arrayList;
        return this;
    }

    public Returner mD(@IntRange(from = 1, to = 2147483647L) int i) {
        this.mCurrentPosition = i;
        return this;
    }

    public Returner er(boolean z) {
        this.cEm = z;
        return this;
    }

    public Returner mE(@IntRange(from = 0, to = 255) int i) {
        this.cEn = i;
        return this;
    }
}
