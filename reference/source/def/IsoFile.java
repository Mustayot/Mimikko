/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.sl
 * 原始类名 : IsoFile
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/sl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.Closeable;
import java.io.File;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.nio.channels.WritableByteChannel;

/* compiled from: IsoFile.java */
@aaw
/* loaded from: classes.dex */
public class IsoFile extends BasicContainer implements Closeable {
    private static ahc aKg = ahc.T(sl.class);

    public sl(String str) throws IOException {
        this(new FileDataSourceImpl(new File(str)));
    }

    public sl(aap aapVar) throws IOException {
        this(aapVar, new PropertyBoxParserImpl(new String[0]));
    }

    public sl(aap aapVar, si siVar) throws IOException {
        a(aapVar, aapVar.size(), siVar);
    }

    public static byte[] bk(String str) {
        byte[] bArr = new byte[4];
        if (str != null) {
            for (int i = 0; i < Math.min(4, str.length()); i++) {
                bArr[i] = (byte) str.charAt(i);
            }
        }
        return bArr;
    }

    public static String A(byte[] bArr) {
        byte[] bArr2 = new byte[4];
        if (bArr != null) {
            System.arraycopy(bArr, 0, bArr2, 0, Math.min(bArr.length, 4));
        }
        try {
            return new String(bArr2, "ISO-8859-1");
        } catch (UnsupportedEncodingException e) {
            throw new Error("Required character encoding is missing", e);
        }
    }

    public long getSize() {
        return JE();
    }

    public tz BP() {
        for (sv svVar : Ch()) {
            if (svVar instanceof MovieBox) {
                return (tz) svVar;
            }
        }
        return null;
    }

    public void a(WritableByteChannel writableByteChannel) throws IOException {
        b(writableByteChannel);
    }

    @Override // def.aao, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.aND.close();
    }

    @Override // def.aao
    public String toString() {
        return "model(" + this.aND.toString() + ")";
    }
}
