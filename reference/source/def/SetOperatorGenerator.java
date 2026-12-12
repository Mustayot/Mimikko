/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bsc
 * 原始类名 : SetOperatorGenerator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bsc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.requery.sql.Keyword;

/* compiled from: SetOperatorGenerator.java */
/* loaded from: classes3.dex */
class SetOperatorGenerator implements Generator<io.requery.query.element.o> {
    bsc() {
    }

    @Override // def.bru
    public void a(bsa bsaVar, io.requery.query.element.o oVar) {
        if (oVar.aIV() != null) {
            io.requery.sql.av aKX = bsaVar.aKX();
            switch (oVar.aIU()) {
                case UNION:
                    aKX.a(Keyword.UNION);
                    break;
                case UNION_ALL:
                    aKX.a(Keyword.UNION, Keyword.ALL);
                    break;
                case INTERSECT:
                    aKX.a(Keyword.INTERSECT);
                    break;
                case EXCEPT:
                    aKX.a(Keyword.EXCEPT);
                    break;
            }
            bsaVar.a(oVar.aIV());
        }
    }
}
