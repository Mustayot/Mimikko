/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bqu
 * 原始类名 : Round
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bqu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: Round.java */
/* loaded from: classes3.dex */
public class Round<V> extends Function<V> {
    private final io.requery.query.l<V> dFK;
    private final int dHe;

    private bqu(io.requery.query.l<V> lVar, int i) {
        super("round", lVar.aGr());
        this.dFK = lVar;
        this.dHe = i;
    }

    public static <U> bqu<U> a(io.requery.query.l<U> lVar, int i) {
        return new Round<>(lVar, i);
    }

    @Override // def.bqo
    public Object[] aIf() {
        return new Object[]{this.dFK, Integer.valueOf(this.dHe)};
    }
}
