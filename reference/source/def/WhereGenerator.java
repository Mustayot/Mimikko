/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bsg
 * 原始类名 : WhereGenerator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bsg.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.requery.sql.Keyword;
import java.util.Iterator;

/* compiled from: WhereGenerator.java */
/* loaded from: classes3.dex */
class WhereGenerator implements Generator<io.requery.query.element.q> {
    bsg() {
    }

    @Override // def.bru
    public void a(bsa bsaVar, io.requery.query.element.q qVar) {
        io.requery.sql.av aKX = bsaVar.aKX();
        io.requery.query.element.b<?> aIS = qVar.aIS();
        if (aIS != null) {
            aKX.a(Keyword.WHERE);
            if (aIS.aIw()) {
                aKX.a(Keyword.NOT);
            }
            aKX.a(Keyword.EXISTS);
            aKX.aKK();
            bsaVar.a((io.requery.query.element.m<?>) aIS.aIv());
            aKX.aKL().aKM();
            return;
        }
        if (qVar.aIR() == null || qVar.aIR().size() <= 0) {
            return;
        }
        aKX.a(Keyword.WHERE);
        Iterator<io.requery.query.element.p<?>> it = qVar.aIR().iterator();
        while (it.hasNext()) {
            bsaVar.a((io.requery.query.element.i) it.next());
        }
    }
}
