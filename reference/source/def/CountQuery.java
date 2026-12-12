/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cit
 * 原始类名 : CountQuery
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cit.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.Cursor;
import java.util.Date;

/* compiled from: CountQuery.java */
/* loaded from: classes3.dex */
public class CountQuery<T> extends AbstractQuery<T> {
    private final a<T> edL;

    /* compiled from: CountQuery.java */
    private static final class R<T2> extends AbstractQueryData<T2, cit<T2>> {
        private a(chq<T2, ?> chqVar, String str, String[] strArr) {
            super(chqVar, str, strArr);
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // def.ciq
        /* renamed from: aYG, reason: merged with bridge method [inline-methods] */
        public cit<T2> aYE() {
            return new CountQuery<>(this, this.ecv, this.sql, (String[]) this.edH.clone());
        }
    }

    static <T2> cit<T2> a(chq<T2, ?> chqVar, String str, Object[] objArr) {
        return new R(chqVar, str, as(objArr)).aYD();
    }

    private cit(a<T> aVar, chq<T, ?> chqVar, String str, String[] strArr) {
        super(chqVar, str, strArr);
        this.edL = aVar;
    }

    public cit<T> aYF() {
        return (cit) this.edL.a(this);
    }

    public long count() {
        aYC();
        Cursor rawQuery = this.ecv.aXB().rawQuery(this.sql, this.edF);
        try {
            if (!rawQuery.moveToNext()) {
                throw new DaoException("No result for count");
            }
            if (!rawQuery.isLast()) {
                throw new DaoException("Unexpected row count: " + rawQuery.getCount());
            }
            if (rawQuery.getColumnCount() != 1) {
                throw new DaoException("Unexpected column count: " + rawQuery.getColumnCount());
            }
            return rawQuery.getLong(0);
        } finally {
            rawQuery.close();
        }
    }

    @Override // def.cip
    /* renamed from: o, reason: merged with bridge method [inline-methods] */
    public cit<T> m(int i, Object obj) {
        return (cit) super.m(i, obj);
    }

    @Override // def.cip
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public cit<T> a(int i, Date date) {
        return (cit) super.a(i, date);
    }

    @Override // def.cip
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public cit<T> a(int i, Boolean bool) {
        return (cit) super.a(i, bool);
    }
}
