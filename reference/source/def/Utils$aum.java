/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aum
 * 原始类名 : Utils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aum.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;

/* compiled from: Utils.java */
/* loaded from: classes3.dex */
public class Utils {
    public static void b(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (Exception e) {
                bgl.e("Utils", "closeSilently", e);
            }
        }
    }

    public static byte[] w(InputStream inputStream) {
        ByteArrayOutputStream byteArrayOutputStream;
        try {
            try {
                byteArrayOutputStream = new ByteArrayOutputStream();
                try {
                    byte[] bArr = new byte[4096];
                    while (true) {
                        int read = inputStream.read(bArr);
                        if (read != -1) {
                            byteArrayOutputStream.write(bArr, 0, read);
                        } else {
                            byte[] byteArray = byteArrayOutputStream.toByteArray();
                            b(byteArrayOutputStream);
                            return byteArray;
                        }
                    }
                } catch (IOException e) {
                    e = e;
                    e.printStackTrace();
                    b(byteArrayOutputStream);
                    return null;
                }
            } catch (Throwable th) {
                th = th;
                b(null);
                throw th;
            }
        } catch (IOException e2) {
            e = e2;
            byteArrayOutputStream = null;
        } catch (Throwable th2) {
            th = th2;
            b(null);
            throw th;
        }
    }

    public static String eR(String str) {
        return auc.Yt().eR(str);
    }
}
