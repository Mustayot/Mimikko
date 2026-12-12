/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bqp
 * 原始类名 : Lower
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bqp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: Lower.java */
/* loaded from: classes3.dex */
public class Lower<V> extends Function<V> {
    private final io.requery.query.l<V> dFK;

    private bqp(io.requery.query.l<V> lVar) {
        super("lower", lVar.aGr());
        this.dFK = lVar;
    }

    public static <U> bqp<U> H(io.requery.query.l<U> lVar) {
        return new Lower<>(lVar);
    }

    @Override // def.bqo
    public Object[] aIf() {
        return new Object[]{this.dFK};
    }
}
