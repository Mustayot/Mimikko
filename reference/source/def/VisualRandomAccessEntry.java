/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.afr
 * 原始类名 : VisualRandomAccessEntry
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/afr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.nio.ByteBuffer;

/* compiled from: VisualRandomAccessEntry.java */
/* loaded from: classes3.dex */
public class VisualRandomAccessEntry extends GroupEntry {
    public static final String TYPE = "rap ";
    private boolean blW;
    private short blX;

    @Override // def.afk
    public String getType() {
        return TYPE;
    }

    public boolean NK() {
        return this.blW;
    }

    public void bU(boolean z) {
        this.blW = z;
    }

    public short NL() {
        return this.blX;
    }

    public void m(short s) {
        this.blX = s;
    }

    @Override // def.afk
    public void H(ByteBuffer byteBuffer) {
        byte b = byteBuffer.get();
        this.blW = (b & byx.MIN_VALUE) == 128;
        this.blX = (short) (b & byx.MAX_VALUE);
    }

    @Override // def.afk
    public ByteBuffer Ns() {
        ByteBuffer allocate = ByteBuffer.allocate(1);
        allocate.put((byte) ((this.blW ? 128 : 0) | (this.blX & 127)));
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
        afr afrVar = (afr) obj;
        return this.blX == afrVar.blX && this.blW == afrVar.blW;
    }

    public int hashCode() {
        return ((this.blW ? 1 : 0) * 31) + this.blX;
    }

    public String toString() {
        return "VisualRandomAccessEntry{numLeadingSamplesKnown=" + this.blW + ", numLeadingSamples=" + ((int) this.blX) + '}';
    }
}
