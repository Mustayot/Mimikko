/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bqn
 * 原始类名 : Count
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bqn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: Count.java */
/* loaded from: classes3.dex */
public class Count extends Function<Integer> {
    private io.requery.meta.a<?, ?>[] dHb;
    private Class<?> entityClass;

    private bqn(io.requery.meta.a<?, ?>[] aVarArr) {
        super("count", Integer.class);
        this.dHb = aVarArr;
    }

    private bqn(Class<?> cls) {
        super("count", Integer.class);
        this.entityClass = cls;
    }

    public static bqn b(io.requery.meta.n<?, ?>... nVarArr) {
        return new Count(nVarArr);
    }

    public static bqn a(io.requery.meta.a<?, ?>... aVarArr) {
        return new Count(aVarArr);
    }

    public static bqn aw(Class<?> cls) {
        return new Count(cls);
    }

    public io.requery.meta.a<?, ?>[] aJe() {
        return this.dHb;
    }

    @Override // def.bqo
    public Object[] aIf() {
        if (this.entityClass != null) {
            return new Object[]{this.entityClass};
        }
        return this.dHb;
    }
}
