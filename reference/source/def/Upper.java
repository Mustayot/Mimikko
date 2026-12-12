/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bqy
 * 原始类名 : Upper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bqy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: Upper.java */
/* loaded from: classes3.dex */
public class Upper<V> extends Function<V> {
    private final io.requery.query.l<V> dFK;

    private bqy(io.requery.query.l<V> lVar) {
        super("upper", lVar.aGr());
        this.dFK = lVar;
    }

    public static <U> bqy<U> L(io.requery.query.l<U> lVar) {
        return new Upper<>(lVar);
    }

    @Override // def.bqo
    public Object[] aIf() {
        return new Object[]{this.dFK};
    }
}
