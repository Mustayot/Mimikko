/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cip
 * 原始类名 : AbstractQuery
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cip.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Date;

/* compiled from: AbstractQuery.java */
/* loaded from: classes3.dex */
abstract class AbstractQuery<T> {
    protected final chq<T, ?> ecv;
    protected final chw<T> edE;
    protected final String[] edF;
    protected final Thread edG = Thread.currentThread();
    protected final String sql;

    protected static String[] as(Object[] objArr) {
        int length = objArr.length;
        String[] strArr = new String[length];
        for (int i = 0; i < length; i++) {
            Object obj = objArr[i];
            if (obj != null) {
                strArr[i] = obj.toString();
            } else {
                strArr[i] = null;
            }
        }
        return strArr;
    }

    protected cip(chq<T, ?> chqVar, String str, String[] strArr) {
        this.ecv = chqVar;
        this.edE = new InternalQueryDaoAccess<>(chqVar);
        this.sql = str;
        this.edF = strArr;
    }

    public cip<T> m(int i, Object obj) {
        aYC();
        if (obj != null) {
            this.edF[i] = obj.toString();
        } else {
            this.edF[i] = null;
        }
        return this;
    }

    public cip<T> a(int i, Date date) {
        return m(i, date != null ? Long.valueOf(date.getTime()) : null);
    }

    public cip<T> a(int i, Boolean bool) {
        return m(i, bool != null ? Integer.valueOf(bool.booleanValue() ? 1 : 0) : null);
    }

    protected void aYC() {
        if (Thread.currentThread() != this.edG) {
            throw new DaoException("Method may be called only in owner thread, use forCurrentThread to get an instance for this thread");
        }
    }
}
