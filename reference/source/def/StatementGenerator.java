/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bsd
 * 原始类名 : StatementGenerator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bsd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.requery.sql.Keyword;
import java.util.Map;

/* compiled from: StatementGenerator.java */
/* loaded from: classes3.dex */
public final class StatementGenerator implements Generator<io.requery.query.element.k<?>> {
    private bru<Map<io.requery.query.l<?>, Object>> dKG;
    private bru<io.requery.query.element.j> dKJ;
    private bru<io.requery.query.element.h> dKK;
    private bru<io.requery.query.element.n> dKD = new SelectGenerator();
    private bru<io.requery.query.element.k<?>> dKE = new InsertGenerator();
    private bru<Map<io.requery.query.l<?>, Object>> dKF = new UpdateGenerator();
    private bru<io.requery.query.element.q> dKH = new WhereGenerator();
    private bru<io.requery.query.element.d> dKI = new GroupByGenerator();
    private bru<io.requery.query.element.o> dKL = new SetOperatorGenerator();

    public bsd(io.requery.sql.aq aqVar) {
        this.dKG = aqVar.aKG();
        this.dKJ = aqVar.aKH();
        this.dKK = aqVar.aKF();
    }

    @Override // def.bru
    public void a(bsa bsaVar, io.requery.query.element.k<?> kVar) {
        io.requery.sql.av aKX = bsaVar.aKX();
        switch (kVar.aIL()) {
            case SELECT:
                this.dKD.a(bsaVar, kVar);
                break;
            case INSERT:
                this.dKE.a(bsaVar, kVar);
                break;
            case UPDATE:
                this.dKF.a(bsaVar, v(kVar.aIQ()));
                break;
            case UPSERT:
                this.dKG.a(bsaVar, v(kVar.aIQ()));
                break;
            case DELETE:
                aKX.a(Keyword.DELETE, Keyword.FROM);
                bsaVar.aLa();
                break;
            case TRUNCATE:
                aKX.a(Keyword.TRUNCATE);
                bsaVar.aLa();
                break;
        }
        this.dKH.a(bsaVar, kVar);
        this.dKI.a(bsaVar, kVar);
        this.dKJ.a(bsaVar, kVar);
        this.dKK.a(bsaVar, kVar);
        this.dKL.a(bsaVar, kVar);
    }

    private static Map<io.requery.query.l<?>, Object> v(Map<io.requery.query.l<?>, Object> map) {
        if (map == null || map.isEmpty()) {
            throw new IllegalStateException("Cannot generate update statement with an empty set of values");
        }
        return map;
    }
}
