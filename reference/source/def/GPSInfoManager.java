/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.asm
 * 原始类名 : GPSInfoManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/asm.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.text.TextUtils;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;

/* compiled from: GPSInfoManager.java */
/* loaded from: classes3.dex */
public final class GPSInfoManager {
    private static asm bGm;
    private String b = null;

    private asm() {
    }

    public static synchronized asm WH() {
        asm asmVar;
        synchronized (asm.class) {
            if (bGm == null) {
                bGm = new GPSInfoManager();
            }
            asmVar = bGm;
        }
        return asmVar;
    }

    private void c() {
        try {
            StringBuilder sb = new StringBuilder();
            sb.append(asf.j());
            sb.append("a.dat");
            this.b = sb.toString();
            File parentFile = new File(this.b).getParentFile();
            if (!parentFile.exists()) {
                parentFile.mkdirs();
            }
            sb.delete(0, sb.length());
        } catch (Throwable th) {
            asj.b(th, "GPSInfoManager", "getFilePath");
        }
    }

    public final synchronized asl WI() {
        asl aslVar;
        FileInputStream fileInputStream;
        DataInputStream dataInputStream;
        DataInputStream dataInputStream2 = null;
        dataInputStream2 = null;
        dataInputStream2 = null;
        dataInputStream2 = null;
        FileInputStream fileInputStream2 = null;
        dataInputStream2 = null;
        if (!asf.i()) {
            return null;
        }
        try {
            c();
            try {
                try {
                    if (TextUtils.isEmpty(this.b)) {
                        dataInputStream = null;
                        aslVar = null;
                    } else {
                        File file = new File(this.b);
                        if (!file.exists()) {
                            return null;
                        }
                        aslVar = new GPSInfo();
                        try {
                            fileInputStream = new FileInputStream(file);
                            try {
                                try {
                                    dataInputStream = new DataInputStream(fileInputStream);
                                } catch (Throwable th) {
                                    th = th;
                                }
                            } catch (Throwable th2) {
                                th = th2;
                            }
                        } catch (Throwable th3) {
                            th = th3;
                            fileInputStream = null;
                        }
                        try {
                            aslVar.a = dataInputStream.readDouble();
                            aslVar.b = dataInputStream.readFloat();
                            aslVar.c = dataInputStream.readLong();
                            fileInputStream2 = fileInputStream;
                        } catch (Throwable th4) {
                            dataInputStream2 = dataInputStream;
                            th = th4;
                            if (dataInputStream2 != null) {
                                try {
                                    dataInputStream2.close();
                                } catch (Throwable unused) {
                                    throw th;
                                }
                            }
                            if (fileInputStream != null) {
                                fileInputStream.close();
                            }
                            throw th;
                        }
                    }
                    if (dataInputStream != null) {
                        dataInputStream.close();
                    }
                    if (fileInputStream2 != null) {
                        fileInputStream2.close();
                    }
                } catch (Throwable th5) {
                    th = th5;
                    fileInputStream = null;
                }
            } catch (Throwable th6) {
                th = th6;
                aslVar = null;
                fileInputStream = null;
            }
        } catch (Throwable unused2) {
        }
        return aslVar;
    }

    public final synchronized void a(asl aslVar) {
        FileOutputStream fileOutputStream;
        DataOutputStream dataOutputStream;
        if (!asf.i()) {
            return;
        }
        c();
        DataOutputStream dataOutputStream2 = null;
        try {
            if (TextUtils.isEmpty(this.b)) {
                fileOutputStream = null;
            } else {
                File file = new File(this.b);
                if (file.exists()) {
                    file.delete();
                    file.createNewFile();
                }
                fileOutputStream = new FileOutputStream(file);
                try {
                    try {
                        dataOutputStream = new DataOutputStream(fileOutputStream);
                    } catch (Throwable th) {
                        th = th;
                    }
                } catch (Throwable th2) {
                    th = th2;
                }
                try {
                    dataOutputStream.writeDouble(aslVar.a);
                    dataOutputStream.writeFloat(aslVar.b);
                    dataOutputStream.writeLong(aslVar.c);
                    dataOutputStream.flush();
                    dataOutputStream2 = dataOutputStream;
                } catch (Throwable th3) {
                    th = th3;
                    dataOutputStream2 = dataOutputStream;
                    th.printStackTrace();
                    if (dataOutputStream2 != null) {
                        try {
                            dataOutputStream2.close();
                        } catch (Throwable unused) {
                            return;
                        }
                    }
                    if (fileOutputStream != null) {
                        fileOutputStream.close();
                    }
                    return;
                }
            }
            if (dataOutputStream2 != null) {
                try {
                    dataOutputStream2.close();
                } catch (Throwable unused2) {
                }
            }
            if (fileOutputStream != null) {
                fileOutputStream.close();
            }
        } catch (Throwable th4) {
            th = th4;
            fileOutputStream = null;
        }
    }
}
