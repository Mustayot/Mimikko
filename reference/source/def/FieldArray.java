/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aac
 * 原始类名 : FieldArray
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aac.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

/* compiled from: FieldArray.java */
/* loaded from: classes3.dex */
public final class FieldArray implements Cloneable {
    private static final aad aZK = new FieldData();
    private int[] aZL;
    private aad[] aZM;
    private boolean mGarbage;
    private int mSize;

    private int idealByteArraySize(int i) {
        for (int i2 = 4; i2 < 32; i2++) {
            int i3 = (1 << i2) - 12;
            if (i <= i3) {
                return i3;
            }
        }
        return i;
    }

    aac() {
        this(10);
    }

    aac(int i) {
        this.mGarbage = false;
        int idealIntArraySize = idealIntArraySize(i);
        this.aZL = new int[idealIntArraySize];
        this.aZM = new FieldData[idealIntArraySize];
        this.mSize = 0;
    }

    aad fp(int i) {
        int fr = fr(i);
        if (fr < 0 || this.aZM[fr] == aZK) {
            return null;
        }
        return this.aZM[fr];
    }

    void remove(int i) {
        int fr = fr(i);
        if (fr < 0 || this.aZM[fr] == aZK) {
            return;
        }
        this.aZM[fr] = aZK;
        this.mGarbage = true;
    }

    private void gc() {
        int i = this.mSize;
        int[] iArr = this.aZL;
        aad[] aadVarArr = this.aZM;
        int i2 = 0;
        for (int i3 = 0; i3 < i; i3++) {
            aad aadVar = aadVarArr[i3];
            if (aadVar != aZK) {
                if (i3 != i2) {
                    iArr[i2] = iArr[i3];
                    aadVarArr[i2] = aadVar;
                    aadVarArr[i3] = null;
                }
                i2++;
            }
        }
        this.mGarbage = false;
        this.mSize = i2;
    }

    void a(int i, aad aadVar) {
        int fr = fr(i);
        if (fr >= 0) {
            this.aZM[fr] = aadVar;
            return;
        }
        int i2 = fr ^ (-1);
        if (i2 < this.mSize && this.aZM[i2] == aZK) {
            this.aZL[i2] = i;
            this.aZM[i2] = aadVar;
            return;
        }
        if (this.mGarbage && this.mSize >= this.aZL.length) {
            gc();
            i2 = fr(i) ^ (-1);
        }
        if (this.mSize >= this.aZL.length) {
            int idealIntArraySize = idealIntArraySize(this.mSize + 1);
            int[] iArr = new int[idealIntArraySize];
            aad[] aadVarArr = new FieldData[idealIntArraySize];
            System.arraycopy(this.aZL, 0, iArr, 0, this.aZL.length);
            System.arraycopy(this.aZM, 0, aadVarArr, 0, this.aZM.length);
            this.aZL = iArr;
            this.aZM = aadVarArr;
        }
        if (this.mSize - i2 != 0) {
            int i3 = i2 + 1;
            System.arraycopy(this.aZL, i2, this.aZL, i3, this.mSize - i2);
            System.arraycopy(this.aZM, i2, this.aZM, i3, this.mSize - i2);
        }
        this.aZL[i2] = i;
        this.aZM[i2] = aadVar;
        this.mSize++;
    }

    int size() {
        if (this.mGarbage) {
            gc();
        }
        return this.mSize;
    }

    public boolean isEmpty() {
        return size() == 0;
    }

    aad fq(int i) {
        if (this.mGarbage) {
            gc();
        }
        return this.aZM[i];
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof FieldArray)) {
            return false;
        }
        aac aacVar = (aac) obj;
        return size() == aacVar.size() && a(this.aZL, aacVar.aZL, this.mSize) && a(this.aZM, aacVar.aZM, this.mSize);
    }

    public int hashCode() {
        if (this.mGarbage) {
            gc();
        }
        int i = 17;
        for (int i2 = 0; i2 < this.mSize; i2++) {
            i = (((i * 31) + this.aZL[i2]) * 31) + this.aZM[i2].hashCode();
        }
        return i;
    }

    private int idealIntArraySize(int i) {
        return idealByteArraySize(i * 4) / 4;
    }

    private int fr(int i) {
        int i2 = this.mSize - 1;
        int i3 = 0;
        while (i3 <= i2) {
            int i4 = (i3 + i2) >>> 1;
            int i5 = this.aZL[i4];
            if (i5 < i) {
                i3 = i4 + 1;
            } else {
                if (i5 <= i) {
                    return i4;
                }
                i2 = i4 - 1;
            }
        }
        return i3 ^ (-1);
    }

    private boolean a(int[] iArr, int[] iArr2, int i) {
        for (int i2 = 0; i2 < i; i2++) {
            if (iArr[i2] != iArr2[i2]) {
                return false;
            }
        }
        return true;
    }

    private boolean a(aad[] aadVarArr, aad[] aadVarArr2, int i) {
        for (int i2 = 0; i2 < i; i2++) {
            if (!aadVarArr[i2].equals(aadVarArr2[i2])) {
                return false;
            }
        }
        return true;
    }

    /* renamed from: Js, reason: merged with bridge method [inline-methods] */
    public final aac clone() {
        int size = size();
        aac aacVar = new FieldArray(size);
        System.arraycopy(this.aZL, 0, aacVar.aZL, 0, size);
        for (int i = 0; i < size; i++) {
            if (this.aZM[i] != null) {
                aacVar.aZM[i] = this.aZM[i].clone();
            }
        }
        aacVar.mSize = size;
        return aacVar;
    }
}
