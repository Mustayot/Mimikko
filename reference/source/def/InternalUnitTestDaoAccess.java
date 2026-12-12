/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.chx
 * 原始类名 : InternalUnitTestDaoAccess
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/chx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.Cursor;

/* compiled from: InternalUnitTestDaoAccess.java */
/* loaded from: classes3.dex */
public class InternalUnitTestDaoAccess<T, K> {
    private final chq<T, K> ecv;

    public chx(cid cidVar, Class<chq<T, K>> cls, org.greenrobot.greendao.identityscope.a<?, ?> aVar) throws Exception {
        cik cikVar = new DaoConfig(cidVar, cls);
        cikVar.a(aVar);
        this.ecv = cls.getConstructor(cik.class).newInstance(cikVar);
    }

    public K aL(T t) {
        return this.ecv.aL(t);
    }

    public chy[] aXp() {
        return this.ecv.aXp();
    }

    public boolean aov() {
        return this.ecv.aov();
    }

    public T d(Cursor cursor, int i) {
        return this.ecv.d(cursor, i);
    }

    public K c(Cursor cursor, int i) {
        return this.ecv.c(cursor, i);
    }

    public chq<T, K> aXH() {
        return this.ecv;
    }
}
