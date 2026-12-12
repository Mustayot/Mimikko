/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.civ
 * 原始类名 : DeleteQuery
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/civ.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Date;

/* compiled from: DeleteQuery.java */
/* loaded from: classes3.dex */
public class DeleteQuery<T> extends AbstractQuery<T> {
    private final a<T> edN;

    /* compiled from: DeleteQuery.java */
    private static final class R<T2> extends AbstractQueryData<T2, civ<T2>> {
        private a(chq<T2, ?> chqVar, String str, String[] strArr) {
            super(chqVar, str, strArr);
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // def.ciq
        /* renamed from: aYM, reason: merged with bridge method [inline-methods] */
        public civ<T2> aYE() {
            return new DeleteQuery<>(this, this.ecv, this.sql, (String[]) this.edH.clone());
        }
    }

    static <T2> civ<T2> c(chq<T2, ?> chqVar, String str, Object[] objArr) {
        return new R(chqVar, str, as(objArr)).aYD();
    }

    private civ(a<T> aVar, chq<T, ?> chqVar, String str, String[] strArr) {
        super(chqVar, str, strArr);
        this.edN = aVar;
    }

    public civ<T> aYK() {
        return (civ) this.edN.a(this);
    }

    public void aYL() {
        aYC();
        cid aXB = this.ecv.aXB();
        if (aXB.isDbLockedByCurrentThread()) {
            this.ecv.aXB().execSQL(this.sql, this.edF);
            return;
        }
        aXB.beginTransaction();
        try {
            this.ecv.aXB().execSQL(this.sql, this.edF);
            aXB.setTransactionSuccessful();
        } finally {
            aXB.endTransaction();
        }
    }

    @Override // def.cip
    /* renamed from: q, reason: merged with bridge method [inline-methods] */
    public civ<T> m(int i, Object obj) {
        return (civ) super.m(i, obj);
    }

    @Override // def.cip
    /* renamed from: d, reason: merged with bridge method [inline-methods] */
    public civ<T> a(int i, Date date) {
        return (civ) super.a(i, date);
    }

    @Override // def.cip
    /* renamed from: d, reason: merged with bridge method [inline-methods] */
    public civ<T> a(int i, Boolean bool) {
        return (civ) super.a(i, bool);
    }
}
