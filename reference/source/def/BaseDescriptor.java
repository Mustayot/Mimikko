/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aeu
 * 原始类名 : BaseDescriptor
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aeu.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;

/* compiled from: BaseDescriptor.java */
@aez(Nb = {0})
/* loaded from: classes3.dex */
public abstract class BaseDescriptor {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    int bkT;
    int bkU;
    int tag;

    public abstract void V(ByteBuffer byteBuffer) throws IOException;

    public int getTag() {
        return this.tag;
    }

    public int getSize() {
        return this.bkT + 1 + this.bkU;
    }

    public int MR() {
        return this.bkT;
    }

    public int MS() {
        return this.bkU;
    }

    public final void e(int i, ByteBuffer byteBuffer) throws IOException {
        this.tag = i;
        int r = sm.r(byteBuffer);
        this.bkT = r & 127;
        int i2 = 1;
        while ((r >>> 7) == 1) {
            r = sm.r(byteBuffer);
            i2++;
            this.bkT = (this.bkT << 7) | (r & 127);
        }
        this.bkU = i2;
        ByteBuffer slice = byteBuffer.slice();
        slice.limit(this.bkT);
        V(slice);
        byteBuffer.position(byteBuffer.position() + this.bkT);
    }

    public String toString() {
        return "BaseDescriptor{tag=" + this.tag + ", sizeOfInstance=" + this.bkT + '}';
    }
}
