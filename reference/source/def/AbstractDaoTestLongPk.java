/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cjj
 * 原始类名 : AbstractDaoTestLongPk
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cjj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.AbstractDao;

/* compiled from: AbstractDaoTestLongPk.java */
/* loaded from: classes3.dex */
public abstract class AbstractDaoTestLongPk<D extends AbstractDao<T, Long>, T> extends AbstractDaoTestSinglePk<D, T, Long> {
    public cjj(Class<D> cls) {
        super(cls);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // def.cjk
    /* renamed from: aZA, reason: merged with bridge method [inline-methods] */
    public Long aZC() {
        return Long.valueOf(this.random.nextLong());
    }

    public void aZB() {
        if (this.eex.aov()) {
            T eB = eB(null);
            if (eB != null) {
                T eB2 = eB(null);
                this.ecv.dU(eB);
                this.ecv.dU(eB2);
                Long l = (Long) this.eex.aL(eB);
                assertNotNull(l);
                Long l2 = (Long) this.eex.aL(eB2);
                assertNotNull(l2);
                assertFalse(l.equals(l2));
                assertNotNull(this.ecv.y(l));
                assertNotNull(this.ecv.y(l2));
                return;
            }
            chu.d("Skipping testAssignPk for " + this.eew + " (createEntity returned null for null key)");
            return;
        }
        chu.d("Skipping testAssignPk for not updateable " + this.eew);
    }
}
