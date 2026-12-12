/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ciu
 * 原始类名 : CursorQuery
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ciu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.Cursor;
import java.util.Date;

/* compiled from: CursorQuery.java */
/* loaded from: classes3.dex */
public class CursorQuery<T> extends AbstractQueryWithLimit<T> {
    private final a<T> edM;

    @Override // def.cir
    public /* bridge */ /* synthetic */ void sZ(int i) {
        super.sZ(i);
    }

    @Override // def.cir
    public /* bridge */ /* synthetic */ void setOffset(int i) {
        super.setOffset(i);
    }

    /* compiled from: CursorQuery.java */
    private static final class R<T2> extends AbstractQueryData<T2, ciu<T2>> {
        private final int edJ;
        private final int edK;

        a(chq chqVar, String str, String[] strArr, int i, int i2) {
            super(chqVar, str, strArr);
            this.edJ = i;
            this.edK = i2;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // def.ciq
        /* renamed from: aYJ, reason: merged with bridge method [inline-methods] */
        public ciu<T2> aYE() {
            return new CursorQuery<>(this, this.ecv, this.sql, (String[]) this.edH.clone(), this.edJ, this.edK);
        }
    }

    public static <T2> ciu<T2> b(chq<T2, ?> chqVar, String str, Object[] objArr) {
        return a(chqVar, str, objArr, -1, -1);
    }

    static <T2> ciu<T2> a(chq<T2, ?> chqVar, String str, Object[] objArr, int i, int i2) {
        return new R(chqVar, str, as(objArr), i, i2).aYD();
    }

    private ciu(a<T> aVar, chq<T, ?> chqVar, String str, String[] strArr, int i, int i2) {
        super(chqVar, str, strArr, i, i2);
        this.edM = aVar;
    }

    public ciu aYH() {
        return this.edM.a(this);
    }

    public Cursor aYI() {
        aYC();
        return this.ecv.aXB().rawQuery(this.sql, this.edF);
    }

    @Override // def.cir
    /* renamed from: p, reason: merged with bridge method [inline-methods] */
    public ciu<T> m(int i, Object obj) {
        return (ciu) super.m(i, obj);
    }

    @Override // def.cip
    /* renamed from: c, reason: merged with bridge method [inline-methods] */
    public ciu<T> a(int i, Date date) {
        return (ciu) super.a(i, date);
    }

    @Override // def.cip
    /* renamed from: c, reason: merged with bridge method [inline-methods] */
    public ciu<T> a(int i, Boolean bool) {
        return (ciu) super.a(i, bool);
    }
}
