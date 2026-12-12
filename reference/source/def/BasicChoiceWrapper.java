/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bbn
 * 原始类名 : BasicChoiceWrapper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bbn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.IntRange;
import android.support.annotation.NonNull;
import def.BasicChoiceWrapper;

/* compiled from: BasicChoiceWrapper.java */
/* loaded from: classes3.dex */
public abstract class BasicChoiceWrapper<Returner extends BasicChoiceWrapper, Result, Cancel, Checked> extends BasicAlbumWrapper<Returner, Result, Cancel, Checked> {
    boolean cEi;
    com.mimikko.mimikkoui.photo_process.album.e<Long> cEj;
    com.mimikko.mimikkoui.photo_process.album.e<String> cEk;
    boolean cEl;

    @IntRange(from = 1, to = 4)
    int qZ;

    bbn(@NonNull Object obj) {
        super(obj);
        this.cEi = true;
        this.qZ = 2;
        this.cEl = true;
    }

    public Returner ep(boolean z) {
        this.cEi = z;
        return this;
    }

    public Returner mC(@IntRange(from = 1, to = 4) int i) {
        this.qZ = i;
        return this;
    }

    public Returner c(com.mimikko.mimikkoui.photo_process.album.e<Long> eVar) {
        this.cEj = eVar;
        return this;
    }

    public Returner d(com.mimikko.mimikkoui.photo_process.album.e<String> eVar) {
        this.cEk = eVar;
        return this;
    }

    public Returner aO(Checked checked) {
        this.cEd = checked;
        return this;
    }

    public Returner eq(boolean z) {
        this.cEl = z;
        return this;
    }
}
