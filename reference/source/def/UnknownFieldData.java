/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aaj
 * 原始类名 : UnknownFieldData
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aaj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.util.Arrays;

/* compiled from: UnknownFieldData.java */
/* loaded from: classes3.dex */
final class UnknownFieldData {
    final byte[] aFR;
    final int tag;

    aaj(int i, byte[] bArr) {
        this.tag = i;
        this.aFR = bArr;
    }

    int rK() {
        return zz.fm(this.tag) + 0 + this.aFR.length;
    }

    void a(zz zzVar) throws IOException {
        zzVar.fl(this.tag);
        zzVar.I(this.aFR);
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof UnknownFieldData)) {
            return false;
        }
        aaj aajVar = (aaj) obj;
        return this.tag == aajVar.tag && Arrays.equals(this.aFR, aajVar.aFR);
    }

    public int hashCode() {
        return ((527 + this.tag) * 31) + Arrays.hashCode(this.aFR);
    }
}
