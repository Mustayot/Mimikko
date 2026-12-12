/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.kt
 * 原始类名 : LazyIterator
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/kt.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Iterator;

/* compiled from: LazyIterator.java */
/* loaded from: classes3.dex */
public class LazyIterator<T> implements Iterator<T> {
    private final Iterable<? extends T> iterable;
    private Iterator<? extends T> iterator;

    public kt(Iterable<? extends T> iterable) {
        this.iterable = iterable;
    }

    private void vv() {
        if (this.iterator != null) {
            return;
        }
        this.iterator = this.iterable.iterator();
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        vv();
        return this.iterator.hasNext();
    }

    @Override // java.util.Iterator
    public T next() {
        vv();
        return this.iterator.next();
    }

    @Override // java.util.Iterator
    public void remove() {
        vv();
        this.iterator.remove();
    }
}
