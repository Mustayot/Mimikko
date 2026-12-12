/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aml
 * 原始类名 : IdValueReader
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aml.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.ApkSignatureSchemeV2Verifier;
import java.io.File;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.nio.ByteBuffer;
import java.util.Arrays;
import java.util.Map;

/* compiled from: IdValueReader.java */
/* loaded from: classes3.dex */
public class IdValueReader {
    public static String a(File file, int i) {
        byte[] b;
        if (file != null && file.exists() && file.isFile() && (b = b(file, i)) != null) {
            try {
                if (b.length > 0) {
                    return new String(b, "UTF-8");
                }
            } catch (UnsupportedEncodingException e) {
                e.printStackTrace();
            }
        }
        return null;
    }

    public static byte[] b(File file, int i) {
        if (file == null || !file.exists() || !file.isFile()) {
            return null;
        }
        ByteBuffer c = c(file, i);
        System.out.println("getByteValueById , id = " + i + " , value = " + c);
        if (c != null) {
            return Arrays.copyOfRange(c.array(), c.arrayOffset() + c.position(), c.arrayOffset() + c.limit());
        }
        return null;
    }

    public static ByteBuffer c(File file, int i) {
        if (file == null || !file.exists() || !file.isFile()) {
            return null;
        }
        Map<Integer, ByteBuffer> K = K(file);
        System.out.println("getByteBufferValueById , destApk " + file.getAbsolutePath() + " IdValueMap = " + K);
        if (K != null) {
            return K.get(Integer.valueOf(i));
        }
        return null;
    }

    public static Map<Integer, ByteBuffer> K(File file) {
        if (file == null || !file.exists() || !file.isFile()) {
            return null;
        }
        try {
            return ame.Y(ame.G(file));
        } catch (amf.b unused) {
            System.out.println("APK : " + file.getAbsolutePath() + " not have apk signature block");
            return null;
        } catch (IOException e) {
            e.printStackTrace();
            return null;
        }
    }
}
