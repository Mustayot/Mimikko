/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ahb
 * 原始类名 : LazyList
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ahb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.AbstractList;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;

/* compiled from: LazyList.java */
/* loaded from: classes3.dex */
public class LazyList<E> extends AbstractList<E> {
    private static final ahc aKg = ahc.T(ahb.class);
    List<E> boS;
    Iterator<E> boT;

    public ahb(List<E> list, Iterator<E> it) {
        this.boS = list;
        this.boT = it;
    }

    public List<E> Oy() {
        return this.boS;
    }

    private void Oz() {
        aKg.logDebug("blowup running");
        while (this.boT.hasNext()) {
            this.boS.add(this.boT.next());
        }
    }

    @Override // java.util.AbstractList, java.util.List
    public E get(int i) {
        if (this.boS.size() > i) {
            return this.boS.get(i);
        }
        if (this.boT.hasNext()) {
            this.boS.add(this.boT.next());
            return get(i);
        }
        throw new NoSuchElementException();
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.List
    public Iterator<E> iterator() {
        return new Iterator<E>() { // from class: def.ahb.1
            int pos = 0;

            @Override // java.util.Iterator
            public boolean hasNext() {
                return this.pos < ahb.this.boS.size() || ahb.this.boT.hasNext();
            }

            @Override // java.util.Iterator
            public E next() {
                if (this.pos < ahb.this.boS.size()) {
                    List<E> list = ahb.this.boS;
                    int i = this.pos;
                    this.pos = i + 1;
                    return list.get(i);
                }
                ahb.this.boS.add(ahb.this.boT.next());
                return (E) next();
            }

            @Override // java.util.Iterator
            public void remove() {
                throw new UnsupportedOperationException();
            }
        };
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public int size() {
        aKg.logDebug("potentially expensive size() call");
        Oz();
        return this.boS.size();
    }
}
