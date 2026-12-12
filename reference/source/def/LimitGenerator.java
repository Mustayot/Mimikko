/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.brx
 * 原始类名 : LimitGenerator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/brx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.requery.sql.Keyword;

/* compiled from: LimitGenerator.java */
/* loaded from: classes3.dex */
public class LimitGenerator implements Generator<io.requery.query.element.h> {
    @Override // def.bru
    public void a(bsa bsaVar, io.requery.query.element.h hVar) {
        io.requery.sql.av aKX = bsaVar.aKX();
        Integer aII = hVar.aII();
        if (aII == null || aII.intValue() <= 0) {
            return;
        }
        Integer aIJ = hVar.aIJ();
        aKX.a(Keyword.LIMIT).cN(aII);
        if (aIJ != null) {
            aKX.a(Keyword.OFFSET).cN(aIJ);
        }
    }
}
