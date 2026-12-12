/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.arb
 * 原始类名 : Utils
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/arb.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import com.alibaba.sdk.android.oss.common.OSSConstants;
import def.DiskLruCache;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.Date;
import java.util.Random;

/* compiled from: Utils.java */
/* loaded from: classes3.dex */
public class Utils {
    public static String a() {
        return asy.a(new Date().getTime());
    }

    public static String a(String str, String str2, int i, String str3, String str4) {
        StringBuffer stringBuffer = new StringBuffer();
        stringBuffer.append(str);
        stringBuffer.append(",\"timestamp\":\"");
        stringBuffer.append(str2);
        stringBuffer.append("\",\"et\":\"");
        stringBuffer.append(i);
        stringBuffer.append("\",\"classname\":\"");
        stringBuffer.append(str3);
        stringBuffer.append("\",");
        stringBuffer.append("\"detail\":\"");
        stringBuffer.append(str4);
        stringBuffer.append("\"");
        return stringBuffer.toString();
    }

    /* JADX WARN: Removed duplicated region for block: B:44:0x0061 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static void a(Context context, long j, String str) {
        Throwable th;
        FileOutputStream fileOutputStream;
        IOException e;
        FileNotFoundException e2;
        File file = new File(atc.a(context, str));
        if (!file.getParentFile().exists()) {
            file.getParentFile().mkdirs();
        }
        FileOutputStream fileOutputStream2 = null;
        try {
            try {
                fileOutputStream = new FileOutputStream(file);
                try {
                    fileOutputStream.write(asy.a(String.valueOf(j)));
                    try {
                        fileOutputStream.close();
                    } catch (Throwable th2) {
                        th2.printStackTrace();
                    }
                } catch (FileNotFoundException e3) {
                    e2 = e3;
                    e2.printStackTrace();
                    if (fileOutputStream != null) {
                        try {
                            fileOutputStream.close();
                        } catch (Throwable th3) {
                            th3.printStackTrace();
                        }
                    }
                } catch (IOException e4) {
                    e = e4;
                    e.printStackTrace();
                    if (fileOutputStream != null) {
                        try {
                            fileOutputStream.close();
                        } catch (Throwable th4) {
                            th4.printStackTrace();
                        }
                    }
                }
            } catch (Throwable th5) {
                th = th5;
                if (0 != 0) {
                    try {
                        fileOutputStream2.close();
                    } catch (Throwable th6) {
                        th6.printStackTrace();
                    }
                }
                throw th;
            }
        } catch (FileNotFoundException e5) {
            fileOutputStream = null;
            e2 = e5;
        } catch (IOException e6) {
            fileOutputStream = null;
            e = e6;
        } catch (Throwable th7) {
            th = th7;
            if (0 != 0) {
            }
            throw th;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v0, types: [android.content.Context] */
    /* JADX WARN: Type inference failed for: r4v13, types: [def.aqm] */
    /* JADX WARN: Type inference failed for: r4v2 */
    /* JADX WARN: Type inference failed for: r4v3 */
    /* JADX WARN: Type inference failed for: r4v4 */
    /* JADX WARN: Type inference failed for: r4v5, types: [def.aqm] */
    /* JADX WARN: Type inference failed for: r4v7, types: [def.aqm] */
    /* JADX WARN: Type inference failed for: r4v9 */
    public static void a(Context context, String str, int i, byte[] bArr) {
        aqm.a eg;
        OutputStream iW;
        if (bArr == null || bArr.length == 0) {
            return;
        }
        synchronized (arb.class) {
            Random random = new Random();
            OutputStream outputStream = null;
            try {
                try {
                    context = aqm.b(new File(atc.a(context, str)), 1, 1, OSSConstants.MIN_PART_SIZE_LIMIT);
                    try {
                        eg = context.eg(Integer.toString(random.nextInt(100)) + Long.toString(System.nanoTime()));
                        iW = eg.iW(0);
                    } catch (Throwable th) {
                        th = th;
                    }
                } catch (Throwable th2) {
                    th = th2;
                }
                try {
                    iW.write(bArr);
                    eg.a();
                    context.b();
                    if (iW != null) {
                        try {
                            iW.close();
                        } catch (Throwable th3) {
                            th3.printStackTrace();
                        }
                    }
                    if (context != 0) {
                        try {
                            context.close();
                        } catch (Throwable th4) {
                            th = th4;
                            th.printStackTrace();
                        }
                    }
                } catch (Throwable th5) {
                    th = th5;
                    outputStream = iW;
                    atb.b(th, "Statistics.Utils", "writeToDiskLruCache");
                    if (outputStream != null) {
                        try {
                            outputStream.close();
                        } catch (Throwable th6) {
                            th6.printStackTrace();
                        }
                    }
                    if (context != 0) {
                        try {
                            context.close();
                        } catch (Throwable th7) {
                            th = th7;
                            th.printStackTrace();
                        }
                    }
                }
            } catch (Throwable th8) {
                th = th8;
                context = 0;
            }
        }
    }

    static byte[] a(aqm aqmVar, String str) {
        aqm.b bVar;
        byte[] bArr = new byte[0];
        InputStream inputStream = null;
        try {
            bVar = aqmVar.ef(str);
            if (bVar == null) {
                if (bVar != null) {
                    try {
                        bVar.close();
                    } catch (Throwable th) {
                        th.printStackTrace();
                    }
                }
                return bArr;
            }
            try {
                try {
                    InputStream iX = bVar.iX(0);
                    if (iX == null) {
                        if (iX != null) {
                            try {
                                iX.close();
                            } catch (Throwable th2) {
                                th2.printStackTrace();
                            }
                        }
                        if (bVar != null) {
                            try {
                                bVar.close();
                            } catch (Throwable th3) {
                                th3.printStackTrace();
                            }
                        }
                        return bArr;
                    }
                    try {
                        try {
                            byte[] bArr2 = new byte[iX.available()];
                            try {
                                iX.read(bArr2);
                                aqmVar.c(str);
                                if (iX != null) {
                                    try {
                                        iX.close();
                                    } catch (Throwable th4) {
                                        th4.printStackTrace();
                                    }
                                }
                                if (bVar != null) {
                                    try {
                                        bVar.close();
                                    } catch (Throwable th5) {
                                        th5.printStackTrace();
                                    }
                                }
                                return bArr2;
                            } catch (Throwable th6) {
                                th = th6;
                                bArr = bArr2;
                                inputStream = iX;
                                atb.b(th, "Utils", "readSingleLog");
                                if (inputStream != null) {
                                    try {
                                        inputStream.close();
                                    } catch (Throwable th7) {
                                        th7.printStackTrace();
                                    }
                                }
                                if (bVar != null) {
                                    try {
                                        bVar.close();
                                    } catch (Throwable th8) {
                                        th8.printStackTrace();
                                    }
                                }
                                return bArr;
                            }
                        } catch (Throwable th9) {
                            th = th9;
                            inputStream = iX;
                            if (inputStream != null) {
                                try {
                                    inputStream.close();
                                } catch (Throwable th10) {
                                    th10.printStackTrace();
                                }
                            }
                            if (bVar == null) {
                                throw th;
                            }
                            try {
                                bVar.close();
                                throw th;
                            } catch (Throwable th11) {
                                th11.printStackTrace();
                                throw th;
                            }
                        }
                    } catch (Throwable th12) {
                        th = th12;
                    }
                } catch (Throwable th13) {
                    th = th13;
                }
            } catch (Throwable th14) {
                th = th14;
            }
        } catch (Throwable th15) {
            th = th15;
            bVar = null;
        }
    }

    public static long b(Context context, String str) {
        FileInputStream fileInputStream;
        Throwable th;
        IOException e;
        FileNotFoundException e2;
        File file = new File(atc.a(context, str));
        if (!file.exists()) {
            return 0L;
        }
        try {
        } catch (Throwable th2) {
            th = th2;
        }
        try {
            try {
                fileInputStream = new FileInputStream(file);
            } catch (Throwable th3) {
                th3.printStackTrace();
                return 0L;
            }
            try {
                byte[] bArr = new byte[fileInputStream.available()];
                fileInputStream.read(bArr);
                long parseLong = Long.parseLong(asy.a(bArr));
                try {
                    fileInputStream.close();
                } catch (Throwable th4) {
                    th4.printStackTrace();
                }
                return parseLong;
            } catch (FileNotFoundException e3) {
                e2 = e3;
                atb.b(e2, "StatisticsManager", "getUpdateTime");
                if (fileInputStream != null) {
                    fileInputStream.close();
                }
                return 0L;
            } catch (IOException e4) {
                e = e4;
                atb.b(e, "StatisticsManager", "getUpdateTime");
                if (fileInputStream != null) {
                    fileInputStream.close();
                }
                return 0L;
            } catch (Throwable th5) {
                th = th5;
                atb.b(th, "StatisticsManager", "getUpdateTime");
                try {
                    if (file.exists()) {
                        file.delete();
                    }
                } catch (Throwable th6) {
                    th6.printStackTrace();
                }
                if (fileInputStream != null) {
                    fileInputStream.close();
                }
                return 0L;
            }
        } catch (FileNotFoundException e5) {
            fileInputStream = null;
            e2 = e5;
        } catch (IOException e6) {
            fileInputStream = null;
            e = e6;
        } catch (Throwable th7) {
            fileInputStream = null;
            th = th7;
            if (fileInputStream != null) {
                try {
                    fileInputStream.close();
                } catch (Throwable th8) {
                    th8.printStackTrace();
                }
            }
            throw th;
        }
    }

    public static byte[] b(Context context, String str, int i) {
        aqm aqmVar;
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        byte[] bArr = new byte[0];
        String a = atc.a(context, str);
        aqm aqmVar2 = null;
        try {
            try {
                try {
                    aqmVar = aqm.b(new File(a), 1, 1, OSSConstants.MIN_PART_SIZE_LIMIT);
                } catch (Throwable th) {
                    th.printStackTrace();
                    return bArr;
                }
            } catch (IOException e) {
                e = e;
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (Throwable th3) {
            th = th3;
            aqmVar = null;
        }
        try {
            File file = new File(a);
            if (file.exists()) {
                for (String str2 : file.list()) {
                    if (str2.contains(".0")) {
                        byteArrayOutputStream.write(a(aqmVar, str2.split("\\.")[0]));
                    }
                }
            }
            byte[] byteArray = byteArrayOutputStream.toByteArray();
            try {
                byteArrayOutputStream.close();
            } catch (IOException e2) {
                e2.printStackTrace();
            }
            if (aqmVar == null) {
                return byteArray;
            }
            try {
                aqmVar.close();
                return byteArray;
            } catch (Throwable th4) {
                th4.printStackTrace();
                return byteArray;
            }
        } catch (IOException e3) {
            e = e3;
            aqmVar2 = aqmVar;
            atb.b(e, "Statistics.Utils", "getContent");
            try {
                byteArrayOutputStream.close();
            } catch (IOException e4) {
                e4.printStackTrace();
            }
            if (aqmVar2 != null) {
                aqmVar2.close();
            }
            return bArr;
        } catch (Throwable th5) {
            th = th5;
            aqmVar2 = aqmVar;
            atb.b(th, "Statistics.Utils", "getContent");
            try {
                byteArrayOutputStream.close();
            } catch (IOException e5) {
                e5.printStackTrace();
            }
            if (aqmVar2 != null) {
                aqmVar2.close();
            }
            return bArr;
        }
    }

    public static String g(Context context, ast astVar) {
        StringBuilder sb = new StringBuilder();
        try {
            String e = asv.e(context);
            sb.append("\"sim\":\"");
            sb.append(e);
            sb.append("\",\"sdkversion\":\"");
            sb.append(astVar.c());
            sb.append("\",\"product\":\"");
            sb.append(astVar.a());
            sb.append("\",\"ed\":\"");
            sb.append(astVar.d());
            sb.append("\",\"nt\":\"");
            sb.append(asv.c(context));
            sb.append("\",\"np\":\"");
            sb.append(asv.a(context));
            sb.append("\",\"mnc\":\"");
            sb.append(asv.b(context));
            sb.append("\",\"ant\":\"");
            sb.append(asv.ca(context));
            sb.append("\"");
        } catch (Throwable th) {
            th.printStackTrace();
        }
        return sb.toString();
    }

    public static int v(Context context, String str) {
        try {
            File file = new File(atc.a(context, str));
            if (file.exists()) {
                return file.list().length;
            }
            return 0;
        } catch (Throwable th) {
            atb.b(th, "Statistics.Utils", "getFileNum");
            return 0;
        }
    }
}
