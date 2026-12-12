/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cji
 * 原始类名 : AbstractDaoTest
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cji.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.AbstractDao;

/* compiled from: AbstractDaoTest.java */
/* loaded from: classes3.dex */
public abstract class AbstractDaoTest<D extends AbstractDao<T, K>, T, K> extends DbTest {
    protected D ecv;
    protected final Class<D> eew;
    protected chx<T, K> eex;
    protected chy eey;
    protected org.greenrobot.greendao.identityscope.a<K, T> eez;

    public cji(Class<D> cls) {
        this(cls, true);
    }

    public cji(Class<D> cls, boolean z) {
        super(z);
        this.eew = cls;
    }

    public void b(org.greenrobot.greendao.identityscope.a<K, T> aVar) {
        this.eez = aVar;
    }

    @Override // def.cjm
    protected void setUp() throws Exception {
        super.setUp();
        try {
            aZx();
            this.eex = new InternalUnitTestDaoAccess<>(this.ech, this.eew, this.eez);
            this.ecv = this.eex.aXH();
        } catch (Exception e) {
            throw new RuntimeException("Could not prepare DAO Test", e);
        }
    }

    protected void aZx() throws Exception {
        try {
            this.eew.getMethod("createTable", cid.class, Boolean.TYPE).invoke(null, this.ech, false);
        } catch (NoSuchMethodException unused) {
            chu.pu("No createTable method");
        }
    }

    protected void aZy() {
        if (this.eez != null) {
            this.eez.clear();
            chu.d("Identity scope cleared");
        } else {
            chu.d("No identity scope to clear");
        }
    }

    protected void aZz() {
        pF(this.ecv.aXo());
    }
}
