/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.brw
 * 原始类名 : InsertGenerator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/brw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import DoubleSupplier.requery.query.ExpressionType;
import DoubleSupplier.requery.query.element.InsertType;
import DoubleSupplier.requery.sql.Keyword;
import DoubleSupplier.requery.sql.av;
import java.util.Map;

/* compiled from: InsertGenerator.java */
/* loaded from: classes3.dex */
class InsertGenerator implements Generator<io.requery.query.element.k<?>> {
    brw() {
    }

    @Override // def.bru
    public void a(final bsa bsaVar, io.requery.query.element.k<?> kVar) {
        Map<io.requery.query.l<?>, Object> aIQ = kVar.aIQ();
        InsertType aIM = kVar.aIM();
        io.requery.sql.av aKX = bsaVar.aKX();
        aKX.a(Keyword.INSERT, Keyword.INTO);
        bsaVar.aLa();
        if (aIQ.isEmpty()) {
            if (aIM == InsertType.VALUES) {
                aKX.a(Keyword.DEFAULT, Keyword.VALUES);
            }
        } else {
            aKX.aKK().a(aIQ.entrySet(), new av.a<Map.Entry<io.requery.query.l<?>, Object>>() { // from class: def.brw.1
                @Override // io.requery.sql.av.a
                public void a(io.requery.sql.av avVar, Map.Entry<io.requery.query.l<?>, Object> entry) {
                    io.requery.query.l<?> key = entry.getKey();
                    if (AnonymousClass3.dJM[key.aGY().ordinal()] == 1) {
                        io.requery.meta.a aVar = (io.requery.meta.a) key;
                        if (aVar.aGQ()) {
                            throw new IllegalStateException();
                        }
                        avVar.r(aVar);
                        return;
                    }
                    avVar.cM(key.getName()).aKM();
                }
            }).aKL().aKM();
            if (aIM == InsertType.VALUES) {
                aKX.a(Keyword.VALUES).aKK().a(aIQ.entrySet(), new av.a<Map.Entry<io.requery.query.l<?>, Object>>() { // from class: def.brw.2
                    @Override // io.requery.sql.av.a
                    public void a(io.requery.sql.av avVar, Map.Entry<io.requery.query.l<?>, Object> entry) {
                        bsaVar.d(entry.getKey(), entry.getValue());
                    }
                }).aKL();
            } else {
                bsaVar.a(kVar.aIN());
            }
        }
    }

    /* compiled from: InsertGenerator.java */
    /* renamed from: def.brw$3, reason: invalid class name */
    static /* synthetic */ class AnonymousClass3 {
        static final /* synthetic */ int[] dJM = new int[ExpressionType.values().length];

        static {
            try {
                dJM[ExpressionType.ATTRIBUTE.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
        }
    }
}
