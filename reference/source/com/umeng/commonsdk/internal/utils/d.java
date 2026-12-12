package com.umeng.commonsdk.internal.utils;

import android.text.TextUtils;
import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;
import java.io.InputStream;

/* compiled from: CpuUtil.java */
/* loaded from: classes2.dex */
public class d {

    /* compiled from: CpuUtil.java */
    public static class a {
        public String a;
        public String b;
        public int c;
        public String d;
        public String e;
        public String f;
        public String g;
        public String h;
        public String i;
        public String j;
        public String k;
        public String l;
    }

    /* JADX WARN: Code restructure failed: missing block: B:111:0x0142, code lost:
    
        if (r4 != 0) goto L121;
     */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:112:0x013d A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:121:0x0133 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:127:? A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:128:0x012c A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r4v0 */
    /* JADX WARN: Type inference failed for: r4v1 */
    /* JADX WARN: Type inference failed for: r4v10 */
    /* JADX WARN: Type inference failed for: r4v11 */
    /* JADX WARN: Type inference failed for: r4v2 */
    /* JADX WARN: Type inference failed for: r4v3, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r4v4 */
    /* JADX WARN: Type inference failed for: r4v5, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r4v7 */
    /* JADX WARN: Type inference failed for: r4v8 */
    /* JADX WARN: Type inference failed for: r4v9, types: [java.io.BufferedReader] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static a a() {
        int i;
        a aVar;
        FileReader fileReader;
        ?? r4;
        Throwable th;
        try {
            try {
                aVar = new a();
            } catch (Throwable th2) {
                th = th2;
                fileReader = null;
                r4 = 0;
            }
        } catch (Exception unused) {
            i = 0;
            aVar = null;
            fileReader = null;
        }
        try {
            fileReader = new FileReader("/proc/cpuinfo");
            try {
                r4 = new BufferedReader(fileReader);
                try {
                    try {
                        int i2 = 0;
                        boolean z = true;
                        i = 0;
                        for (String readLine = r4.readLine(); !TextUtils.isEmpty(readLine) && (i2 = i2 + 1) < 30; readLine = r4.readLine()) {
                            try {
                                String[] split = readLine.split(":\\s+", 2);
                                if (z && split != null && split.length > 1) {
                                    aVar.a = split[1];
                                    z = false;
                                }
                                if (split != null && split.length > 1 && split[0].contains("processor")) {
                                    i++;
                                }
                                if (split != null && split.length > 1 && split[0].contains("Features")) {
                                    aVar.d = split[1];
                                }
                                if (split != null && split.length > 1 && split[0].contains("implementer")) {
                                    aVar.e = split[1];
                                }
                                if (split != null && split.length > 1 && split[0].contains("architecture")) {
                                    aVar.f = split[1];
                                }
                                if (split != null && split.length > 1 && split[0].contains("variant")) {
                                    aVar.g = split[1];
                                }
                                if (split != null && split.length > 1 && split[0].contains("part")) {
                                    aVar.h = split[1];
                                }
                                if (split != null && split.length > 1 && split[0].contains("revision")) {
                                    aVar.i = split[1];
                                }
                                if (split != null && split.length > 1 && split[0].contains("Hardware")) {
                                    aVar.j = split[1];
                                }
                                if (split != null && split.length > 1 && split[0].contains("Revision")) {
                                    aVar.k = split[1];
                                }
                                if (split != null && split.length > 1 && split[0].contains("Serial")) {
                                    aVar.l = split[1];
                                }
                                if (split != null && split.length > 1 && split[0].contains("implementer")) {
                                    aVar.e = split[1];
                                }
                            } catch (Exception unused2) {
                                r4 = r4;
                                if (fileReader != null) {
                                    try {
                                        fileReader.close();
                                    } catch (IOException unused3) {
                                    }
                                }
                            }
                        }
                        try {
                            fileReader.close();
                        } catch (IOException unused4) {
                        }
                    } catch (Exception unused5) {
                        i = 0;
                        r4 = r4;
                    }
                } catch (Throwable th3) {
                    th = th3;
                    if (fileReader != null) {
                        try {
                            fileReader.close();
                        } catch (IOException unused6) {
                        }
                    }
                    if (r4 == 0) {
                        try {
                            r4.close();
                            throw th;
                        } catch (IOException unused7) {
                            throw th;
                        }
                    }
                    throw th;
                }
            } catch (Exception unused8) {
                i = 0;
                r4 = 0;
            } catch (Throwable th4) {
                th = th4;
                r4 = 0;
                th = th;
                if (fileReader != null) {
                }
                if (r4 == 0) {
                }
            }
        } catch (Exception unused9) {
            i = 0;
            fileReader = null;
            r4 = fileReader;
            if (fileReader != null) {
            }
        }
        try {
            r4.close();
        } catch (IOException unused10) {
        }
        aVar.c = i;
        return aVar;
    }

    public static String b() {
        String str = "";
        try {
            InputStream inputStream = new ProcessBuilder("/system/bin/cat", "/sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_max_freq").start().getInputStream();
            byte[] bArr = new byte[24];
            while (inputStream.read(bArr) != -1) {
                str = str + new String(bArr);
            }
            inputStream.close();
        } catch (Exception unused) {
        }
        return str.trim();
    }

    public static String c() {
        String str = "";
        try {
            InputStream inputStream = new ProcessBuilder("/system/bin/cat", "/sys/devices/system/cpu/cpu0/cpufreq/cpuinfo_min_freq").start().getInputStream();
            byte[] bArr = new byte[24];
            while (inputStream.read(bArr) != -1) {
                str = str + new String(bArr);
            }
            inputStream.close();
        } catch (Exception unused) {
        }
        return str.trim();
    }

    public static String d() {
        BufferedReader bufferedReader = null;
        try {
            BufferedReader bufferedReader2 = new BufferedReader(new FileReader("/sys/devices/system/cpu/cpu0/cpufreq/scaling_cur_freq"));
            try {
                String trim = bufferedReader2.readLine().trim();
                try {
                    bufferedReader2.close();
                } catch (Throwable unused) {
                }
                return trim;
            } catch (Exception unused2) {
                bufferedReader = bufferedReader2;
                if (bufferedReader == null) {
                    return "";
                }
                try {
                    bufferedReader.close();
                    return "";
                } catch (Throwable unused3) {
                    return "";
                }
            } catch (Throwable th) {
                th = th;
                bufferedReader = bufferedReader2;
                if (bufferedReader != null) {
                    try {
                        bufferedReader.close();
                    } catch (Throwable unused4) {
                    }
                }
                throw th;
            }
        } catch (Exception unused5) {
        } catch (Throwable th2) {
            th = th2;
        }
    }
}
