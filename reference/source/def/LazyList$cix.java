/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cix
 * 原始类名 : LazyList
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cix.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.database.Cursor;
import java.io.Closeable;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.ListIterator;
import java.util.NoSuchElementException;
import java.util.concurrent.locks.ReentrantLock;

/* compiled from: LazyList.java */
/* loaded from: classes3.dex */
public class LazyList<E> implements Closeable, List<E> {
    private final Cursor dDs;
    private final chw<E> edE;
    private final List<E> edU;
    private volatile int edV;
    private final ReentrantLock lock;
    private final int size;

    /* compiled from: LazyList.java */
    protected class R implements CloseableListIterator<E> {
        private final boolean edW;
        private int index;

        public a(int i, boolean z) {
            this.index = i;
            this.edW = z;
        }

        @Override // java.util.ListIterator
        public void add(E e) {
            throw new UnsupportedOperationException();
        }

        @Override // java.util.ListIterator
        public boolean hasPrevious() {
            return this.index > 0;
        }

        @Override // java.util.ListIterator
        public int nextIndex() {
            return this.index;
        }

        @Override // java.util.ListIterator
        public E previous() {
            if (this.index <= 0) {
                throw new NoSuchElementException();
            }
            this.index--;
            return (E) cix.this.get(this.index);
        }

        @Override // java.util.ListIterator
        public int previousIndex() {
            return this.index - 1;
        }

        @Override // java.util.ListIterator
        public void set(E e) {
            throw new UnsupportedOperationException();
        }

        @Override // java.util.ListIterator, java.util.Iterator
        public boolean hasNext() {
            return this.index < cix.this.size;
        }

        @Override // java.util.ListIterator, java.util.Iterator
        public E next() {
            if (this.index >= cix.this.size) {
                throw new NoSuchElementException();
            }
            E e = (E) cix.this.get(this.index);
            this.index++;
            if (this.index == cix.this.size && this.edW) {
                close();
            }
            return e;
        }

        @Override // java.util.ListIterator, java.util.Iterator
        public void remove() {
            throw new UnsupportedOperationException();
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public void close() {
            cix.this.close();
        }
    }

    cix(chw<E> chwVar, Cursor cursor, boolean z) {
        this.dDs = cursor;
        this.edE = chwVar;
        this.size = cursor.getCount();
        if (z) {
            this.edU = new ArrayList(this.size);
            for (int i = 0; i < this.size; i++) {
                this.edU.add(null);
            }
        } else {
            this.edU = null;
        }
        if (this.size == 0) {
            cursor.close();
        }
        this.lock = new ReentrantLock();
    }

    public void aYO() {
        aYP();
        int size = this.edU.size();
        for (int i = 0; i < size; i++) {
            get(i);
        }
    }

    protected void aYP() {
        if (this.edU == null) {
            throw new DaoException("This operation only works with cached lazy lists");
        }
    }

    public E ta(int i) {
        if (this.edU != null) {
            return this.edU.get(i);
        }
        return null;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        this.dDs.close();
    }

    public boolean isClosed() {
        return this.dDs.isClosed();
    }

    public int aYQ() {
        return this.edV;
    }

    public boolean aYR() {
        return this.edV == this.size;
    }

    @Override // java.util.List, java.util.Collection
    public boolean add(E e) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List
    public void add(int i, E e) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List, java.util.Collection
    public boolean addAll(Collection<? extends E> collection) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List
    public boolean addAll(int i, Collection<? extends E> collection) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List, java.util.Collection
    public void clear() {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List, java.util.Collection
    public boolean contains(Object obj) {
        aYO();
        return this.edU.contains(obj);
    }

    @Override // java.util.List, java.util.Collection
    public boolean containsAll(Collection<?> collection) {
        aYO();
        return this.edU.containsAll(collection);
    }

    @Override // java.util.List
    public E get(int i) {
        if (this.edU != null) {
            E e = this.edU.get(i);
            if (e == null) {
                this.lock.lock();
                try {
                    e = this.edU.get(i);
                    if (e == null) {
                        e = tb(i);
                        this.edU.set(i, e);
                        this.edV++;
                        if (this.edV == this.size) {
                            this.dDs.close();
                        }
                    }
                } finally {
                }
            }
            return e;
        }
        this.lock.lock();
        try {
            return tb(i);
        } finally {
        }
    }

    protected E tb(int i) {
        if (!this.dDs.moveToPosition(i)) {
            throw new DaoException("Could not move to cursor location " + i);
        }
        E a2 = this.edE.a(this.dDs, 0, true);
        if (a2 != null) {
            return a2;
        }
        throw new DaoException("Loading of entity failed (null) at position " + i);
    }

    @Override // java.util.List
    public int indexOf(Object obj) {
        aYO();
        return this.edU.indexOf(obj);
    }

    @Override // java.util.List, java.util.Collection
    public boolean isEmpty() {
        return this.size == 0;
    }

    @Override // java.util.List, java.util.Collection, java.lang.Iterable
    public Iterator<E> iterator() {
        return new R(0, false);
    }

    @Override // java.util.List
    public int lastIndexOf(Object obj) {
        aYO();
        return this.edU.lastIndexOf(obj);
    }

    @Override // java.util.List
    /* renamed from: aYS, reason: merged with bridge method [inline-methods] */
    public cis<E> listIterator() {
        return new R(0, false);
    }

    public cis<E> aYT() {
        return new R(0, true);
    }

    @Override // java.util.List
    public ListIterator<E> listIterator(int i) {
        return new R(i, false);
    }

    @Override // java.util.List
    public E remove(int i) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List, java.util.Collection
    public boolean remove(Object obj) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List, java.util.Collection
    public boolean removeAll(Collection<?> collection) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List, java.util.Collection
    public boolean retainAll(Collection<?> collection) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List
    public E set(int i, E e) {
        throw new UnsupportedOperationException();
    }

    @Override // java.util.List, java.util.Collection
    public int size() {
        return this.size;
    }

    @Override // java.util.List
    public List<E> subList(int i, int i2) {
        aYP();
        for (int i3 = i; i3 < i2; i3++) {
            get(i3);
        }
        return this.edU.subList(i, i2);
    }

    @Override // java.util.List, java.util.Collection
    public Object[] toArray() {
        aYO();
        return this.edU.toArray();
    }

    @Override // java.util.List, java.util.Collection
    public <T> T[] toArray(T[] tArr) {
        aYO();
        return (T[]) this.edU.toArray(tArr);
    }
}
