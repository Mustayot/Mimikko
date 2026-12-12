/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bgj
 * 原始类名 : SparseArrayMap
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bgj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.util.SparseArray;
import java.util.Iterator;

/* compiled from: SparseArrayMap.java */
/* loaded from: classes3.dex */
public class SparseArrayMap<E> extends SparseArray<E> implements Iterable<E> {
    public boolean containsKey(int i) {
        return indexOfKey(i) >= 0;
    }

    public boolean containsValue(E e) {
        return indexOfValue(e) >= 0;
    }

    @Override // android.util.SparseArray
    public int indexOfValue(E e) {
        int size = size();
        for (int i = 0; i < size; i++) {
            if (e == null) {
                if (valueAt(i) == null) {
                    return i;
                }
            } else if (e.equals(valueAt(i))) {
                return i;
            }
        }
        return -1;
    }

    public boolean isEmpty() {
        return size() <= 0;
    }

    @Override // android.util.SparseArray
    /* renamed from: atV, reason: merged with bridge method [inline-methods] */
    public bgj<E> clone() {
        return (bgj) super.clone();
    }

    @Override // java.lang.Iterable
    public Iterator<E> iterator() {
        return new R();
    }

    /* compiled from: SparseArrayMap.java */
    class R implements Iterator<E> {
        private int amG = 0;

        a() {
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.amG < bgj.this.size();
        }

        @Override // java.util.Iterator
        public E next() {
            bgj bgjVar = bgj.this;
            int i = this.amG;
            this.amG = i + 1;
            return bgjVar.valueAt(i);
        }

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException();
        }
    }
}
