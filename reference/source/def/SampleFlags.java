/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.vu
 * 原始类名 : SampleFlags
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/vu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.media.session.PlaybackStateCompat;
import java.nio.ByteBuffer;

/* compiled from: SampleFlags.java */
/* loaded from: classes.dex */
public class SampleFlags {
    private byte aMZ;
    private byte aNa;
    private byte aNb;
    private byte aNc;
    private byte aNd;
    private byte aNe;
    private boolean aNf;
    private int aNg;

    public vu() {
    }

    public vu(ByteBuffer byteBuffer) {
        long n = sm.n(byteBuffer);
        this.aMZ = (byte) (((-268435456) & n) >> 28);
        this.aNa = (byte) ((201326592 & n) >> 26);
        this.aNb = (byte) ((50331648 & n) >> 24);
        this.aNc = (byte) ((12582912 & n) >> 22);
        this.aNd = (byte) ((3145728 & n) >> 20);
        this.aNe = (byte) ((917504 & n) >> 17);
        this.aNf = ((PlaybackStateCompat.ACTION_PREPARE_FROM_SEARCH & n) >> 16) > 0;
        this.aNg = (int) (n & 65535);
    }

    public void B(ByteBuffer byteBuffer) {
        so.b(byteBuffer, (this.aMZ << 28) | 0 | (this.aNa << 26) | (this.aNb << 24) | (this.aNc << 22) | (this.aNd << 20) | (this.aNe << 17) | ((this.aNf ? 1 : 0) << 16) | this.aNg);
    }

    public int Dd() {
        return this.aMZ;
    }

    public void dz(int i) {
        this.aMZ = (byte) i;
    }

    public int De() {
        return this.aNb;
    }

    public void dA(int i) {
        this.aNb = (byte) i;
    }

    public int Eq() {
        return this.aNc;
    }

    public void dY(int i) {
        this.aNc = (byte) i;
    }

    public int Dg() {
        return this.aNd;
    }

    public void dC(int i) {
        this.aNd = (byte) i;
    }

    public int Er() {
        return this.aNe;
    }

    public void dZ(int i) {
        this.aNe = (byte) i;
    }

    public boolean Es() {
        return this.aNf;
    }

    public void bt(boolean z) {
        this.aNf = z;
    }

    public int Et() {
        return this.aNg;
    }

    public void ea(int i) {
        this.aNg = i;
    }

    public String toString() {
        return "SampleFlags{reserved=" + ((int) this.aMZ) + ", isLeading=" + ((int) this.aNa) + ", depOn=" + ((int) this.aNb) + ", isDepOn=" + ((int) this.aNc) + ", hasRedundancy=" + ((int) this.aNd) + ", padValue=" + ((int) this.aNe) + ", isDiffSample=" + this.aNf + ", degradPrio=" + this.aNg + '}';
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        vu vuVar = (vu) obj;
        return this.aNa == vuVar.aNa && this.aMZ == vuVar.aMZ && this.aNg == vuVar.aNg && this.aNb == vuVar.aNb && this.aNd == vuVar.aNd && this.aNc == vuVar.aNc && this.aNf == vuVar.aNf && this.aNe == vuVar.aNe;
    }

    public int hashCode() {
        return (((((((((((((this.aMZ * 31) + this.aNa) * 31) + this.aNb) * 31) + this.aNc) * 31) + this.aNd) * 31) + this.aNe) * 31) + (this.aNf ? 1 : 0)) * 31) + this.aNg;
    }
}
