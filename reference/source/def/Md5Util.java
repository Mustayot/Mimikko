/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bhb
 * 原始类名 : Md5Util
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bhb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.Nullable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.PrintStream;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/* compiled from: Md5Util.java */
/* loaded from: classes3.dex */
public class Md5Util {
    private static final char[] cTd = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f'};
    private static final String cTe = "0123456789abcdef";
    private static final String cTf = "MD5";

    @Nullable
    public static String im(String str) {
        try {
            MessageDigest messageDigest = MessageDigest.getInstance(cTf);
            messageDigest.update(str.getBytes());
            return ab(messageDigest.digest());
        } catch (NoSuchAlgorithmException unused) {
            System.out.println("没有这个加密算法请检查JDK版本");
            return null;
        }
    }

    @Nullable
    public static String ab(File file) {
        FileInputStream fileInputStream;
        FileInputStream fileInputStream2 = null;
        if (file != null) {
            try {
                try {
                    if (file.isFile()) {
                        try {
                            MessageDigest messageDigest = MessageDigest.getInstance(cTf);
                            fileInputStream = new FileInputStream(file);
                            try {
                                byte[] bArr = new byte[4096];
                                while (true) {
                                    int read = fileInputStream.read(bArr);
                                    if (read == -1) {
                                        String ab = ab(messageDigest.digest());
                                        fileInputStream.close();
                                        return ab;
                                    }
                                    messageDigest.update(bArr, 0, read);
                                }
                            } catch (FileNotFoundException unused) {
                                System.err.println("找不到文件");
                                if (fileInputStream != null) {
                                    fileInputStream.close();
                                }
                                return null;
                            } catch (IOException unused2) {
                                System.err.println("IO异常");
                                if (fileInputStream != null) {
                                    fileInputStream.close();
                                }
                                return null;
                            } catch (NoSuchAlgorithmException unused3) {
                                System.err.println("无MD5加密方法");
                                if (fileInputStream != null) {
                                    fileInputStream.close();
                                }
                                return null;
                            }
                        } catch (FileNotFoundException unused4) {
                            fileInputStream = null;
                        } catch (IOException unused5) {
                            fileInputStream = null;
                        } catch (NoSuchAlgorithmException unused6) {
                            fileInputStream = null;
                        } catch (Throwable th) {
                            th = th;
                            if (0 != 0) {
                                fileInputStream2.close();
                            }
                            throw th;
                        }
                    }
                } catch (Throwable th2) {
                    th = th2;
                }
            } catch (IOException unused7) {
                System.err.println("IO异常");
                return null;
            }
        }
        PrintStream printStream = System.err;
        StringBuilder sb = new StringBuilder();
        sb.append("文件不存在!");
        String str = file;
        if (file != null) {
            str = file.getAbsolutePath();
        }
        sb.append((Object) str);
        printStream.println(sb.toString());
        return null;
    }

    @Nullable
    public static String in(String str) {
        return ab(new File(str));
    }

    private static String ab(byte[] bArr) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < bArr.length; i++) {
            sb.append(cTd[(bArr[i] >>> 4) & 15]);
            sb.append(cTd[bArr[i] & com.umeng.commonsdk.proguard.ar.m]);
        }
        return sb.toString();
    }

    private static byte[] io(String str) {
        if (ij(str)) {
            throw new IllegalArgumentException("this hexString must not be empty");
        }
        String lowerCase = str.toLowerCase();
        byte[] bArr = new byte[lowerCase.length() / 2];
        char[] charArray = lowerCase.toCharArray();
        for (int i = 0; i < bArr.length; i++) {
            int i2 = i * 2;
            bArr[i] = (byte) (((cTe.indexOf(charArray[i2]) << 4) + cTe.indexOf(charArray[i2 + 1])) & 255);
        }
        return bArr;
    }

    private static boolean ij(String str) {
        return str == null || str.length() == 0;
    }
}
