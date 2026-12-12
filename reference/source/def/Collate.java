/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bqm
 * 原始类名 : Collate
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bqm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: Collate.java */
/* loaded from: classes3.dex */
public class Collate<T> extends Function<T> {
    private final io.requery.query.l<?> dFK;

    /* JADX WARN: Multi-variable type inference failed */
    private bqm(io.requery.query.l<T> lVar) {
        super("collate", lVar.aGr());
        this.dFK = lVar;
    }

    public static <C> bqm<C> G(io.requery.query.l<C> lVar) {
        return new Collate<>(lVar);
    }

    @Override // def.bqo
    public Object[] aIf() {
        return new Object[]{this.dFK};
    }
}
