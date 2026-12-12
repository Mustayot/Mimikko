/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bry
 * 原始类名 : OffsetFetchGenerator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bry.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.requery.sql.Keyword;

/* compiled from: OffsetFetchGenerator.java */
/* loaded from: classes3.dex */
public class OffsetFetchGenerator extends LimitGenerator {
    /* JADX WARN: Can't rename method to resolve collision */
    @Override // def.brx, def.bru
    public void a(bsa bsaVar, io.requery.query.element.h hVar) {
        io.requery.sql.av aKX = bsaVar.aKX();
        Integer aII = hVar.aII();
        if (aII == null || aII.intValue() <= 0) {
            return;
        }
        a(aKX, aII, hVar.aIJ());
    }

    protected void a(io.requery.sql.av avVar, Integer num, Integer num2) {
        if (num2 == null) {
            if (num != null) {
                io.requery.sql.av cN = avVar.a(Keyword.FETCH, Keyword.FIRST).cN(num);
                Keyword[] keywordArr = new Keyword[1];
                keywordArr[0] = num.intValue() > 1 ? Keyword.ROWS : Keyword.ROW;
                cN.a(keywordArr).a(Keyword.ONLY);
                return;
            }
            return;
        }
        io.requery.sql.av cN2 = avVar.a(Keyword.OFFSET).cN(num2);
        Keyword[] keywordArr2 = new Keyword[1];
        keywordArr2[0] = num2.intValue() > 1 ? Keyword.ROWS : Keyword.ROW;
        io.requery.sql.av cN3 = cN2.a(keywordArr2).a(Keyword.FETCH, Keyword.NEXT).cN(num);
        Keyword[] keywordArr3 = new Keyword[1];
        keywordArr3[0] = num.intValue() > 1 ? Keyword.ROWS : Keyword.ROW;
        cN3.a(keywordArr3).a(Keyword.ONLY);
    }
}
