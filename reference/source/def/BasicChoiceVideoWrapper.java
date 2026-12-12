/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bbm
 * 原始类名 : BasicChoiceVideoWrapper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bbm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.IntRange;
import android.support.annotation.NonNull;
import def.BasicChoiceVideoWrapper;

/* compiled from: BasicChoiceVideoWrapper.java */
/* loaded from: classes3.dex */
public abstract class BasicChoiceVideoWrapper<Returner extends BasicChoiceVideoWrapper, Result, Cancel, Checked> extends BasicChoiceWrapper<Returner, Result, Cancel, Checked> {

    @IntRange(from = 0, to = 1)
    int cEf;

    @IntRange(from = 1, to = bzw.MAX_VALUE)
    long cEg;

    @IntRange(from = 1, to = bzw.MAX_VALUE)
    long cEh;

    bbm(@NonNull Object obj) {
        super(obj);
        this.cEf = 1;
        this.cEg = bzw.MAX_VALUE;
        this.cEh = bzw.MAX_VALUE;
    }

    public Returner mB(@IntRange(from = 0, to = 1) int i) {
        this.cEf = i;
        return this;
    }

    public Returner cu(@IntRange(from = 1, to = Long.MAX_VALUE) long j) {
        this.cEg = j;
        return this;
    }

    public Returner cv(@IntRange(from = 1, to = Long.MAX_VALUE) long j) {
        this.cEh = j;
        return this;
    }
}
