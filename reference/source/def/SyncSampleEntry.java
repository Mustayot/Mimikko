/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bmy
 * 原始类名 : SyncSampleEntry
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bmy.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.nio.ByteBuffer;

/* compiled from: SyncSampleEntry.java */
/* loaded from: classes3.dex */
public class SyncSampleEntry extends GroupEntry {
    public static final String TYPE = "sync";
    int aNp;
    int bfu;

    @Override // def.afk
    public String getType() {
        return TYPE;
    }

    @Override // def.afk
    public void H(ByteBuffer byteBuffer) {
        int r = sm.r(byteBuffer);
        this.aNp = (r & 192) >> 6;
        this.bfu = r & 63;
    }

    @Override // def.afk
    public ByteBuffer Ns() {
        ByteBuffer allocate = ByteBuffer.allocate(1);
        so.f(allocate, this.bfu + (this.aNp << 6));
        return (ByteBuffer) allocate.rewind();
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        bmy bmyVar = (bmy) obj;
        return this.bfu == bmyVar.bfu && this.aNp == bmyVar.aNp;
    }

    public int hashCode() {
        return (this.aNp * 31) + this.bfu;
    }

    public int Dd() {
        return this.aNp;
    }

    public void dz(int i) {
        this.aNp = i;
    }

    public int aEb() {
        return this.bfu;
    }

    public void pU(int i) {
        this.bfu = i;
    }

    public String toString() {
        return "SyncSampleEntry{reserved=" + this.aNp + ", nalUnitType=" + this.bfu + '}';
    }
}
