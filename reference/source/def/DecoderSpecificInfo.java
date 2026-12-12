/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aey
 * 原始类名 : DecoderSpecificInfo
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aey.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.Arrays;

/* compiled from: DecoderSpecificInfo.java */
@aez(Nb = {5})
/* loaded from: classes3.dex */
public class DecoderSpecificInfo extends BaseDescriptor {
    byte[] aFR;

    @Override // def.aeu
    public void V(ByteBuffer byteBuffer) throws IOException {
        if (this.bkT > 0) {
            this.aFR = new byte[this.bkT];
            byteBuffer.get(this.aFR);
        }
    }

    public int ML() {
        return this.aFR.length;
    }

    public ByteBuffer MM() {
        return ByteBuffer.wrap(this.aFR);
    }

    @Override // def.aeu
    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("DecoderSpecificInfo");
        sb.append("{bytes=");
        sb.append(this.aFR == null ? "null" : sk.z(this.aFR));
        sb.append('}');
        return sb.toString();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return obj != null && getClass() == obj.getClass() && Arrays.equals(this.aFR, ((aey) obj).aFR);
    }

    public int hashCode() {
        if (this.aFR != null) {
            return Arrays.hashCode(this.aFR);
        }
        return 0;
    }
}
