package com.tencent.bugly.crashreport.crash.jni;

import android.content.Context;
import com.tencent.bugly.crashreport.common.info.AppInfo;
import com.tencent.bugly.crashreport.crash.CrashDetailBean;
import com.tencent.bugly.crashreport.crash.c;
import com.tencent.bugly.proguard.an;
import com.tencent.bugly.proguard.ao;
import com.tencent.bugly.proguard.ap;
import com.tencent.sonic.sdk.SonicSession;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class a implements NativeExceptionHandler {
    private final Context a;
    private final com.tencent.bugly.crashreport.crash.b b;
    private final com.tencent.bugly.crashreport.common.info.a c;
    private final com.tencent.bugly.crashreport.common.strategy.a d;

    public a(Context context, com.tencent.bugly.crashreport.common.info.a aVar, com.tencent.bugly.crashreport.crash.b bVar, com.tencent.bugly.crashreport.common.strategy.a aVar2) {
        this.a = context;
        this.b = bVar;
        this.c = aVar;
        this.d = aVar2;
    }

    @Override // com.tencent.bugly.crashreport.crash.jni.NativeExceptionHandler
    public CrashDetailBean packageCrashDatas(String str, String str2, long j, String str3, String str4, String str5, String str6, String str7, String str8, String str9, String str10, String str11, byte[] bArr, Map<String, String> map, boolean z, boolean z2) {
        int length;
        String str12;
        int indexOf;
        boolean l = c.a().l();
        if (l) {
            an.e("This Crash Caused By ANR , PLS To Fix ANR , This Trace May Be Not Useful!", new Object[0]);
        }
        CrashDetailBean crashDetailBean = new CrashDetailBean();
        crashDetailBean.b = 1;
        crashDetailBean.e = this.c.h();
        crashDetailBean.f = this.c.o;
        crashDetailBean.g = this.c.w();
        crashDetailBean.m = this.c.g();
        crashDetailBean.n = str3;
        crashDetailBean.o = l ? " This Crash Caused By ANR , PLS To Fix ANR , This Trace May Be Not Useful![Bugly]" : "";
        crashDetailBean.p = str4;
        crashDetailBean.q = str5 == null ? "" : str5;
        crashDetailBean.r = j;
        crashDetailBean.u = ap.b(crashDetailBean.q.getBytes());
        crashDetailBean.A = str;
        crashDetailBean.B = str2;
        crashDetailBean.I = this.c.y();
        crashDetailBean.h = this.c.v();
        crashDetailBean.i = this.c.J();
        crashDetailBean.v = str8;
        NativeCrashHandler nativeCrashHandler = NativeCrashHandler.getInstance();
        String dumpFilePath = nativeCrashHandler != null ? nativeCrashHandler.getDumpFilePath() : null;
        String a = b.a(dumpFilePath, str8);
        if (!ap.a(a)) {
            crashDetailBean.V = a;
        }
        crashDetailBean.W = b.c(dumpFilePath);
        crashDetailBean.w = b.a(str9, c.e, c.h, c.m);
        crashDetailBean.x = b.a(str10, c.e, null, true);
        crashDetailBean.K = str7;
        crashDetailBean.L = str6;
        crashDetailBean.M = str11;
        crashDetailBean.F = this.c.p();
        crashDetailBean.G = this.c.o();
        crashDetailBean.H = this.c.q();
        if (z) {
            crashDetailBean.C = com.tencent.bugly.crashreport.common.info.b.i();
            crashDetailBean.D = com.tencent.bugly.crashreport.common.info.b.g();
            crashDetailBean.E = com.tencent.bugly.crashreport.common.info.b.k();
            if (crashDetailBean.w == null) {
                crashDetailBean.w = ap.a(this.a, c.e, c.h);
            }
            crashDetailBean.y = ao.a();
            crashDetailBean.N = this.c.a;
            crashDetailBean.O = this.c.a();
            crashDetailBean.Q = this.c.H();
            crashDetailBean.R = this.c.I();
            crashDetailBean.S = this.c.B();
            crashDetailBean.T = this.c.G();
            crashDetailBean.z = ap.a(c.f, false);
            int indexOf2 = crashDetailBean.q.indexOf("java:\n");
            if (indexOf2 > 0 && (length = indexOf2 + "java:\n".length()) < crashDetailBean.q.length()) {
                String substring = crashDetailBean.q.substring(length, crashDetailBean.q.length() - 1);
                if (substring.length() > 0 && crashDetailBean.z.containsKey(crashDetailBean.B) && (indexOf = (str12 = crashDetailBean.z.get(crashDetailBean.B)).indexOf(substring)) > 0) {
                    String substring2 = str12.substring(indexOf);
                    crashDetailBean.z.put(crashDetailBean.B, substring2);
                    crashDetailBean.q = crashDetailBean.q.substring(0, length);
                    crashDetailBean.q += substring2;
                }
            }
            if (str == null) {
                crashDetailBean.A = this.c.e;
            }
            this.b.c(crashDetailBean);
        } else {
            crashDetailBean.C = -1L;
            crashDetailBean.D = -1L;
            crashDetailBean.E = -1L;
            if (crashDetailBean.w == null) {
                crashDetailBean.w = "this crash is occurred at last process! Log is miss, when get an terrible ABRT Native Exception etc.";
            }
            crashDetailBean.N = -1L;
            crashDetailBean.Q = -1;
            crashDetailBean.R = -1;
            crashDetailBean.S = map;
            crashDetailBean.T = this.c.G();
            crashDetailBean.z = null;
            if (str == null) {
                crashDetailBean.A = "unknown(record)";
            }
            if (bArr != null) {
                crashDetailBean.y = bArr;
            }
        }
        return crashDetailBean;
    }

    @Override // com.tencent.bugly.crashreport.crash.jni.NativeExceptionHandler
    public void handleNativeException(int i, int i2, long j, long j2, String str, String str2, String str3, String str4, int i3, String str5, int i4, int i5, int i6, String str6, String str7) {
        an.a("Native Crash Happen v1", new Object[0]);
        handleNativeException2(i, i2, j, j2, str, str2, str3, str4, i3, str5, i4, i5, i6, str6, str7, null);
    }

    /* JADX WARN: Removed duplicated region for block: B:41:0x0124 A[Catch: Throwable -> 0x02aa, TryCatch #0 {Throwable -> 0x02aa, blocks: (B:3:0x0012, B:5:0x001a, B:6:0x0074, B:9:0x007d, B:11:0x0080, B:13:0x0084, B:15:0x009d, B:18:0x00a5, B:17:0x00ae, B:22:0x00b8, B:24:0x00c2, B:26:0x00ca, B:27:0x00d6, B:29:0x00e0, B:32:0x00e7, B:33:0x00f5, B:35:0x0101, B:38:0x0109, B:39:0x011e, B:41:0x0124, B:44:0x0134, B:46:0x0158, B:48:0x019e, B:50:0x01c2, B:51:0x01c9, B:53:0x01d3, B:55:0x01db, B:89:0x0177, B:90:0x00f1, B:92:0x00b1, B:95:0x0044, B:96:0x004a, B:98:0x0054), top: B:2:0x0012 }] */
    /* JADX WARN: Removed duplicated region for block: B:46:0x0158 A[Catch: Throwable -> 0x02aa, TryCatch #0 {Throwable -> 0x02aa, blocks: (B:3:0x0012, B:5:0x001a, B:6:0x0074, B:9:0x007d, B:11:0x0080, B:13:0x0084, B:15:0x009d, B:18:0x00a5, B:17:0x00ae, B:22:0x00b8, B:24:0x00c2, B:26:0x00ca, B:27:0x00d6, B:29:0x00e0, B:32:0x00e7, B:33:0x00f5, B:35:0x0101, B:38:0x0109, B:39:0x011e, B:41:0x0124, B:44:0x0134, B:46:0x0158, B:48:0x019e, B:50:0x01c2, B:51:0x01c9, B:53:0x01d3, B:55:0x01db, B:89:0x0177, B:90:0x00f1, B:92:0x00b1, B:95:0x0044, B:96:0x004a, B:98:0x0054), top: B:2:0x0012 }] */
    /* JADX WARN: Removed duplicated region for block: B:50:0x01c2 A[Catch: Throwable -> 0x02aa, TryCatch #0 {Throwable -> 0x02aa, blocks: (B:3:0x0012, B:5:0x001a, B:6:0x0074, B:9:0x007d, B:11:0x0080, B:13:0x0084, B:15:0x009d, B:18:0x00a5, B:17:0x00ae, B:22:0x00b8, B:24:0x00c2, B:26:0x00ca, B:27:0x00d6, B:29:0x00e0, B:32:0x00e7, B:33:0x00f5, B:35:0x0101, B:38:0x0109, B:39:0x011e, B:41:0x0124, B:44:0x0134, B:46:0x0158, B:48:0x019e, B:50:0x01c2, B:51:0x01c9, B:53:0x01d3, B:55:0x01db, B:89:0x0177, B:90:0x00f1, B:92:0x00b1, B:95:0x0044, B:96:0x004a, B:98:0x0054), top: B:2:0x0012 }] */
    /* JADX WARN: Removed duplicated region for block: B:53:0x01d3 A[Catch: Throwable -> 0x02aa, TryCatch #0 {Throwable -> 0x02aa, blocks: (B:3:0x0012, B:5:0x001a, B:6:0x0074, B:9:0x007d, B:11:0x0080, B:13:0x0084, B:15:0x009d, B:18:0x00a5, B:17:0x00ae, B:22:0x00b8, B:24:0x00c2, B:26:0x00ca, B:27:0x00d6, B:29:0x00e0, B:32:0x00e7, B:33:0x00f5, B:35:0x0101, B:38:0x0109, B:39:0x011e, B:41:0x0124, B:44:0x0134, B:46:0x0158, B:48:0x019e, B:50:0x01c2, B:51:0x01c9, B:53:0x01d3, B:55:0x01db, B:89:0x0177, B:90:0x00f1, B:92:0x00b1, B:95:0x0044, B:96:0x004a, B:98:0x0054), top: B:2:0x0012 }] */
    /* JADX WARN: Removed duplicated region for block: B:63:0x023d A[Catch: Throwable -> 0x02a6, TryCatch #2 {Throwable -> 0x02a6, blocks: (B:61:0x0237, B:63:0x023d, B:65:0x0246), top: B:60:0x0237 }] */
    /* JADX WARN: Removed duplicated region for block: B:65:0x0246 A[Catch: Throwable -> 0x02a6, TRY_LEAVE, TryCatch #2 {Throwable -> 0x02a6, blocks: (B:61:0x0237, B:63:0x023d, B:65:0x0246), top: B:60:0x0237 }] */
    /* JADX WARN: Removed duplicated region for block: B:85:0x0174  */
    /* JADX WARN: Removed duplicated region for block: B:87:0x0154 A[SYNTHETIC] */
    @Override // com.tencent.bugly.crashreport.crash.jni.NativeExceptionHandler
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void handleNativeException2(int i, int i2, long j, long j2, String str, String str2, String str3, String str4, int i3, String str5, int i4, int i5, int i6, String str6, String str7, String[] strArr) {
        String str8;
        String str9;
        String str10;
        boolean z;
        String str11;
        String str12;
        String str13;
        CrashDetailBean packageCrashDatas;
        Iterator<Thread> it;
        String str14;
        boolean z2;
        an.a("Native Crash Happen v2", new Object[0]);
        try {
            String b = b.b(str3);
            if (i3 > 0) {
                str9 = str + "(" + str5 + ")";
                str8 = "UNKNOWN";
                str10 = "KERNEL";
            } else {
                String a = i4 > 0 ? AppInfo.a(this.a, i4) : "UNKNOWN";
                str8 = a.equals(String.valueOf(i4)) ? a : a + "(" + i4 + ")";
                str9 = str;
                str10 = str5;
            }
            HashMap hashMap = new HashMap();
            if (strArr != null) {
                for (int i7 = 0; i7 < strArr.length; i7++) {
                    String str15 = strArr[i7];
                    if (str15 != null) {
                        an.a("Extra message[%d]: %s", Integer.valueOf(i7), str15);
                        String[] split = str15.split("=");
                        if (split.length == 2) {
                            hashMap.put(split[0], split[1]);
                        } else {
                            an.d("bad extraMsg %s", str15);
                        }
                    }
                }
            } else {
                an.c("not found extraMsg", new Object[0]);
            }
            String str16 = (String) hashMap.get("HasPendingException");
            if (str16 == null || !str16.equals(SonicSession.OFFLINE_MODE_TRUE)) {
                z = false;
            } else {
                an.a("Native crash happened with a Java pending exception.", new Object[0]);
                z = true;
            }
            String str17 = (String) hashMap.get("ExceptionProcessName");
            try {
                if (str17 != null && str17.length() != 0) {
                    an.c("Name of crash process: %s", str17);
                    String str18 = str17;
                    str11 = (String) hashMap.get("ExceptionThreadName");
                    if (str11 != null && str11.length() != 0) {
                        an.c("Name of crash thread: %s", str11);
                        it = Thread.getAllStackTraces().keySet().iterator();
                        while (true) {
                            if (it.hasNext()) {
                                str14 = str11;
                                z2 = false;
                                break;
                            }
                            Thread next = it.next();
                            if (next.getName().equals(str11)) {
                                str14 = str11 + "(" + next.getId() + ")";
                                z2 = true;
                                break;
                            }
                        }
                        if (z2) {
                            str12 = str14 + "(" + i2 + ")";
                            str13 = str12;
                            long j3 = (j * 1000) + (j2 / 1000);
                            String str19 = (String) hashMap.get("SysLogPath");
                            String str20 = (String) hashMap.get("JniLogPath");
                            if (!this.d.b()) {
                                an.d("no remote but still store!", new Object[0]);
                            }
                            if (this.d.c().g && this.d.b()) {
                                an.e("crash report was closed by remote , will not upload to Bugly , print local for helpful!", new Object[0]);
                                com.tencent.bugly.crashreport.crash.b.a("NATIVE_CRASH", ap.a(), str18, str13, str9 + "\n" + str2 + "\n" + b, null);
                                ap.b(str4);
                                return;
                            }
                            String str21 = str9;
                            packageCrashDatas = packageCrashDatas(str18, str13, j3, str9, str2, b, str10, str8, str4, str19, str20, str7, null, null, true, z);
                            if (packageCrashDatas != null) {
                                an.e("pkg crash datas fail!", new Object[0]);
                                return;
                            }
                            com.tencent.bugly.crashreport.crash.b.a("NATIVE_CRASH", ap.a(), str18, str13, str21 + "\n" + str2 + "\n" + b, packageCrashDatas);
                            try {
                                boolean z3 = !this.b.a(packageCrashDatas, i3);
                                NativeCrashHandler nativeCrashHandler = NativeCrashHandler.getInstance();
                                b.a(true, nativeCrashHandler != null ? nativeCrashHandler.getDumpFilePath() : null);
                                if (z3) {
                                    this.b.a(packageCrashDatas, 3000L, true);
                                }
                                this.b.b(packageCrashDatas);
                                return;
                            } catch (Throwable th) {
                                th = th;
                                if (an.a(th)) {
                                    return;
                                }
                                th.printStackTrace();
                                return;
                            }
                        }
                        str13 = str14;
                        long j32 = (j * 1000) + (j2 / 1000);
                        String str192 = (String) hashMap.get("SysLogPath");
                        String str202 = (String) hashMap.get("JniLogPath");
                        if (!this.d.b()) {
                        }
                        if (this.d.c().g) {
                        }
                        String str212 = str9;
                        packageCrashDatas = packageCrashDatas(str18, str13, j32, str9, str2, b, str10, str8, str4, str192, str202, str7, null, null, true, z);
                        if (packageCrashDatas != null) {
                        }
                    }
                    Thread currentThread = Thread.currentThread();
                    str12 = currentThread.getName() + "(" + currentThread.getId() + ")";
                    str13 = str12;
                    long j322 = (j * 1000) + (j2 / 1000);
                    String str1922 = (String) hashMap.get("SysLogPath");
                    String str2022 = (String) hashMap.get("JniLogPath");
                    if (!this.d.b()) {
                    }
                    if (this.d.c().g) {
                    }
                    String str2122 = str9;
                    packageCrashDatas = packageCrashDatas(str18, str13, j322, str9, str2, b, str10, str8, str4, str1922, str2022, str7, null, null, true, z);
                    if (packageCrashDatas != null) {
                    }
                }
                packageCrashDatas = packageCrashDatas(str18, str13, j322, str9, str2, b, str10, str8, str4, str1922, str2022, str7, null, null, true, z);
                if (packageCrashDatas != null) {
                }
            } catch (Throwable th2) {
                th = th2;
            }
            str17 = this.c.e;
            String str182 = str17;
            str11 = (String) hashMap.get("ExceptionThreadName");
            if (str11 != null) {
                an.c("Name of crash thread: %s", str11);
                it = Thread.getAllStackTraces().keySet().iterator();
                while (true) {
                    if (it.hasNext()) {
                    }
                }
                if (z2) {
                }
            }
            Thread currentThread2 = Thread.currentThread();
            str12 = currentThread2.getName() + "(" + currentThread2.getId() + ")";
            str13 = str12;
            long j3222 = (j * 1000) + (j2 / 1000);
            String str19222 = (String) hashMap.get("SysLogPath");
            String str20222 = (String) hashMap.get("JniLogPath");
            if (!this.d.b()) {
            }
            if (this.d.c().g) {
            }
            String str21222 = str9;
        } catch (Throwable th3) {
            th = th3;
        }
    }
}
