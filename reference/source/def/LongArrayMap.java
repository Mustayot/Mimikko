/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bgf
 * 原始类名 : LongArrayMap
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bgf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.util.LongSparseArray;
import java.util.Iterator;

/* compiled from: LongArrayMap.java */
/* loaded from: classes3.dex */
public class LongArrayMap<E> extends LongSparseArray<E> implements Iterable<E> {
    @Override // android.support.v4.util.LongSparseArray
    public boolean containsKey(long j) {
        return indexOfKey(j) >= 0;
    }

    @Override // android.support.v4.util.LongSparseArray
    public boolean isEmpty() {
        return size() <= 0;
    }

    public boolean containsKey(int i) {
        return indexOfKey((long) i) >= 0;
    }

    @Override // android.support.v4.util.LongSparseArray
    public boolean containsValue(E e) {
        return indexOfValue(e) >= 0;
    }

    @Override // android.support.v4.util.LongSparseArray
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

    @Override // android.support.v4.util.LongSparseArray
    /* renamed from: atU, reason: merged with bridge method [inline-methods] */
    public bgf<E> mo4clone() {
        return (bgf) super.mo4clone();
    }

    @Override // java.lang.Iterable
    public Iterator<E> iterator() {
        return new R();
    }

    /* compiled from: LongArrayMap.java */
    class R implements Iterator<E> {
        private int amG = 0;

        a() {
        }

        @Override // java.util.Iterator
        public boolean hasNext() {
            return this.amG < bgf.this.size();
        }

        @Override // java.util.Iterator
        public E next() {
            bgf bgfVar = bgf.this;
            int i = this.amG;
            this.amG = i + 1;
            return bgfVar.valueAt(i);
        }

        @Override // java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException();
        }
    }
}
