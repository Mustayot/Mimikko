/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bsf
 * 原始类名 : UpsertMergeGenerator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bsf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.requery.query.ExpressionType;
import DoubleSupplier.requery.sql.Keyword;
import DoubleSupplier.requery.sql.av;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.Set;

/* compiled from: UpsertMergeGenerator.java */
/* loaded from: classes3.dex */
public class UpsertMergeGenerator implements Generator<Map<io.requery.query.l<?>, Object>> {
    protected final String dFL = "val";

    @Override // def.bru
    public void a(bsa bsaVar, Map<io.requery.query.l<?>, Object> map) {
        io.requery.meta.r rVar;
        io.requery.sql.av aKX = bsaVar.aKX();
        Iterator<io.requery.query.l<?>> it = map.keySet().iterator();
        while (true) {
            if (!it.hasNext()) {
                rVar = null;
                break;
            }
            io.requery.query.l<?> next = it.next();
            if (next.aGY() == ExpressionType.ATTRIBUTE) {
                rVar = ((io.requery.meta.a) next).aGw();
                break;
            }
        }
        if (rVar == null) {
            throw new IllegalStateException();
        }
        aKX.a(Keyword.MERGE).a(Keyword.INTO).cL(rVar.getName()).a(Keyword.USING);
        b(bsaVar, map);
        aKX.a(Keyword.ON).aKK();
        Set<io.requery.meta.a> aHe = rVar.aHe();
        if (aHe.isEmpty()) {
            aHe = rVar.getAttributes();
        }
        int i = 0;
        for (io.requery.meta.a aVar : aHe) {
            if (i > 0) {
                aKX.a(Keyword.AND);
            }
            aKX.a(rVar.getName(), aVar);
            aKX.cM(" = ");
            aKX.a("val", aVar);
            i++;
        }
        aKX.aKL().aKM();
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        for (io.requery.query.l<?> lVar : map.keySet()) {
            if (lVar.aGY() == ExpressionType.ATTRIBUTE) {
                io.requery.meta.a aVar2 = (io.requery.meta.a) lVar;
                if (!aVar2.aGS()) {
                    linkedHashSet.add(aVar2);
                }
            }
        }
        aKX.a(Keyword.WHEN, Keyword.MATCHED, Keyword.THEN, Keyword.UPDATE, Keyword.SET).a(linkedHashSet, new av.a<io.requery.meta.a<?, ?>>() { // from class: def.bsf.1
            @Override // io.requery.sql.av.a
            /* renamed from: b, reason: merged with bridge method [inline-methods] */
            public void a(io.requery.sql.av avVar, io.requery.meta.a<?, ?> aVar3) {
                avVar.r(aVar3);
                avVar.cM(" = val." + aVar3.getName());
            }
        }).aKM();
        aKX.a(Keyword.WHEN, Keyword.NOT, Keyword.MATCHED, Keyword.THEN, Keyword.INSERT).aKK().J(map.keySet()).aKL().aKM().a(Keyword.VALUES).aKK().a(map.keySet(), new av.a<io.requery.query.l<?>>() { // from class: def.bsf.2
            @Override // io.requery.sql.av.a
            public void a(io.requery.sql.av avVar, io.requery.query.l<?> lVar2) {
                avVar.a("val", (io.requery.meta.a) lVar2);
            }
        }).aKL();
    }

    protected void b(final bsa bsaVar, final Map<io.requery.query.l<?>, Object> map) {
        bsaVar.aKX().aKK().a(Keyword.VALUES).aKK().a(map.keySet(), new av.a<io.requery.query.l>() { // from class: def.bsf.3
            @Override // io.requery.sql.av.a
            public void a(io.requery.sql.av avVar, io.requery.query.l lVar) {
                avVar.cM("?");
                bsaVar.aKY().c(lVar, map.get(lVar));
            }
        }).aKL().aKL().aKM().a(Keyword.AS).cM("val").aKK().J(map.keySet()).aKL().aKM();
    }
}
