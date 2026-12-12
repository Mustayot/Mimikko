/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aew
 * 原始类名 : BitWriterBuffer
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aew.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.v4.view.InputDeviceCompat;
import java.nio.ByteBuffer;

/* compiled from: BitWriterBuffer.java */
/* loaded from: classes3.dex */
public class BitWriterBuffer {
    static final /* synthetic */ boolean $assertionsDisabled = false;
    private ByteBuffer aFQ;
    int bkV;
    int position = 0;

    public aew(ByteBuffer byteBuffer) {
        this.aFQ = byteBuffer;
        this.bkV = byteBuffer.position();
    }

    public void aS(int i, int i2) {
        int i3 = 8 - (this.position % 8);
        if (i2 <= i3) {
            int i4 = this.aFQ.get(this.bkV + (this.position / 8));
            if (i4 < 0) {
                i4 += 256;
            }
            int i5 = i4 + (i << (i3 - i2));
            ByteBuffer byteBuffer = this.aFQ;
            int i6 = this.bkV + (this.position / 8);
            if (i5 > 127) {
                i5 += InputDeviceCompat.SOURCE_ANY;
            }
            byteBuffer.put(i6, (byte) i5);
            this.position += i2;
        } else {
            int i7 = i2 - i3;
            aS(i >> i7, i3);
            aS(i & ((1 << i7) - 1), i7);
        }
        this.aFQ.position(this.bkV + (this.position / 8) + (this.position % 8 <= 0 ? 0 : 1));
    }
}
