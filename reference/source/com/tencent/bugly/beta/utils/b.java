package com.tencent.bugly.beta.utils;

import android.util.Log;
import def.byx;
import java.io.IOException;
import java.util.HashMap;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class b {
    private String a;
    private long c;
    private long d;
    private a b = null;
    private String e = null;
    private final HashMap<Long, String> f = new HashMap<>();

    public b(String str, long j, long j2) {
        this.a = null;
        this.c = 0L;
        this.d = 0L;
        this.f.put(1L, "armeabi-v4");
        this.f.put(2L, "armeabi-v4t");
        this.f.put(3L, "armeabi-v5t");
        this.f.put(4L, "armeabi-v5te");
        this.f.put(5L, "armeabi-v5tej");
        this.f.put(6L, "armeabi-v6");
        this.f.put(7L, "armeabi-v6kz");
        this.f.put(8L, "armeabi-v6t2");
        this.f.put(9L, "armeabi-v6k");
        this.f.put(10L, "armeabi-v7a");
        this.f.put(11L, "armeabi-v6-m");
        this.f.put(12L, "armeabi-v6s-m");
        this.f.put(13L, "armeabi-v7e-m");
        this.f.put(14L, "armeabi-v8a");
        this.a = str;
        this.c = j;
        this.d = j2;
    }

    private boolean a() {
        return 0 != this.d;
    }

    private synchronized void b() {
        if (this.b == null) {
            return;
        }
        if (this.b.a()) {
            this.b = null;
        }
    }

    private synchronized boolean c() {
        if (!a()) {
            return false;
        }
        if (this.b != null) {
            b();
        }
        try {
            this.b = new a(this.a, this.c);
            return this.b.b(this.d);
        } catch (Exception e) {
            Log.e("ElfArmAttrParser", e.getMessage());
            return false;
        }
    }

    private synchronized String d() {
        StringBuilder sb;
        sb = new StringBuilder();
        while (true) {
            try {
                char b = (char) this.b.b();
                if (b != 0) {
                    sb.append(b);
                }
            } catch (IOException e) {
                Log.e("ElfArmAttrParser", e.getMessage());
                return null;
            }
        }
        return sb.toString();
    }

    private String e() {
        return d();
    }

    /* JADX WARN: Removed duplicated region for block: B:31:0x0053 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:34:0x0001 A[SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private synchronized boolean a(long j) {
        while (j > 0) {
            try {
                int a = (int) a(this.b);
                if (a != 34 && a != 36 && a != 38 && a != 42 && a != 44 && a != 70) {
                    switch (a) {
                        case 4:
                        case 5:
                        case 32:
                            if (d() == null) {
                                j -= r0.length();
                            }
                        case 6:
                            this.e = this.f.get(Long.valueOf(a(this.b)));
                            return true;
                        case 7:
                        case 8:
                        case 9:
                        case 10:
                        case 11:
                        case 12:
                        case 13:
                        case 14:
                        case 15:
                        case 16:
                        case 17:
                        case 18:
                        case 19:
                        case 20:
                        case 21:
                        case 22:
                        case 23:
                        case 24:
                        case 25:
                        case 26:
                        case 27:
                        case 28:
                        case 29:
                        case 30:
                        case 31:
                            break;
                        default:
                            switch (a) {
                                case 64:
                                case 66:
                                case 68:
                                    break;
                                case 65:
                                case 67:
                                    if (d() == null) {
                                    }
                                    break;
                                default:
                                    Log.e("ElfArmAttrParser", "Unimplemented tag.");
                                    return false;
                            }
                    }
                }
                a(this.b);
            } catch (IOException e) {
                Log.e("ElfArmAttrParser", e.getMessage());
                return false;
            }
        }
        return false;
    }

    private synchronized boolean f() {
        try {
            if (65 != this.b.f()) {
                return false;
            }
            long h = this.b.h();
            String e = e();
            if (e != null && e.equals("aeabi")) {
                long length = h - e.length();
                while (length > 0) {
                    long f = this.b.f();
                    long h2 = this.b.h() - 5;
                    if (1 == f) {
                        return a(h2);
                    }
                    this.b.b(h2);
                }
                return true;
            }
            return false;
        } catch (IOException e2) {
            Log.e("ElfArmAttrParser", e2.getMessage());
            return false;
        }
    }

    private boolean g() {
        if (!c()) {
            b();
            return false;
        }
        if (!f()) {
            Log.e("ElfArmAttrParser", "Failed to parse elf header");
        }
        b();
        return true;
    }

    public static String a(String str, long j, long j2) {
        b bVar = new b(str, j, j2);
        if (!bVar.g()) {
            Log.e("ElfArmAttrParser", "Failed to parse the arch.");
            return null;
        }
        return bVar.e;
    }

    public static synchronized long a(a aVar) throws IOException {
        long j;
        byte b;
        synchronized (b.class) {
            j = 0;
            long j2 = 0;
            do {
                b = aVar.b();
                j |= (b & 127) << ((int) j2);
                j2 += 7;
            } while ((b & byx.MIN_VALUE) != 0);
        }
        return j;
    }
}
