/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.afq
 * 原始类名 : UnknownEntry
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/afq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.nio.ByteBuffer;

/* compiled from: UnknownEntry.java */
/* loaded from: classes3.dex */
public class UnknownEntry extends GroupEntry {
    private ByteBuffer bal;
    private String type;

    public afq(String str) {
        this.type = str;
    }

    @Override // def.afk
    public String getType() {
        return this.type;
    }

    public ByteBuffer NJ() {
        return this.bal;
    }

    public void W(ByteBuffer byteBuffer) {
        this.bal = (ByteBuffer) byteBuffer.duplicate().rewind();
    }

    @Override // def.afk
    public void H(ByteBuffer byteBuffer) {
        this.bal = (ByteBuffer) byteBuffer.duplicate().rewind();
    }

    @Override // def.afk
    public ByteBuffer Ns() {
        return this.bal.duplicate();
    }

    public String toString() {
        ByteBuffer duplicate = this.bal.duplicate();
        duplicate.rewind();
        byte[] bArr = new byte[duplicate.limit()];
        duplicate.get(bArr);
        return "UnknownEntry{content=" + sk.z(bArr) + '}';
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        afq afqVar = (afq) obj;
        return this.bal == null ? afqVar.bal == null : this.bal.equals(afqVar.bal);
    }

    public int hashCode() {
        if (this.bal != null) {
            return this.bal.hashCode();
        }
        return 0;
    }
}
