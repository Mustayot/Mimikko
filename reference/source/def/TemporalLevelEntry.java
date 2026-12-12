/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.afp
 * 原始类名 : TemporalLevelEntry
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/afp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.nio.ByteBuffer;

/* compiled from: TemporalLevelEntry.java */
/* loaded from: classes3.dex */
public class TemporalLevelEntry extends GroupEntry {
    public static final String TYPE = "tele";
    private short bii;
    private boolean blV;

    @Override // def.afk
    public String getType() {
        return TYPE;
    }

    public boolean NI() {
        return this.blV;
    }

    public void bT(boolean z) {
        this.blV = z;
    }

    @Override // def.afk
    public void H(ByteBuffer byteBuffer) {
        this.blV = (byteBuffer.get() & byx.MIN_VALUE) == 128;
    }

    @Override // def.afk
    public ByteBuffer Ns() {
        ByteBuffer allocate = ByteBuffer.allocate(1);
        allocate.put((byte) (this.blV ? 128 : 0));
        allocate.rewind();
        return allocate;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        afp afpVar = (afp) obj;
        return this.blV == afpVar.blV && this.bii == afpVar.bii;
    }

    public int hashCode() {
        return ((this.blV ? 1 : 0) * 31) + this.bii;
    }

    public String toString() {
        return "TemporalLevelEntry{levelIndependentlyDecodable=" + this.blV + '}';
    }
}
