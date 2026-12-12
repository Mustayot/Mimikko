/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cjh
 * 原始类名 : AbstractDaoSessionTest
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cjh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.AbstractDaoMaster;
import def.AbstractDaoSession;

/* compiled from: AbstractDaoSessionTest.java */
/* loaded from: classes3.dex */
public abstract class AbstractDaoSessionTest<T extends AbstractDaoMaster, S extends AbstractDaoSession> extends DbTest {
    protected S ecW;
    private final Class<T> eeu;
    protected T eev;

    public cjh(Class<T> cls) {
        this(cls, true);
    }

    public cjh(Class<T> cls, boolean z) {
        super(z);
        this.eeu = cls;
    }

    @Override // def.cjm
    protected void setUp() throws Exception {
        super.setUp();
        try {
            this.eev = this.eeu.getConstructor(cid.class).newInstance(this.ech);
            this.eeu.getMethod("createAllTables", cid.class, Boolean.TYPE).invoke(null, this.ech, false);
            this.ecW = (S) this.eev.aos();
        } catch (Exception e) {
            throw new RuntimeException("Could not prepare DAO session test", e);
        }
    }
}
