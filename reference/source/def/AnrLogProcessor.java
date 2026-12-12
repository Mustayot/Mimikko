/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.api
 * 原始类名 : AnrLogProcessor
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/api.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.os.Looper;
import java.io.EOFException;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;

/* compiled from: AnrLogProcessor.java */
/* loaded from: classes3.dex */
public final class AnrLogProcessor extends LogProcessor {
    private static boolean a = true;
    private String[] b;
    private int c;
    private boolean d;
    private int e;

    protected api(int i) {
        super(i);
        this.b = new String[10];
        this.c = 0;
        this.d = false;
        this.e = 0;
    }

    private String d() {
        StringBuilder sb = new StringBuilder();
        try {
            for (int i = this.c; i < 10 && i <= 9; i++) {
                sb.append(this.b[i]);
            }
            for (int i2 = 0; i2 < this.c; i2++) {
                sb.append(this.b[i2]);
            }
        } catch (Throwable th) {
            atb.b(th, "ANRWriter", "getLogInfo");
        }
        return sb.toString();
    }

    /* JADX WARN: Removed duplicated region for block: B:105:0x0127 A[Catch: Throwable -> 0x00c1, IOException -> 0x00c7, TRY_ENTER, TRY_LEAVE, TryCatch #21 {IOException -> 0x00c7, Throwable -> 0x00c1, blocks: (B:79:0x0102, B:105:0x0127, B:29:0x00bc, B:92:0x016d), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:125:0x0142 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:33:0x0174  */
    /* JADX WARN: Removed duplicated region for block: B:35:0x0179 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:79:0x0102 A[Catch: Throwable -> 0x00c1, IOException -> 0x00c7, TRY_ENTER, TRY_LEAVE, TryCatch #21 {IOException -> 0x00c7, Throwable -> 0x00c1, blocks: (B:79:0x0102, B:105:0x0127, B:29:0x00bc, B:92:0x016d), top: B:2:0x0001 }] */
    /* JADX WARN: Removed duplicated region for block: B:92:0x016d A[Catch: Throwable -> 0x00c1, IOException -> 0x00c7, TRY_ENTER, TRY_LEAVE, TryCatch #21 {IOException -> 0x00c7, Throwable -> 0x00c1, blocks: (B:79:0x0102, B:105:0x0127, B:29:0x00bc, B:92:0x016d), top: B:2:0x0001 }] */
    @Override // def.apl
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected final String a(List<ast> list) {
        AutoCloseable autoCloseable;
        FileInputStream fileInputStream;
        aqo aqoVar;
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        String str6;
        String str7;
        String str8;
        String str9;
        String str10;
        File file;
        String str11;
        String str12;
        try {
            try {
                try {
                    file = new File("/data/anr/traces.txt");
                } catch (Throwable th) {
                    th = th;
                }
            } catch (FileNotFoundException unused) {
                aqoVar = null;
                fileInputStream = null;
            } catch (IOException e) {
                e = e;
                aqoVar = null;
                fileInputStream = null;
            } catch (Throwable th2) {
                th = th2;
                autoCloseable = null;
                fileInputStream = null;
            }
        } catch (IOException e2) {
            atb.b(e2, "ANRWriter", "initLog3");
        } catch (Throwable th3) {
            atb.b(th3, "ANRWriter", "initLog4");
        }
        if (!file.exists()) {
            return null;
        }
        fileInputStream = new FileInputStream(file);
        try {
            if (fileInputStream.available() > 1024000) {
                fileInputStream.skip(r1 - 1024000);
            }
            aqoVar = new StrictLineReader(fileInputStream, aqp.bDj);
            boolean z = false;
            while (true) {
                try {
                    try {
                        String trim = aqoVar.a().trim();
                        if (trim.contains("pid")) {
                            while (!trim.startsWith("\"main\"")) {
                                trim = aqoVar.a();
                            }
                            z = true;
                        }
                        if (!trim.equals("") || !z) {
                            if (z) {
                                try {
                                    if (this.c > 9) {
                                        this.c = 0;
                                    }
                                    this.b[this.c] = trim;
                                    this.c++;
                                } catch (Throwable th4) {
                                    atb.b(th4, "ANRWriter", "addData");
                                }
                                if (this.e == 5) {
                                    break;
                                }
                                if (this.d) {
                                    this.e++;
                                } else {
                                    Iterator<ast> it = list.iterator();
                                    while (true) {
                                        if (it.hasNext()) {
                                            ast next = it.next();
                                            this.d = c(next.WL(), trim);
                                            if (this.d) {
                                                a(next);
                                                break;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    } catch (Throwable th5) {
                        th = th5;
                        atb.b(th, "ANRWriter", "initLog");
                        if (aqoVar != null) {
                            try {
                                aqoVar.close();
                            } catch (IOException e3) {
                                e = e3;
                                str9 = "ANRWriter";
                                str10 = "initLog1";
                                atb.b(e, str9, str10);
                                if (fileInputStream != null) {
                                }
                                if (this.d) {
                                }
                            } catch (Throwable th6) {
                                e = th6;
                                str9 = "ANRWriter";
                                str10 = "initLog2";
                                atb.b(e, str9, str10);
                                if (fileInputStream != null) {
                                }
                                if (this.d) {
                                }
                            }
                        }
                        if (fileInputStream != null) {
                            fileInputStream.close();
                        }
                        if (this.d) {
                        }
                    }
                } catch (EOFException unused2) {
                } catch (FileNotFoundException unused3) {
                    if (aqoVar != null) {
                        try {
                            aqoVar.close();
                        } catch (IOException e4) {
                            e = e4;
                            str7 = "ANRWriter";
                            str8 = "initLog1";
                            atb.b(e, str7, str8);
                            if (fileInputStream != null) {
                                fileInputStream.close();
                            }
                            if (this.d) {
                            }
                        } catch (Throwable th7) {
                            e = th7;
                            str7 = "ANRWriter";
                            str8 = "initLog2";
                            atb.b(e, str7, str8);
                            if (fileInputStream != null) {
                            }
                            if (this.d) {
                            }
                        }
                    }
                    if (fileInputStream != null) {
                    }
                    if (this.d) {
                    }
                } catch (IOException e5) {
                    e = e5;
                    atb.b(e, "ANRWriter", "initLog");
                    if (aqoVar != null) {
                        try {
                            aqoVar.close();
                        } catch (IOException e6) {
                            e = e6;
                            str5 = "ANRWriter";
                            str6 = "initLog1";
                            atb.b(e, str5, str6);
                            if (fileInputStream != null) {
                                fileInputStream.close();
                            }
                            if (this.d) {
                            }
                        } catch (Throwable th8) {
                            e = th8;
                            str5 = "ANRWriter";
                            str6 = "initLog2";
                            atb.b(e, str5, str6);
                            if (fileInputStream != null) {
                            }
                            if (this.d) {
                            }
                        }
                    }
                    if (fileInputStream != null) {
                    }
                    if (this.d) {
                    }
                }
            }
            try {
                aqoVar.close();
            } catch (IOException e7) {
                e = e7;
                str11 = "ANRWriter";
                str12 = "initLog1";
                atb.b(e, str11, str12);
                fileInputStream.close();
                if (this.d) {
                }
            } catch (Throwable th9) {
                e = th9;
                str11 = "ANRWriter";
                str12 = "initLog2";
                atb.b(e, str11, str12);
                fileInputStream.close();
                if (this.d) {
                }
            }
            fileInputStream.close();
            break;
        } catch (FileNotFoundException unused4) {
            aqoVar = null;
        } catch (IOException e8) {
            e = e8;
            aqoVar = null;
        } catch (Throwable th10) {
            th = th10;
            autoCloseable = null;
            if (autoCloseable != null) {
                try {
                    autoCloseable.close();
                } catch (IOException e9) {
                    e = e9;
                    str = "ANRWriter";
                    str2 = "initLog1";
                    atb.b(e, str, str2);
                    if (fileInputStream != null) {
                        try {
                            fileInputStream.close();
                        } catch (IOException e10) {
                            e = e10;
                            str3 = "ANRWriter";
                            str4 = "initLog3";
                            atb.b(e, str3, str4);
                            throw th;
                        } catch (Throwable th11) {
                            e = th11;
                            str3 = "ANRWriter";
                            str4 = "initLog4";
                            atb.b(e, str3, str4);
                            throw th;
                        }
                    }
                    throw th;
                } catch (Throwable th12) {
                    e = th12;
                    str = "ANRWriter";
                    str2 = "initLog2";
                    atb.b(e, str, str2);
                    if (fileInputStream != null) {
                    }
                    throw th;
                }
            }
            if (fileInputStream != null) {
            }
            throw th;
        }
        if (this.d) {
            return null;
        }
        return d();
    }

    @Override // def.apl
    protected final boolean a(Context context) {
        if (asv.cd(context) != 1 || !a) {
            return false;
        }
        a = false;
        synchronized (Looper.getMainLooper()) {
            apy apyVar = new UpdateLogDBOperation(context);
            apz VK = apyVar.VK();
            if (VK == null) {
                return true;
            }
            if (!VK.c()) {
                return false;
            }
            VK.c(false);
            apyVar.a(VK);
            return true;
        }
    }
}
