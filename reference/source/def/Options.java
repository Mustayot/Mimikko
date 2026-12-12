/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cdt
 * 原始类名 : Options
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cdt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.AbstractList;
import java.util.RandomAccess;

/* compiled from: Options.java */
/* loaded from: classes3.dex */
public final class Options extends AbstractList<cdi> implements RandomAccess {
    final cdi[] dYR;

    private cdt(cdi[] cdiVarArr) {
        this.dYR = cdiVarArr;
    }

    public static cdt a(cdi... cdiVarArr) {
        return new Options((cdi[]) cdiVarArr.clone());
    }

    @Override // java.util.AbstractList, java.util.List
    /* renamed from: sF, reason: merged with bridge method [inline-methods] */
    public cdi get(int i) {
        return this.dYR[i];
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public int size() {
        return this.dYR.length;
    }
}
