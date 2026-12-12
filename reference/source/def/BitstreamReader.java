/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ago
 * 原始类名 : BitstreamReader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ago.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.io.InputStream;

/* compiled from: BitstreamReader.java */
/* loaded from: classes3.dex */
public class BitstreamReader {
    protected static int boI;
    private InputStream aEU;
    private int boF;
    private int boG;
    int boH;
    protected agd boJ = new CharCache(50);

    public void close() throws IOException {
    }

    public ago(InputStream inputStream) throws IOException {
        this.aEU = inputStream;
        this.boF = inputStream.read();
        this.boG = inputStream.read();
    }

    public boolean IY() throws IOException {
        return Ok() == 1;
    }

    public int Ok() throws IOException {
        if (this.boH == 8) {
            advance();
            if (this.boF == -1) {
                return -1;
            }
        }
        int i = (this.boF >> (7 - this.boH)) & 1;
        this.boH++;
        this.boJ.append(i == 0 ? '0' : '1');
        boI++;
        return i;
    }

    public long hk(int i) throws IOException {
        if (i > 64) {
            throw new IllegalArgumentException("Can not readByte more then 64 bit");
        }
        long j = 0;
        for (int i2 = 0; i2 < i; i2++) {
            j = (j << 1) | Ok();
        }
        return j;
    }

    private void advance() throws IOException {
        this.boF = this.boG;
        this.boG = this.aEU.read();
        this.boH = 0;
    }

    public int readByte() throws IOException {
        if (this.boH > 0) {
            advance();
        }
        int i = this.boF;
        advance();
        return i;
    }

    public boolean Ol() throws IOException {
        if (this.boH == 8) {
            advance();
        }
        int i = 1 << ((8 - this.boH) - 1);
        return (this.boF == -1 || (this.boG == -1 && ((((i << 1) - 1) & this.boF) == i))) ? false : true;
    }

    public long Om() {
        return (boI * 8) + (this.boH % 8);
    }

    public long On() throws IOException {
        return hk(8 - this.boH);
    }

    public int hl(int i) throws IOException {
        if (i > 8) {
            throw new IllegalArgumentException("N should be less then 8");
        }
        if (this.boH == 8) {
            advance();
            if (this.boF == -1) {
                return -1;
            }
        }
        int[] iArr = new int[16 - this.boH];
        int i2 = this.boH;
        int i3 = 0;
        while (i2 < 8) {
            iArr[i3] = (this.boF >> (7 - i2)) & 1;
            i2++;
            i3++;
        }
        int i4 = 0;
        while (i4 < 8) {
            iArr[i3] = (this.boG >> (7 - i4)) & 1;
            i4++;
            i3++;
        }
        int i5 = 0;
        for (int i6 = 0; i6 < i; i6++) {
            i5 = (i5 << 1) | iArr[i6];
        }
        return i5;
    }

    public boolean Oo() {
        return this.boH % 8 == 0;
    }

    public int Op() {
        return this.boH;
    }
}
