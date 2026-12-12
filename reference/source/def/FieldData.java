/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aad
 * 原始类名 : FieldData
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aad.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* compiled from: FieldData.java */
/* loaded from: classes3.dex */
class FieldData implements Cloneable {
    private aab<?, ?> aZN;
    private List<aaj> aZO;
    private Object value;

    /* JADX WARN: Multi-variable type inference failed */
    <T> aad(aab<?, T> aabVar, T t) {
        this.aZN = aabVar;
        this.value = t;
    }

    aad() {
        this.aZO = new ArrayList();
    }

    void a(aaj aajVar) {
        this.aZO.add(aajVar);
    }

    aaj fs(int i) {
        if (this.aZO != null && i < this.aZO.size()) {
            return this.aZO.get(i);
        }
        return null;
    }

    int Jt() {
        if (this.aZO == null) {
            return 0;
        }
        return this.aZO.size();
    }

    /* JADX WARN: Multi-variable type inference failed */
    <T> T c(aab<?, T> aabVar) {
        if (this.value != null) {
            if (this.aZN != aabVar) {
                throw new IllegalStateException("Tried to getExtension with a differernt Extension.");
            }
        } else {
            this.aZN = aabVar;
            this.value = aabVar.L(this.aZO);
            this.aZO = null;
        }
        return (T) this.value;
    }

    /* JADX WARN: Multi-variable type inference failed */
    <T> void b(aab<?, T> aabVar, T t) {
        this.aZN = aabVar;
        this.value = t;
        this.aZO = null;
    }

    int rK() {
        if (this.value != null) {
            return this.aZN.ab(this.value);
        }
        Iterator<aaj> it = this.aZO.iterator();
        int i = 0;
        while (it.hasNext()) {
            i += it.next().rK();
        }
        return i;
    }

    void a(zz zzVar) throws IOException {
        if (this.value != null) {
            this.aZN.a(this.value, zzVar);
            return;
        }
        Iterator<aaj> it = this.aZO.iterator();
        while (it.hasNext()) {
            it.next().a(zzVar);
        }
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof FieldData)) {
            return false;
        }
        aad aadVar = (aad) obj;
        if (this.value != null && aadVar.value != null) {
            if (this.aZN != aadVar.aZN) {
                return false;
            }
            if (!this.aZN.clazz.isArray()) {
                return this.value.equals(aadVar.value);
            }
            if (this.value instanceof byte[]) {
                return Arrays.equals((byte[]) this.value, (byte[]) aadVar.value);
            }
            if (this.value instanceof int[]) {
                return Arrays.equals((int[]) this.value, (int[]) aadVar.value);
            }
            if (this.value instanceof long[]) {
                return Arrays.equals((long[]) this.value, (long[]) aadVar.value);
            }
            if (this.value instanceof float[]) {
                return Arrays.equals((float[]) this.value, (float[]) aadVar.value);
            }
            if (this.value instanceof double[]) {
                return Arrays.equals((double[]) this.value, (double[]) aadVar.value);
            }
            if (this.value instanceof boolean[]) {
                return Arrays.equals((boolean[]) this.value, (boolean[]) aadVar.value);
            }
            return Arrays.deepEquals((Object[]) this.value, (Object[]) aadVar.value);
        }
        if (this.aZO != null && aadVar.aZO != null) {
            return this.aZO.equals(aadVar.aZO);
        }
        try {
            return Arrays.equals(toByteArray(), aadVar.toByteArray());
        } catch (IOException e) {
            throw new IllegalStateException(e);
        }
    }

    public int hashCode() {
        try {
            return 527 + Arrays.hashCode(toByteArray());
        } catch (IOException e) {
            throw new IllegalStateException(e);
        }
    }

    private byte[] toByteArray() throws IOException {
        byte[] bArr = new byte[rK()];
        a(zz.F(bArr));
        return bArr;
    }

    /* renamed from: Ju, reason: merged with bridge method [inline-methods] */
    public final aad clone() {
        aad aadVar = new FieldData();
        try {
            aadVar.aZN = this.aZN;
            if (this.aZO == null) {
                aadVar.aZO = null;
            } else {
                aadVar.aZO.addAll(this.aZO);
            }
            if (this.value != null) {
                if (this.value instanceof MessageNano) {
                    aadVar.value = ((aah) this.value).clone();
                } else if (this.value instanceof byte[]) {
                    aadVar.value = ((byte[]) this.value).clone();
                } else {
                    int i = 0;
                    if (this.value instanceof byte[][]) {
                        byte[][] bArr = (byte[][]) this.value;
                        byte[][] bArr2 = new byte[bArr.length][];
                        aadVar.value = bArr2;
                        while (i < bArr.length) {
                            bArr2[i] = (byte[]) bArr[i].clone();
                            i++;
                        }
                    } else if (this.value instanceof boolean[]) {
                        aadVar.value = ((boolean[]) this.value).clone();
                    } else if (this.value instanceof int[]) {
                        aadVar.value = ((int[]) this.value).clone();
                    } else if (this.value instanceof long[]) {
                        aadVar.value = ((long[]) this.value).clone();
                    } else if (this.value instanceof float[]) {
                        aadVar.value = ((float[]) this.value).clone();
                    } else if (this.value instanceof double[]) {
                        aadVar.value = ((double[]) this.value).clone();
                    } else if (this.value instanceof MessageNano[]) {
                        aah[] aahVarArr = (aah[]) this.value;
                        aah[] aahVarArr2 = new MessageNano[aahVarArr.length];
                        aadVar.value = aahVarArr2;
                        while (i < aahVarArr.length) {
                            aahVarArr2[i] = aahVarArr[i].clone();
                            i++;
                        }
                    }
                }
            }
            return aadVar;
        } catch (CloneNotSupportedException e) {
            throw new AssertionError(e);
        }
    }
}
