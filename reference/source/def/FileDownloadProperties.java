/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.apd
 * 原始类名 : FileDownloadProperties
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/apd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.mimikko.mimikkoui.float_ball.ball.FloatBallView;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.util.Properties;

/* compiled from: FileDownloadProperties.java */
/* loaded from: classes3.dex */
public class FileDownloadProperties {
    private static final String bBF = "true";
    private static final String bBG = "false";
    private static final String bBp = "http.lenient";
    private static final String bBq = "process.non-separate";
    private static final String bBr = "download.min-progress-step";
    private static final String bBs = "download.min-progress-time";
    private static final String bBt = "download.max-network-thread-count";
    private static final String bBu = "file.non-pre-allocation";
    private static final String bBv = "broadcast.completed";
    private static final String bBw = "download.trial-connection-head-method";
    public final boolean bBA;
    public final int bBB;
    public final boolean bBC;
    public final boolean bBD;
    public final boolean bBE;
    public final int bBx;
    public final long bBy;
    public final boolean bBz;

    /* compiled from: FileDownloadProperties.java */
    public static class R {
        private static final apd bBH = new FileDownloadProperties();
    }

    public static apd Vw() {
        return a.bBH;
    }

    /* JADX WARN: Removed duplicated region for block: B:103:0x0098 A[Catch: all -> 0x02ae, TryCatch #5 {all -> 0x02ae, blocks: (B:76:0x0026, B:79:0x002f, B:82:0x0035, B:85:0x003b, B:88:0x0041, B:91:0x0047, B:94:0x004d, B:97:0x0053, B:101:0x0094, B:103:0x0098, B:105:0x009c, B:113:0x00a6), top: B:75:0x0026 }] */
    /* JADX WARN: Removed duplicated region for block: B:108:0x00ab A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:113:0x00a6 A[Catch: all -> 0x02ae, TRY_LEAVE, TryCatch #5 {all -> 0x02ae, blocks: (B:76:0x0026, B:79:0x002f, B:82:0x0035, B:85:0x003b, B:88:0x0041, B:91:0x0047, B:94:0x004d, B:97:0x0053, B:101:0x0094, B:103:0x0098, B:105:0x009c, B:113:0x00a6), top: B:75:0x0026 }] */
    /* JADX WARN: Removed duplicated region for block: B:11:0x00be  */
    /* JADX WARN: Removed duplicated region for block: B:20:0x00f6  */
    /* JADX WARN: Removed duplicated region for block: B:28:0x012e  */
    /* JADX WARN: Removed duplicated region for block: B:30:0x0143  */
    /* JADX WARN: Removed duplicated region for block: B:32:0x015e  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x0171  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x01aa  */
    /* JADX WARN: Removed duplicated region for block: B:50:0x01e3  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x0220  */
    /* JADX WARN: Removed duplicated region for block: B:61:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:62:0x021a  */
    /* JADX WARN: Removed duplicated region for block: B:63:0x01df  */
    /* JADX WARN: Removed duplicated region for block: B:64:0x01a6  */
    /* JADX WARN: Removed duplicated region for block: B:65:0x016d  */
    /* JADX WARN: Removed duplicated region for block: B:66:0x0156  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x013d  */
    /* JADX WARN: Removed duplicated region for block: B:68:0x012a  */
    /* JADX WARN: Removed duplicated region for block: B:69:0x00f2  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private apd() {
        Throwable th;
        InputStream inputStream;
        String str;
        String str2;
        String str3;
        String str4;
        String str5;
        String str6;
        String str7;
        String str8;
        String str9;
        if (apb.getAppContext() == null) {
            throw new IllegalStateException("Please invoke the 'FileDownloader#setup' before using FileDownloader. If you want to register some components on FileDownloader please invoke the 'FileDownloader#setupOnApplicationOnCreate' on the 'Application#onCreate' first.");
        }
        long currentTimeMillis = System.currentTimeMillis();
        Properties properties = new Properties();
        String str10 = null;
        try {
            inputStream = apb.getAppContext().getAssets().open("filedownloader.properties");
            if (inputStream != null) {
                try {
                    try {
                        properties.load(inputStream);
                        str = properties.getProperty(bBp);
                    } catch (IOException e) {
                        e = e;
                        str = null;
                        str2 = str;
                        str3 = str2;
                        str4 = str3;
                        str5 = str4;
                        str6 = str5;
                        str7 = str6;
                        if (e instanceof FileNotFoundException) {
                            if (apc.bBo) {
                                apc.c(apd.class, "not found filedownloader.properties", new Object[0]);
                            }
                        } else {
                            e.printStackTrace();
                        }
                        if (inputStream != null) {
                            try {
                                inputStream.close();
                            } catch (IOException e2) {
                                e2.printStackTrace();
                            }
                        }
                        String str11 = str;
                        str8 = null;
                        str10 = str11;
                        if (str10 == null) {
                        }
                        if (str2 == null) {
                        }
                        if (str3 == null) {
                        }
                        if (str4 == null) {
                        }
                        if (str5 == null) {
                        }
                        if (str6 == null) {
                        }
                        if (str7 == null) {
                        }
                        if (str9 == null) {
                        }
                        if (apc.bBo) {
                        }
                    }
                    try {
                        str2 = properties.getProperty(bBq);
                    } catch (IOException e3) {
                        e = e3;
                        str2 = null;
                        str3 = str2;
                        str4 = str3;
                        str5 = str4;
                        str6 = str5;
                        str7 = str6;
                        if (e instanceof FileNotFoundException) {
                        }
                        if (inputStream != null) {
                        }
                        String str112 = str;
                        str8 = null;
                        str10 = str112;
                        if (str10 == null) {
                        }
                        if (str2 == null) {
                        }
                        if (str3 == null) {
                        }
                        if (str4 == null) {
                        }
                        if (str5 == null) {
                        }
                        if (str6 == null) {
                        }
                        if (str7 == null) {
                        }
                        if (str9 == null) {
                        }
                        if (apc.bBo) {
                        }
                    }
                    try {
                        str3 = properties.getProperty(bBr);
                    } catch (IOException e4) {
                        e = e4;
                        str3 = null;
                        str4 = str3;
                        str5 = str4;
                        str6 = str5;
                        str7 = str6;
                        if (e instanceof FileNotFoundException) {
                        }
                        if (inputStream != null) {
                        }
                        String str1122 = str;
                        str8 = null;
                        str10 = str1122;
                        if (str10 == null) {
                        }
                        if (str2 == null) {
                        }
                        if (str3 == null) {
                        }
                        if (str4 == null) {
                        }
                        if (str5 == null) {
                        }
                        if (str6 == null) {
                        }
                        if (str7 == null) {
                        }
                        if (str9 == null) {
                        }
                        if (apc.bBo) {
                        }
                    }
                    try {
                        str4 = properties.getProperty(bBs);
                    } catch (IOException e5) {
                        e = e5;
                        str4 = null;
                        str5 = str4;
                        str6 = str5;
                        str7 = str6;
                        if (e instanceof FileNotFoundException) {
                        }
                        if (inputStream != null) {
                        }
                        String str11222 = str;
                        str8 = null;
                        str10 = str11222;
                        if (str10 == null) {
                        }
                        if (str2 == null) {
                        }
                        if (str3 == null) {
                        }
                        if (str4 == null) {
                        }
                        if (str5 == null) {
                        }
                        if (str6 == null) {
                        }
                        if (str7 == null) {
                        }
                        if (str9 == null) {
                        }
                        if (apc.bBo) {
                        }
                    }
                    try {
                        str5 = properties.getProperty(bBt);
                    } catch (IOException e6) {
                        e = e6;
                        str5 = null;
                        str6 = str5;
                        str7 = str6;
                        if (e instanceof FileNotFoundException) {
                        }
                        if (inputStream != null) {
                        }
                        String str112222 = str;
                        str8 = null;
                        str10 = str112222;
                        if (str10 == null) {
                        }
                        if (str2 == null) {
                        }
                        if (str3 == null) {
                        }
                        if (str4 == null) {
                        }
                        if (str5 == null) {
                        }
                        if (str6 == null) {
                        }
                        if (str7 == null) {
                        }
                        if (str9 == null) {
                        }
                        if (apc.bBo) {
                        }
                    }
                    try {
                        str6 = properties.getProperty(bBu);
                        try {
                            str7 = properties.getProperty(bBv);
                        } catch (IOException e7) {
                            e = e7;
                            str7 = null;
                        }
                    } catch (IOException e8) {
                        e = e8;
                        str6 = null;
                        str7 = str6;
                        if (e instanceof FileNotFoundException) {
                        }
                        if (inputStream != null) {
                        }
                        String str1122222 = str;
                        str8 = null;
                        str10 = str1122222;
                        if (str10 == null) {
                        }
                        if (str2 == null) {
                        }
                        if (str3 == null) {
                        }
                        if (str4 == null) {
                        }
                        if (str5 == null) {
                        }
                        if (str6 == null) {
                        }
                        if (str7 == null) {
                        }
                        if (str9 == null) {
                        }
                        if (apc.bBo) {
                        }
                    }
                    try {
                        str10 = str;
                        str8 = properties.getProperty(bBw);
                    } catch (IOException e9) {
                        e = e9;
                        if (e instanceof FileNotFoundException) {
                        }
                        if (inputStream != null) {
                        }
                        String str11222222 = str;
                        str8 = null;
                        str10 = str11222222;
                        if (str10 == null) {
                        }
                        if (str2 == null) {
                        }
                        if (str3 == null) {
                        }
                        if (str4 == null) {
                        }
                        if (str5 == null) {
                        }
                        if (str6 == null) {
                        }
                        if (str7 == null) {
                        }
                        if (str9 == null) {
                        }
                        if (apc.bBo) {
                        }
                    }
                } catch (Throwable th2) {
                    th = th2;
                    if (inputStream != null) {
                        try {
                            inputStream.close();
                            throw th;
                        } catch (IOException e10) {
                            e10.printStackTrace();
                            throw th;
                        }
                    }
                    throw th;
                }
            } else {
                str8 = null;
                str2 = null;
                str3 = null;
                str4 = null;
                str5 = null;
                str6 = null;
                str7 = null;
            }
            if (inputStream != null) {
                try {
                    inputStream.close();
                } catch (IOException e11) {
                    e11.printStackTrace();
                }
            }
        } catch (IOException e12) {
            e = e12;
            inputStream = null;
            str = null;
        } catch (Throwable th3) {
            th = th3;
            inputStream = null;
        }
        if (str10 == null) {
            if (!str10.equals("true") && !str10.equals("false")) {
                throw new IllegalStateException(apf.h("the value of '%s' must be '%s' or '%s'", bBp, "true", "false"));
            }
            this.bBz = str10.equals("true");
        } else {
            this.bBz = false;
        }
        if (str2 == null) {
            if (!str2.equals("true") && !str2.equals("false")) {
                throw new IllegalStateException(apf.h("the value of '%s' must be '%s' or '%s'", bBq, "true", "false"));
            }
            this.bBA = str2.equals("true");
        } else {
            this.bBA = false;
        }
        if (str3 == null) {
            this.bBx = Math.max(0, Integer.valueOf(str3).intValue());
        } else {
            this.bBx = 65536;
        }
        if (str4 == null) {
            str9 = str8;
            this.bBy = Math.max(0L, Long.valueOf(str4).longValue());
        } else {
            str9 = str8;
            this.bBy = FloatBallView.cfW;
        }
        if (str5 == null) {
            this.bBB = iT(Integer.valueOf(str5).intValue());
        } else {
            this.bBB = 3;
        }
        if (str6 == null) {
            if (!str6.equals("true") && !str6.equals("false")) {
                throw new IllegalStateException(apf.h("the value of '%s' must be '%s' or '%s'", bBu, "true", "false"));
            }
            this.bBC = str6.equals("true");
        } else {
            this.bBC = false;
        }
        if (str7 == null) {
            if (!str7.equals("true") && !str7.equals("false")) {
                throw new IllegalStateException(apf.h("the value of '%s' must be '%s' or '%s'", bBv, "true", "false"));
            }
            this.bBD = str7.equals("true");
        } else {
            this.bBD = false;
        }
        if (str9 == null) {
            String str12 = str9;
            if (!str12.equals("true") && !str12.equals("false")) {
                throw new IllegalStateException(apf.h("the value of '%s' must be '%s' or '%s'", bBw, "true", "false"));
            }
            this.bBE = str12.equals("true");
        } else {
            this.bBE = false;
        }
        if (apc.bBo) {
            return;
        }
        apc.b(apd.class, "init properties %d\n load properties: %s=%B; %s=%B; %s=%d; %s=%d; %s=%d; %s=%B; %s=%B; %s=%B", Long.valueOf(System.currentTimeMillis() - currentTimeMillis), bBp, Boolean.valueOf(this.bBz), bBq, Boolean.valueOf(this.bBA), bBr, Integer.valueOf(this.bBx), bBs, Long.valueOf(this.bBy), bBt, Integer.valueOf(this.bBB), bBu, Boolean.valueOf(this.bBC), bBv, Boolean.valueOf(this.bBD), bBw, Boolean.valueOf(this.bBE));
    }

    public static int iT(int i) {
        if (i > 12) {
            apc.d(apd.class, "require the count of network thread  is %d, what is more than the max valid count(%d), so adjust to %d auto", Integer.valueOf(i), 12, 12);
            return 12;
        }
        if (i >= 1) {
            return i;
        }
        apc.d(apd.class, "require the count of network thread  is %d, what is less than the min valid count(%d), so adjust to %d auto", Integer.valueOf(i), 1, 1);
        return 1;
    }
}
