/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.agp
 * 原始类名 : CAVLCReader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/agp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.io.InputStream;

/* compiled from: CAVLCReader.java */
/* loaded from: classes3.dex */
public class CAVLCReader extends BitstreamReader {
    public agp(InputStream inputStream) throws IOException {
        super(inputStream);
    }

    public long i(int i, String str) throws IOException {
        long hk = hk(i);
        F(str, String.valueOf(hk));
        return hk;
    }

    private int Oq() throws IOException {
        int i = 0;
        while (Ok() == 0) {
            i++;
        }
        if (i <= 0) {
            return 0;
        }
        return (int) (((1 << i) - 1) + hk(i));
    }

    public int dc(String str) throws IOException {
        int Oq = Oq();
        F(str, String.valueOf(Oq));
        return Oq;
    }

    public int dd(String str) throws IOException {
        int Oq = Oq();
        int i = ((Oq >> 1) + (Oq & 1)) * ((r1 << 1) - 1);
        F(str, String.valueOf(i));
        return i;
    }

    public boolean de(String str) throws IOException {
        boolean z = Ok() != 0;
        F(str, z ? "1" : "0");
        return z;
    }

    public int j(int i, String str) throws IOException {
        return (int) i(i, str);
    }

    public byte[] hm(int i) throws IOException {
        byte[] bArr = new byte[i];
        for (int i2 = 0; i2 < i; i2++) {
            bArr[i2] = (byte) readByte();
        }
        return bArr;
    }

    public boolean Or() {
        throw new UnsupportedOperationException("Stan");
    }

    public int hn(int i) throws IOException {
        if (i > 1) {
            return Oq();
        }
        return (Ok() ^ (-1)) & 1;
    }

    public int Os() {
        throw new UnsupportedOperationException("Stan");
    }

    public int df(String str) throws IOException {
        return dc(str);
    }

    public Object a(agc agcVar, String str) throws IOException {
        Object value;
        do {
            agcVar = agcVar.hh(Ok());
            if (agcVar == null) {
                throw new RuntimeException("Illegal code");
            }
            value = agcVar.getValue();
        } while (value == null);
        F(str, value.toString());
        return value;
    }

    public int dg(String str) throws IOException {
        int i = 0;
        while (Ok() == 0) {
            i++;
        }
        F(str, String.valueOf(i));
        return i;
    }

    public void Ot() throws IOException {
        Ok();
        On();
    }

    private void F(String str, String str2) {
        StringBuilder sb = new StringBuilder();
        String valueOf = String.valueOf(ago.boI - this.boJ.length());
        int length = 8 - valueOf.length();
        sb.append("@" + valueOf);
        for (int i = 0; i < length; i++) {
            sb.append(' ');
        }
        sb.append(str);
        int length2 = (100 - sb.length()) - this.boJ.length();
        for (int i2 = 0; i2 < length2; i2++) {
            sb.append(' ');
        }
        sb.append(this.boJ);
        sb.append(" (" + str2 + ")");
        this.boJ.clear();
        age.println(sb.toString());
    }
}
