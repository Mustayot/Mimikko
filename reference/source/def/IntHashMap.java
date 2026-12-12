/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.agy
 * 原始类名 : IntHashMap
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/agy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: IntHashMap.java */
/* loaded from: classes3.dex */
public class IntHashMap {
    private transient a[] boO;
    private transient int count;
    private float loadFactor;
    private int threshold;

    /* compiled from: IntHashMap.java */
    private static class R {
        int aVL;
        a boP;
        int key;
        Object value;

        protected a(int i, int i2, Object obj, a aVar) {
            this.aVL = i;
            this.key = i2;
            this.value = obj;
            this.boP = aVar;
        }
    }

    public agy() {
        this(20, 0.75f);
    }

    public agy(int i) {
        this(i, 0.75f);
    }

    public agy(int i, float f) {
        if (i < 0) {
            throw new IllegalArgumentException("Illegal Capacity: " + i);
        }
        if (f <= 0.0f) {
            throw new IllegalArgumentException("Illegal Load: " + f);
        }
        i = i == 0 ? 1 : i;
        this.loadFactor = f;
        this.boO = new R[i];
        this.threshold = (int) (i * f);
    }

    public int size() {
        return this.count;
    }

    public boolean isEmpty() {
        return this.count == 0;
    }

    public boolean contains(Object obj) {
        if (obj == null) {
            throw new NullPointerException();
        }
        a[] aVarArr = this.boO;
        int length = aVarArr.length;
        while (true) {
            int i = length - 1;
            if (length <= 0) {
                return false;
            }
            for (a aVar = aVarArr[i]; aVar != null; aVar = aVar.boP) {
                if (aVar.value.equals(obj)) {
                    return true;
                }
            }
            length = i;
        }
    }

    public boolean containsValue(Object obj) {
        return contains(obj);
    }

    public boolean containsKey(int i) {
        a[] aVarArr = this.boO;
        for (a aVar = aVarArr[(Integer.MAX_VALUE & i) % aVarArr.length]; aVar != null; aVar = aVar.boP) {
            if (aVar.aVL == i) {
                return true;
            }
        }
        return false;
    }

    public Object get(int i) {
        a[] aVarArr = this.boO;
        for (a aVar = aVarArr[(Integer.MAX_VALUE & i) % aVarArr.length]; aVar != null; aVar = aVar.boP) {
            if (aVar.aVL == i) {
                return aVar.value;
            }
        }
        return null;
    }

    protected void rehash() {
        int length = this.boO.length;
        a[] aVarArr = this.boO;
        int i = (length * 2) + 1;
        a[] aVarArr2 = new R[i];
        this.threshold = (int) (i * this.loadFactor);
        this.boO = aVarArr2;
        while (true) {
            int i2 = length - 1;
            if (length <= 0) {
                return;
            }
            a aVar = aVarArr[i2];
            while (aVar != null) {
                a aVar2 = aVar.boP;
                int i3 = (aVar.aVL & Integer.MAX_VALUE) % i;
                aVar.boP = aVarArr2[i3];
                aVarArr2[i3] = aVar;
                aVar = aVar2;
            }
            length = i2;
        }
    }

    public Object f(int i, Object obj) {
        a[] aVarArr = this.boO;
        int i2 = Integer.MAX_VALUE & i;
        int length = i2 % aVarArr.length;
        for (a aVar = aVarArr[length]; aVar != null; aVar = aVar.boP) {
            if (aVar.aVL == i) {
                Object obj2 = aVar.value;
                aVar.value = obj;
                return obj2;
            }
        }
        if (this.count >= this.threshold) {
            rehash();
            aVarArr = this.boO;
            length = i2 % aVarArr.length;
        }
        aVarArr[length] = new R(i, i, obj, aVarArr[length]);
        this.count++;
        return null;
    }

    public Object remove(int i) {
        a[] aVarArr = this.boO;
        int length = (Integer.MAX_VALUE & i) % aVarArr.length;
        a aVar = null;
        for (a aVar2 = aVarArr[length]; aVar2 != null; aVar2 = aVar2.boP) {
            if (aVar2.aVL != i) {
                aVar = aVar2;
            } else {
                if (aVar != null) {
                    aVar.boP = aVar2.boP;
                } else {
                    aVarArr[length] = aVar2.boP;
                }
                this.count--;
                Object obj = aVar2.value;
                aVar2.value = null;
                return obj;
            }
        }
        return null;
    }

    public synchronized void clear() {
        a[] aVarArr = this.boO;
        int length = aVarArr.length;
        while (true) {
            length--;
            if (length >= 0) {
                aVarArr[length] = null;
            } else {
                this.count = 0;
            }
        }
    }
}
