/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aev
 * 原始类名 : BitReaderBuffer
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aev.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.nio.ByteBuffer;

/* compiled from: BitReaderBuffer.java */
/* loaded from: classes3.dex */
public class BitReaderBuffer {
    private ByteBuffer aFQ;
    int bkV;
    int position;

    public aev(ByteBuffer byteBuffer) {
        this.aFQ = byteBuffer;
        this.bkV = byteBuffer.position();
    }

    public boolean IY() {
        return gK(1) == 1;
    }

    public int gK(int i) {
        int gK;
        int i2 = this.aFQ.get(this.bkV + (this.position / 8));
        if (i2 < 0) {
            i2 += 256;
        }
        int i3 = 8 - (this.position % 8);
        if (i <= i3) {
            gK = ((i2 << (this.position % 8)) & 255) >> ((this.position % 8) + (i3 - i));
            this.position += i;
        } else {
            int i4 = i - i3;
            gK = (gK(i3) << i4) + gK(i4);
        }
        ByteBuffer byteBuffer = this.aFQ;
        int i5 = this.bkV;
        double d = this.position;
        Double.isNaN(d);
        byteBuffer.position(i5 + ((int) Math.ceil(d / 8.0d)));
        return gK;
    }

    public int getPosition() {
        return this.position;
    }

    public int MT() {
        int i = 8 - (this.position % 8);
        if (i == 8) {
            i = 0;
        }
        gK(i);
        return i;
    }

    public int MU() {
        return (this.aFQ.limit() * 8) - this.position;
    }
}
