package com.tencent.bugly.proguard;

import android.content.Context;
import android.os.Process;
import def.atp;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class ao {
    public static boolean a = true;
    private static SimpleDateFormat b = null;
    private static int c = 5120;
    private static StringBuilder d = null;
    private static StringBuilder e = null;
    private static boolean f = false;
    private static a g = null;
    private static String h = null;
    private static String i = null;
    private static Context j = null;
    private static String k = null;
    private static boolean l = false;
    private static boolean m = false;
    private static int n;
    private static final Object o = new Object();

    static {
        try {
            b = new SimpleDateFormat("MM-dd HH:mm:ss");
        } catch (Throwable unused) {
        }
    }

    private static boolean b(String str, String str2, String str3) {
        try {
            com.tencent.bugly.crashreport.common.info.a b2 = com.tencent.bugly.crashreport.common.info.a.b();
            if (b2 == null || b2.L == null) {
                return false;
            }
            return b2.L.appendLogToNative(str, str2, str3);
        } catch (Throwable th) {
            if (an.a(th)) {
                return false;
            }
            th.printStackTrace();
            return false;
        }
    }

    private static String f() {
        try {
            com.tencent.bugly.crashreport.common.info.a b2 = com.tencent.bugly.crashreport.common.info.a.b();
            if (b2 == null || b2.L == null) {
                return null;
            }
            return b2.L.getLogFromNative();
        } catch (Throwable th) {
            if (an.a(th)) {
                return null;
            }
            th.printStackTrace();
            return null;
        }
    }

    public static synchronized void a(Context context) {
        synchronized (ao.class) {
            if (l || context == null || !a) {
                return;
            }
            try {
                e = new StringBuilder(0);
                d = new StringBuilder(0);
                j = context;
                com.tencent.bugly.crashreport.common.info.a a2 = com.tencent.bugly.crashreport.common.info.a.a(context);
                h = a2.e;
                a2.getClass();
                i = "";
                k = j.getFilesDir().getPath() + atp.bKk + "buglylog_" + h + "_" + i + ".txt";
                n = Process.myPid();
            } catch (Throwable unused) {
            }
            l = true;
        }
    }

    public static void a(int i2) {
        synchronized (o) {
            c = i2;
            if (i2 < 0) {
                c = 0;
            } else if (i2 > 10240) {
                c = 10240;
            }
        }
    }

    public static void a(boolean z) {
        an.a("[LogUtil] Whether can record user log into native: " + z, new Object[0]);
        m = z;
    }

    public static void a(String str, String str2, Throwable th) {
        if (th == null) {
            return;
        }
        String message = th.getMessage();
        if (message == null) {
            message = "";
        }
        a(str, str2, message + '\n' + ap.b(th));
    }

    public static synchronized void a(String str, String str2, String str3) {
        synchronized (ao.class) {
            if (l && a) {
                if (m && b(str, str2, str3)) {
                    return;
                }
                String a2 = a(str, str2, str3, Process.myTid());
                synchronized (o) {
                    e.append(a2);
                    if (e.length() <= c) {
                        return;
                    }
                    if (f) {
                        return;
                    }
                    f = true;
                    am.a().a(new Runnable() { // from class: com.tencent.bugly.proguard.ao.1
                        @Override // java.lang.Runnable
                        public void run() {
                            synchronized (ao.o) {
                                try {
                                    if (ao.g == null) {
                                        a unused = ao.g = new a(ao.k);
                                    } else if (ao.g.b == null || ao.g.b.length() + ao.e.length() > ao.g.e) {
                                        ao.g.a();
                                    }
                                    if (ao.g.a(ao.e.toString())) {
                                        ao.e.setLength(0);
                                        boolean unused2 = ao.f = false;
                                    }
                                } catch (Throwable unused3) {
                                }
                            }
                        }
                    });
                }
            }
        }
    }

    private static String a(String str, String str2, String str3, long j2) {
        String date;
        d.setLength(0);
        if (str3.length() > 30720) {
            str3 = str3.substring(str3.length() - 30720, str3.length() - 1);
        }
        Date date2 = new Date();
        if (b != null) {
            date = b.format(date2);
        } else {
            date = date2.toString();
        }
        StringBuilder sb = d;
        sb.append(date);
        sb.append(" ");
        sb.append(n);
        sb.append(" ");
        sb.append(j2);
        sb.append(" ");
        sb.append(str);
        sb.append(" ");
        sb.append(str2);
        sb.append(": ");
        sb.append(str3);
        sb.append("\u0001\r\n");
        return d.toString();
    }

    public static byte[] a() {
        if (!a) {
            return null;
        }
        if (m) {
            an.a("[LogUtil] Get user log from native.", new Object[0]);
            String f2 = f();
            if (f2 != null) {
                an.a("[LogUtil] Got user log from native: %d bytes", Integer.valueOf(f2.length()));
                return ap.a((File) null, f2, "BuglyNativeLog.txt");
            }
        }
        StringBuilder sb = new StringBuilder();
        synchronized (o) {
            if (g != null && g.a && g.b != null && g.b.length() > 0) {
                sb.append(ap.a(g.b, 30720, true));
            }
            if (e != null && e.length() > 0) {
                sb.append(e.toString());
            }
        }
        return ap.a((File) null, sb.toString(), "BuglyLog.txt");
    }

    /* compiled from: BUGLY */
    public static class a {
        private boolean a;
        private File b;
        private String c;
        private long d;
        private long e = 30720;

        public a(String str) {
            if (str == null || str.equals("")) {
                return;
            }
            this.c = str;
            this.a = a();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public boolean a() {
            try {
                this.b = new File(this.c);
                if (this.b.exists() && !this.b.delete()) {
                    this.a = false;
                    return false;
                }
                if (this.b.createNewFile()) {
                    return true;
                }
                this.a = false;
                return false;
            } catch (Throwable th) {
                an.a(th);
                this.a = false;
                return false;
            }
        }

        public boolean a(String str) {
            FileOutputStream fileOutputStream;
            if (!this.a) {
                return false;
            }
            FileOutputStream fileOutputStream2 = null;
            try {
                try {
                    fileOutputStream = new FileOutputStream(this.b, true);
                } catch (Throwable th) {
                    th = th;
                    fileOutputStream = null;
                }
            } catch (Throwable th2) {
                th = th2;
            }
            try {
                fileOutputStream.write(str.getBytes("UTF-8"));
                fileOutputStream.flush();
                fileOutputStream.close();
                this.d += r10.length;
                this.a = true;
                try {
                    fileOutputStream.close();
                } catch (IOException unused) {
                }
                return true;
            } catch (Throwable th3) {
                th = th3;
                if (fileOutputStream != null) {
                    try {
                        fileOutputStream.close();
                    } catch (IOException unused2) {
                    }
                }
                throw th;
            }
        }
    }
}
