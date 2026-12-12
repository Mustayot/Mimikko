/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cir
 * 原始类名 : AbstractQueryWithLimit
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cir.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: AbstractQueryWithLimit.java */
/* loaded from: classes3.dex */
abstract class AbstractQueryWithLimit<T> extends AbstractQuery<T> {
    protected final int edJ;
    protected final int edK;

    protected cir(chq<T, ?> chqVar, String str, String[] strArr, int i, int i2) {
        super(chqVar, str, strArr);
        this.edJ = i;
        this.edK = i2;
    }

    @Override // def.cip
    /* renamed from: n, reason: merged with bridge method [inline-methods] */
    public cir<T> m(int i, Object obj) {
        if (i >= 0 && (i == this.edJ || i == this.edK)) {
            throw new IllegalArgumentException("Illegal parameter index: " + i);
        }
        return (cir) super.m(i, obj);
    }

    public void sZ(int i) {
        aYC();
        if (this.edJ == -1) {
            throw new IllegalStateException("Limit must be set with QueryBuilder before it can be used here");
        }
        this.edF[this.edJ] = Integer.toString(i);
    }

    public void setOffset(int i) {
        aYC();
        if (this.edK == -1) {
            throw new IllegalStateException("Offset must be set with QueryBuilder before it can be used here");
        }
        this.edF[this.edK] = Integer.toString(i);
    }
}
