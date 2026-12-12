/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.brv
 * 原始类名 : GroupByGenerator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/brv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.requery.sql.Keyword;
import DoubleSupplier.requery.sql.av;
import java.util.Iterator;
import java.util.Set;

/* compiled from: GroupByGenerator.java */
/* loaded from: classes3.dex */
class GroupByGenerator implements Generator<io.requery.query.element.d> {
    brv() {
    }

    @Override // def.bru
    public void a(final bsa bsaVar, io.requery.query.element.d dVar) {
        io.requery.sql.av aKX = bsaVar.aKX();
        Set<io.requery.query.l<?>> aIx = dVar.aIx();
        if (aIx == null || aIx.size() <= 0) {
            return;
        }
        aKX.a(Keyword.GROUP, Keyword.BY);
        aKX.a(aIx, new av.a<io.requery.query.l<?>>() { // from class: def.brv.1
            @Override // io.requery.sql.av.a
            public void a(io.requery.sql.av avVar, io.requery.query.l<?> lVar) {
                bsaVar.P(lVar);
            }
        });
        if (dVar.aIy() != null) {
            aKX.a(Keyword.HAVING);
            Iterator<io.requery.query.element.e<?>> it = dVar.aIy().iterator();
            while (it.hasNext()) {
                bsaVar.a((io.requery.query.element.i) it.next());
            }
        }
    }
}
