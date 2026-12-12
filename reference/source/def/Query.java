/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ciy
 * 原始类名 : Query
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ciy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Date;
import java.util.List;
import Preconditions.schedulers.Schedulers;

/* compiled from: Query.java */
/* loaded from: classes3.dex */
public class Query<T> extends AbstractQueryWithLimit<T> {
    private final a<T> edY;
    private volatile cje edZ;
    private volatile cje eea;

    @Override // def.cir
    public /* bridge */ /* synthetic */ void sZ(int i) {
        super.sZ(i);
    }

    @Override // def.cir
    public /* bridge */ /* synthetic */ void setOffset(int i) {
        super.setOffset(i);
    }

    /* compiled from: Query.java */
    private static final class R<T2> extends AbstractQueryData<T2, ciy<T2>> {
        private final int edJ;
        private final int edK;

        a(chq<T2, ?> chqVar, String str, String[] strArr, int i, int i2) {
            super(chqVar, str, strArr);
            this.edJ = i;
            this.edK = i2;
        }

        /* JADX INFO: Access modifiers changed from: protected */
        @Override // def.ciq
        /* renamed from: aZb, reason: merged with bridge method [inline-methods] */
        public ciy<T2> aYE() {
            return new Query<>(this, this.ecv, this.sql, (String[]) this.edH.clone(), this.edJ, this.edK);
        }
    }

    public static <T2> ciy<T2> d(chq<T2, ?> chqVar, String str, Object[] objArr) {
        return b(chqVar, str, objArr, -1, -1);
    }

    static <T2> ciy<T2> b(chq<T2, ?> chqVar, String str, Object[] objArr, int i, int i2) {
        return new R(chqVar, str, as(objArr), i, i2).aYD();
    }

    private ciy(a<T> aVar, chq<T, ?> chqVar, String str, String[] strArr, int i, int i2) {
        super(chqVar, str, strArr, i, i2);
        this.edY = aVar;
    }

    public ciy<T> aYU() {
        return (ciy) this.edY.a(this);
    }

    public List<T> list() {
        aYC();
        return this.edE.l(this.ecv.aXB().rawQuery(this.sql, this.edF));
    }

    public cix<T> aYV() {
        aYC();
        return new LazyList<>(this.edE, this.ecv.aXB().rawQuery(this.sql, this.edF), true);
    }

    public cix<T> aYW() {
        aYC();
        return new LazyList<>(this.edE, this.ecv.aXB().rawQuery(this.sql, this.edF), false);
    }

    public cis<T> aYS() {
        return aYW().aYT();
    }

    public T aYX() {
        aYC();
        return this.edE.j(this.ecv.aXB().rawQuery(this.sql, this.edF));
    }

    public T aYY() {
        T aYX = aYX();
        if (aYX != null) {
            return aYX;
        }
        throw new DaoException("No entity found for query");
    }

    @Override // def.cir
    /* renamed from: r, reason: merged with bridge method [inline-methods] */
    public ciy<T> m(int i, Object obj) {
        return (ciy) super.m(i, obj);
    }

    @Override // def.cip
    /* renamed from: e, reason: merged with bridge method [inline-methods] */
    public ciy<T> a(int i, Date date) {
        return (ciy) super.a(i, date);
    }

    @Override // def.cip
    /* renamed from: e, reason: merged with bridge method [inline-methods] */
    public ciy<T> a(int i, Boolean bool) {
        return (ciy) super.a(i, bool);
    }

    @cib
    public cje aYZ() {
        if (this.edZ == null) {
            this.edZ = new RxQuery(this);
        }
        return this.edZ;
    }

    @cib
    public cje aZa() {
        if (this.eea == null) {
            this.eea = new RxQuery(this, Schedulers.io());
        }
        return this.eea;
    }
}
