/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bsb
 * 原始类名 : SelectGenerator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bsb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.requery.sql.Keyword;
import DoubleSupplier.requery.sql.av;
import java.util.Set;

/* compiled from: SelectGenerator.java */
/* loaded from: classes3.dex */
class SelectGenerator implements Generator<io.requery.query.element.n> {
    bsb() {
    }

    @Override // def.bru
    public void a(final bsa bsaVar, io.requery.query.element.n nVar) {
        io.requery.sql.av aKX = bsaVar.aKX();
        aKX.a(Keyword.SELECT);
        if (nVar.aIP()) {
            aKX.a(Keyword.DISTINCT);
        }
        Set<? extends DoubleSupplier.requery.query.l<?>> aIO = nVar.aIO();
        if (aIO == null || aIO.isEmpty()) {
            aKX.cM(ckn.ANY_MARKER);
        } else {
            aKX.a(aIO, new av.a<io.requery.query.l<?>>() { // from class: def.bsb.1
                @Override // io.requery.sql.av.a
                public void a(io.requery.sql.av avVar, io.requery.query.l<?> lVar) {
                    bsaVar.Q(lVar);
                }
            });
        }
        aKX.a(Keyword.FROM);
        bsaVar.aLa();
    }
}
