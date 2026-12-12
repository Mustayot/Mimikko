/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cim
 * 原始类名 : LongHashMap
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cim.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Arrays;

/* compiled from: LongHashMap.java */
/* loaded from: classes3.dex */
public final class LongHashMap<T> {
    private int capacity;
    private a<T>[] edr;
    private int size;
    private int threshold;

    /* compiled from: LongHashMap.java */
    static final class R<T> {
        final long eds;
        a<T> edt;
        T value;

        a(long j, T t, a<T> aVar) {
            this.eds = j;
            this.value = t;
            this.edt = aVar;
        }
    }

    public cim() {
        this(16);
    }

    public cim(int i) {
        this.capacity = i;
        this.threshold = (i * 4) / 3;
        this.edr = new R[i];
    }

    public boolean containsKey(long j) {
        for (a<T> aVar = this.edr[((((int) (j >>> 32)) ^ ((int) j)) & Integer.MAX_VALUE) % this.capacity]; aVar != null; aVar = aVar.edt) {
            if (aVar.eds == j) {
                return true;
            }
        }
        return false;
    }

    public T get(long j) {
        for (a<T> aVar = this.edr[((((int) (j >>> 32)) ^ ((int) j)) & Integer.MAX_VALUE) % this.capacity]; aVar != null; aVar = aVar.edt) {
            if (aVar.eds == j) {
                return aVar.value;
            }
        }
        return null;
    }

    public T c(long j, T t) {
        int i = ((((int) (j >>> 32)) ^ ((int) j)) & Integer.MAX_VALUE) % this.capacity;
        a<T> aVar = this.edr[i];
        for (a<T> aVar2 = aVar; aVar2 != null; aVar2 = aVar2.edt) {
            if (aVar2.eds == j) {
                T t2 = aVar2.value;
                aVar2.value = t;
                return t2;
            }
        }
        this.edr[i] = new R<>(j, t, aVar);
        this.size++;
        if (this.size <= this.threshold) {
            return null;
        }
        sY(this.capacity * 2);
        return null;
    }

    public T dY(long j) {
        int i = ((((int) (j >>> 32)) ^ ((int) j)) & Integer.MAX_VALUE) % this.capacity;
        a<T> aVar = this.edr[i];
        a<T> aVar2 = null;
        while (aVar != null) {
            a<T> aVar3 = aVar.edt;
            if (aVar.eds == j) {
                if (aVar2 == null) {
                    this.edr[i] = aVar3;
                } else {
                    aVar2.edt = aVar3;
                }
                this.size--;
                return aVar.value;
            }
            aVar2 = aVar;
            aVar = aVar3;
        }
        return null;
    }

    public void clear() {
        this.size = 0;
        Arrays.fill(this.edr, (Object) null);
    }

    public int size() {
        return this.size;
    }

    public void sY(int i) {
        a<T>[] aVarArr = new R[i];
        int length = this.edr.length;
        for (int i2 = 0; i2 < length; i2++) {
            a<T> aVar = this.edr[i2];
            while (aVar != null) {
                long j = aVar.eds;
                int i3 = ((((int) j) ^ ((int) (j >>> 32))) & Integer.MAX_VALUE) % i;
                a<T> aVar2 = aVar.edt;
                aVar.edt = aVarArr[i3];
                aVarArr[i3] = aVar;
                aVar = aVar2;
            }
        }
        this.edr = aVarArr;
        this.capacity = i;
        this.threshold = (i * 4) / 3;
    }

    public void sX(int i) {
        sY((i * 5) / 3);
    }

    public void aYs() {
        int i = 0;
        for (a<T> aVar : this.edr) {
            for (; aVar != null && aVar.edt != null; aVar = aVar.edt) {
                i++;
            }
        }
        chu.d("load: " + (this.size / this.capacity) + ", size: " + this.size + ", capa: " + this.capacity + ", collisions: " + i + ", collision ratio: " + (i / this.size));
    }
}
