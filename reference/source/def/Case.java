/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bqk
 * 原始类名 : Case
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bqk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.ArrayList;

/* compiled from: Case.java */
/* loaded from: classes3.dex */
public class Case<E> extends Function<E> {
    private final ArrayList<a<?, ?>> dGX;
    private Object dGY;

    private bqk(String str, Class<E> cls) {
        super(str, cls);
        this.dGX = new ArrayList<>();
    }

    public static <S> bqk<S> m(String str, Class<S> cls) {
        return new Case<>(str, cls);
    }

    public static <S> bqk<S> av(Class<S> cls) {
        return new Case<>(null, cls);
    }

    public <U, V> bqk<E> a(io.requery.query.f<U, ?> fVar, V v) {
        this.dGX.add(new R<>(fVar, v));
        return this;
    }

    public <V> io.requery.query.l<E> cq(V v) {
        this.dGY = v;
        return this;
    }

    @Override // def.bqo
    public Object[] aIf() {
        return new Object[0];
    }

    public Object aIZ() {
        return this.dGY;
    }

    public ArrayList<a<?, ?>> aJa() {
        return this.dGX;
    }

    /* compiled from: Case.java */
    public static class R<V, W> {
        private final W dGZ;
        private final io.requery.query.f<V, ?> dGn;

        a(io.requery.query.f<V, ?> fVar, W w) {
            this.dGn = fVar;
            this.dGZ = w;
        }

        public io.requery.query.f<V, ?> aJb() {
            return this.dGn;
        }

        public W aJc() {
            return this.dGZ;
        }
    }
}
