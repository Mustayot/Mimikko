/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.agr
 * 原始类名 : CAVLCWriter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/agr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.io.OutputStream;

/* compiled from: CAVLCWriter.java */
/* loaded from: classes3.dex */
public class CAVLCWriter extends BitstreamWriter {
    public agr(OutputStream outputStream) {
        super(outputStream);
    }

    public void b(int i, int i2, String str) throws IOException {
        age.print(String.valueOf(str) + "\t");
        h((long) i, i2);
        age.println("\t" + i);
    }

    public void hp(int i) throws IOException {
        int i2 = 0;
        int i3 = 0;
        int i4 = 0;
        while (true) {
            if (i3 >= 15) {
                break;
            }
            int i5 = (1 << i3) + i4;
            if (i < i5) {
                i2 = i3;
                break;
            } else {
                i3++;
                i4 = i5;
            }
        }
        h(0L, i2);
        ho(1);
        h(i - i4, i2);
    }

    public void k(int i, String str) throws IOException {
        age.print(String.valueOf(str) + "\t");
        hp(i);
        age.println("\t" + i);
    }

    public void l(int i, String str) throws IOException {
        age.print(String.valueOf(str) + "\t");
        hp(((i << 1) * (i < 0 ? -1 : 1)) + (i <= 0 ? 0 : 1));
        age.println("\t" + i);
    }

    public void c(boolean z, String str) throws IOException {
        age.print(String.valueOf(str) + "\t");
        ho(z ? 1 : 0);
        age.println("\t" + z);
    }

    public void aT(int i, int i2) throws IOException {
        h(i, i2);
    }

    public void a(long j, int i, String str) throws IOException {
        age.print(String.valueOf(str) + "\t");
        for (int i2 = 0; i2 < i; i2++) {
            ho(((int) (j >> ((i - i2) - 1))) & 1);
        }
        age.println("\t" + j);
    }

    public void Ow() throws IOException {
        ho(1);
        Ov();
        flush();
    }

    public void Ox() {
        throw new IllegalStateException("todo");
    }
}
