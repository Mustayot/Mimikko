/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.afj
 * 原始类名 : CencSampleEncryptionInformationGroupEntry
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/afj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.nio.ByteBuffer;
import java.util.UUID;

/* compiled from: CencSampleEncryptionInformationGroupEntry.java */
/* loaded from: classes3.dex */
public class CencSampleEncryptionInformationGroupEntry extends GroupEntry {
    public static final String TYPE = "seig";
    private boolean blF;
    private byte blG;
    private UUID blH;

    @Override // def.afk
    public String getType() {
        return TYPE;
    }

    @Override // def.afk
    public void H(ByteBuffer byteBuffer) {
        this.blF = sm.o(byteBuffer) == 1;
        this.blG = (byte) sm.r(byteBuffer);
        byte[] bArr = new byte[16];
        byteBuffer.get(bArr);
        this.blH = ahh.O(bArr);
    }

    @Override // def.afk
    public ByteBuffer Ns() {
        ByteBuffer allocate = ByteBuffer.allocate(20);
        so.c(allocate, this.blF ? 1 : 0);
        if (this.blF) {
            so.f(allocate, this.blG);
            allocate.put(ahh.d(this.blH));
        } else {
            allocate.put(new byte[17]);
        }
        allocate.rewind();
        return allocate;
    }

    public boolean Nt() {
        return this.blF;
    }

    public void bS(boolean z) {
        this.blF = z;
    }

    public byte Nu() {
        return this.blG;
    }

    public void gY(int i) {
        this.blG = (byte) i;
    }

    public UUID Nv() {
        return this.blH;
    }

    public void b(UUID uuid) {
        this.blH = uuid;
    }

    public String toString() {
        return "CencSampleEncryptionInformationGroupEntry{isEncrypted=" + this.blF + ", ivSize=" + ((int) this.blG) + ", kid=" + this.blH + '}';
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        afj afjVar = (afj) obj;
        if (this.blF == afjVar.blF && this.blG == afjVar.blG) {
            return this.blH == null ? afjVar.blH == null : this.blH.equals(afjVar.blH);
        }
        return false;
    }

    public int hashCode() {
        return ((((this.blF ? 7 : 19) * 31) + this.blG) * 31) + (this.blH != null ? this.blH.hashCode() : 0);
    }
}
