/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.agq
 * 原始类名 : BitstreamWriter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/agq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.io.OutputStream;

/* compiled from: BitstreamWriter.java */
/* loaded from: classes3.dex */
public class BitstreamWriter {
    private final OutputStream boK;
    private int[] boL = new int[8];
    private int boM;

    public agq(OutputStream outputStream) {
        this.boK = outputStream;
    }

    public void flush() throws IOException {
        for (int i = this.boM; i < 8; i++) {
            this.boL[i] = 0;
        }
        this.boM = 0;
        Ou();
    }

    private void Ou() throws IOException {
        this.boK.write((this.boL[0] << 7) | (this.boL[1] << 6) | (this.boL[2] << 5) | (this.boL[3] << 4) | (this.boL[4] << 3) | (this.boL[5] << 2) | (this.boL[6] << 1) | this.boL[7]);
    }

    public void ho(int i) throws IOException {
        age.print(i);
        if (this.boM == 8) {
            this.boM = 0;
            Ou();
        }
        int[] iArr = this.boL;
        int i2 = this.boM;
        this.boM = i2 + 1;
        iArr[i2] = i;
    }

    public void h(long j, int i) throws IOException {
        for (int i2 = 0; i2 < i; i2++) {
            ho(((int) (j >> ((i - i2) - 1))) & 1);
        }
    }

    public void Ov() throws IOException {
        h(0L, 8 - this.boM);
    }

    public void writeByte(int i) throws IOException {
        this.boK.write(i);
    }
}
