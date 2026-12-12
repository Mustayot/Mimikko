/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.brz
 * 原始类名 : OrderByGenerator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/brz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.requery.query.ExpressionType;
import DoubleSupplier.requery.query.Order;
import DoubleSupplier.requery.query.OrderingExpression;
import DoubleSupplier.requery.sql.Keyword;
import java.util.Set;

/* compiled from: OrderByGenerator.java */
/* loaded from: classes3.dex */
public class OrderByGenerator implements Generator<io.requery.query.element.j> {
    @Override // def.bru
    public void a(bsa bsaVar, io.requery.query.element.j jVar) {
        Set<io.requery.query.l<?>> aIK = jVar.aIK();
        if (aIK == null || aIK.size() <= 0) {
            return;
        }
        io.requery.sql.av aKX = bsaVar.aKX();
        aKX.a(Keyword.ORDER, Keyword.BY);
        int size = aIK.size();
        int i = 0;
        for (io.requery.query.l<?> lVar : aIK) {
            if (lVar.aGY() == ExpressionType.ORDERING) {
                OrderingExpression orderingExpression = (OrderingExpression) lVar;
                bsaVar.P(orderingExpression.aHa());
                Keyword[] keywordArr = new Keyword[1];
                keywordArr[0] = orderingExpression.aIk() == Order.ASC ? Keyword.ASC : Keyword.DESC;
                aKX.a(keywordArr);
                if (orderingExpression.aIl() != null) {
                    aKX.a(Keyword.NULLS);
                    switch (orderingExpression.aIl()) {
                        case FIRST:
                            aKX.a(Keyword.FIRST);
                            break;
                        case LAST:
                            aKX.a(Keyword.LAST);
                            break;
                    }
                }
            } else {
                bsaVar.P(lVar);
            }
            if (i < size - 1) {
                aKX.cM(",");
            }
            i++;
        }
    }
}
