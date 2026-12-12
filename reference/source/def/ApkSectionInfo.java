/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ama
 * 原始类名 : ApkSectionInfo
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ama.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.ApkSignatureSchemeV2Verifier;
import java.nio.ByteBuffer;

/* compiled from: ApkSectionInfo.java */
/* loaded from: classes3.dex */
public class ApkSectionInfo {
    public long btU;
    public amc<ByteBuffer, Long> btV;
    public amc<ByteBuffer, Long> btW;
    public amc<ByteBuffer, Long> btX;
    public amc<ByteBuffer, Long> btY;
    public boolean lowMemory = false;

    public void Rs() throws ApkSignatureSchemeV2Verifier.b {
        if ((!this.lowMemory && this.btV == null) || this.btW == null || this.btX == null || this.btY == null) {
            throw new RuntimeException("ApkSectionInfo paramters is not valid : " + toString());
        }
        if (!((this.lowMemory || (this.btV.getSecond().longValue() == 0 && ((long) this.btV.getFirst().remaining()) + this.btV.getSecond().longValue() == this.btW.getSecond().longValue())) && ((long) this.btW.getFirst().remaining()) + this.btW.getSecond().longValue() == this.btX.getSecond().longValue() && ((long) this.btX.getFirst().remaining()) + this.btX.getSecond().longValue() == this.btY.getSecond().longValue() && ((long) this.btY.getFirst().remaining()) + this.btY.getSecond().longValue() == this.btU)) {
            throw new RuntimeException("ApkSectionInfo paramters is not valid : " + toString());
        }
        Rt();
    }

    public void rewind() {
        if (this.btV != null) {
            this.btV.getFirst().rewind();
        }
        if (this.btW != null) {
            this.btW.getFirst().rewind();
        }
        if (this.btX != null) {
            this.btX.getFirst().rewind();
        }
        if (this.btY != null) {
            this.btY.getFirst().rewind();
        }
    }

    public void Rt() throws ApkSignatureSchemeV2Verifier.b {
        long e = amf.e(this.btY.getFirst(), this.btY.getSecond().longValue());
        if (e == this.btX.getSecond().longValue()) {
            return;
        }
        throw new RuntimeException("CentralDirOffset mismatch , EocdCentralDirOffset : " + e + ", centralDirOffset : " + this.btX.getSecond());
    }

    public String toString() {
        return "lowMemory : " + this.lowMemory + "\n apkSize : " + this.btU + "\n contentEntry : " + this.btV + "\n schemeV2Block : " + this.btW + "\n centralDir : " + this.btX + "\n eocd : " + this.btY;
    }
}
