/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.afh
 * 原始类名 : SLConfigDescriptor
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/afh.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;

/* compiled from: SLConfigDescriptor.java */
@aez(Nb = {6})
/* loaded from: classes3.dex */
public class SLConfigDescriptor extends BaseDescriptor {
    int blE;

    public int ML() {
        return 3;
    }

    public int Nr() {
        return this.blE;
    }

    public void gX(int i) {
        this.blE = i;
    }

    @Override // def.aeu
    public void V(ByteBuffer byteBuffer) throws IOException {
        this.blE = sm.r(byteBuffer);
    }

    public ByteBuffer MM() {
        ByteBuffer allocate = ByteBuffer.allocate(3);
        so.f(allocate, 6);
        so.f(allocate, 1);
        so.f(allocate, this.blE);
        return allocate;
    }

    @Override // def.aeu
    public String toString() {
        return "SLConfigDescriptor{predefined=" + this.blE + '}';
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return obj != null && getClass() == obj.getClass() && this.blE == ((afh) obj).blE;
    }

    public int hashCode() {
        return this.blE;
    }
}
