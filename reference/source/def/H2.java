/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bsj
 * 原始类名 : H2
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bsj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.requery.sql.Keyword;
import DoubleSupplier.requery.sql.av;
import java.util.Map;
import java.util.Set;

/* compiled from: H2.java */
/* loaded from: classes3.dex */
public class H2 extends Generic {
    private final io.requery.sql.b dKU = new DoubleSupplier.requery.sql.b();

    @Override // def.bsi, io.requery.sql.aq
    public io.requery.sql.aa aKE() {
        return this.dKU;
    }

    @Override // def.bsi, io.requery.sql.aq
    /* renamed from: aLc, reason: merged with bridge method [inline-methods] */
    public brx aKF() {
        return new LimitGenerator();
    }

    @Override // def.bsi, io.requery.sql.aq
    public bru<Map<io.requery.query.l<?>, Object>> aKG() {
        return new R();
    }

    /* compiled from: H2.java */
    private static class R implements Generator<Map<io.requery.query.l<?>, Object>> {
        private a() {
        }

        @Override // def.bru
        public void a(final bsa bsaVar, final Map<io.requery.query.l<?>, Object> map) {
            io.requery.sql.av aKX = bsaVar.aKX();
            io.requery.meta.r aGw = ((io.requery.meta.a) map.keySet().iterator().next()).aGw();
            Set aHe = aGw.aHe();
            if (aHe.isEmpty()) {
                aHe = aGw.getAttributes();
            }
            aKX.a(Keyword.MERGE).a(Keyword.INTO).I(map.keySet()).aKK().J(map.keySet()).aKL().aKM().a(Keyword.KEY).aKK().K(aHe).aKL().aKM().a(Keyword.SELECT).a(map.keySet(), new av.a<io.requery.query.l<?>>() { // from class: def.bsj.a.1
                @Override // io.requery.sql.av.a
                public /* bridge */ /* synthetic */ void a(io.requery.sql.av avVar, io.requery.query.l<?> lVar) {
                    a2(avVar, (io.requery.query.l) lVar);
                }

                /* renamed from: a, reason: avoid collision after fix types in other method */
                public void a2(io.requery.sql.av avVar, io.requery.query.l lVar) {
                    avVar.cM("?");
                    bsaVar.aKY().c(lVar, map.get(lVar));
                }
            }).aKM().a(Keyword.FROM).cM("DUAL");
        }
    }
}
