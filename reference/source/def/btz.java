/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.btz
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/btz.smali
 * ========================================================================= */
package def;

import android.util.Log;
import java.io.OutputStream;
import java.io.PrintStream;

/* loaded from: classes3.dex */
public class btz {
    static boolean a = true;

    private static class a extends OutputStream {
        boolean b;
        PrintStream dMr;

        public a(PrintStream printStream, boolean z) {
            this.dMr = printStream;
            this.b = z;
        }

        @Override // java.io.OutputStream
        public void write(int i) {
            this.dMr.write(i);
            if (this.b) {
                StringBuilder sb = new StringBuilder();
                sb.append((char) i);
                Log.e("System.err", sb.toString());
            } else {
                StringBuilder sb2 = new StringBuilder();
                sb2.append((char) i);
                Log.v("System.out", sb2.toString());
            }
        }

        @Override // java.io.OutputStream
        public void write(byte[] bArr) {
            write(bArr, 0, bArr.length);
        }

        @Override // java.io.OutputStream
        public void write(byte[] bArr, int i, int i2) {
            this.dMr.write(bArr);
            String str = new String(bArr, i, i2);
            if (this.b) {
                Log.e("Sys.err", str);
            } else {
                Log.v("Sys.out", str);
            }
        }
    }

    public static void a() {
        if (a) {
            a = false;
            System.setErr(new PrintStream(new a(System.err, true)));
            System.setOut(new PrintStream(new a(System.out, false)));
        }
    }

    public static void a(String str, Object... objArr) {
        Log.i("Live2D", str);
    }
}
