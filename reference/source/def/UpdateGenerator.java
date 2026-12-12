/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bse
 * 原始类名 : UpdateGenerator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bse.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.requery.query.Operator;
import DoubleSupplier.requery.sql.Keyword;
import java.util.Map;

/* compiled from: UpdateGenerator.java */
/* loaded from: classes3.dex */
class UpdateGenerator implements Generator<Map<io.requery.query.l<?>, Object>> {
    bse() {
    }

    @Override // def.bru
    public void a(bsa bsaVar, Map<io.requery.query.l<?>, Object> map) {
        io.requery.sql.av aKX = bsaVar.aKX();
        int i = 0;
        aKX.a(Keyword.UPDATE);
        bsaVar.aLa();
        aKX.a(Keyword.SET);
        for (Map.Entry<io.requery.query.l<?>, Object> entry : map.entrySet()) {
            if (i > 0) {
                aKX.cM(",");
            }
            bsaVar.P(entry.getKey());
            bsaVar.a(Operator.EQUAL);
            bsaVar.d(entry.getKey(), entry.getValue());
            i++;
        }
    }
}
