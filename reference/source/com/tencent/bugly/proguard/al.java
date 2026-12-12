package com.tencent.bugly.proguard;

import android.content.Context;
import android.os.Process;
import android.support.v4.media.session.PlaybackStateCompat;
import com.tencent.bugly.BuglyStrategy;
import com.tencent.bugly.crashreport.common.strategy.StrategyBean;
import com.tencent.mm.opensdk.constants.ConstantsAPI;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;

/* compiled from: BUGLY */
/* loaded from: classes2.dex */
public class al implements Runnable {
    public int a;
    public int b;
    protected int c;
    protected long d;
    protected long e;
    protected boolean f;
    private final Context g;
    private final int h;
    private final byte[] i;
    private final com.tencent.bugly.crashreport.common.info.a j;
    private final com.tencent.bugly.crashreport.common.strategy.a k;
    private final ai l;
    private final ak m;
    private final int n;
    private final aj o;
    private final aj p;
    private String q;
    private final String r;
    private final Map<String, String> s;
    private boolean t;

    public al(Context context, int i, int i2, byte[] bArr, String str, String str2, aj ajVar, boolean z, boolean z2) {
        this(context, i, i2, bArr, str, str2, ajVar, z, 2, BuglyStrategy.a.MAX_USERDATA_VALUE_LENGTH, z2, null);
    }

    public al(Context context, int i, int i2, byte[] bArr, String str, String str2, aj ajVar, boolean z, int i3, int i4, boolean z2, Map<String, String> map) {
        this.a = 2;
        this.b = BuglyStrategy.a.MAX_USERDATA_VALUE_LENGTH;
        this.q = null;
        this.c = 0;
        this.d = 0L;
        this.e = 0L;
        this.f = true;
        this.t = false;
        this.g = context;
        this.j = com.tencent.bugly.crashreport.common.info.a.a(context);
        this.i = bArr;
        this.k = com.tencent.bugly.crashreport.common.strategy.a.a();
        this.l = ai.a(context);
        this.m = ak.a();
        this.n = i;
        this.q = str;
        this.r = str2;
        this.o = ajVar;
        this.p = this.m.a;
        this.f = z;
        this.h = i2;
        if (i3 > 0) {
            this.a = i3;
        }
        if (i4 > 0) {
            this.b = i4;
        }
        this.t = z2;
        this.s = map;
    }

    protected void a() {
        this.m.a(this.n, System.currentTimeMillis());
        if (this.o != null) {
            this.o.a(this.h);
        }
        if (this.p != null) {
            this.p.a(this.h);
        }
    }

    protected void a(int i, String str) {
        an.e("[Upload] Failed to upload(%d): %s", Integer.valueOf(i), str);
    }

    /* JADX WARN: Removed duplicated region for block: B:12:0x0022  */
    /* JADX WARN: Removed duplicated region for block: B:15:0x0054  */
    /* JADX WARN: Removed duplicated region for block: B:18:0x006d  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x007f  */
    /* JADX WARN: Removed duplicated region for block: B:24:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:25:0x002c  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    protected void a(be beVar, boolean z, int i, String str, int i2) {
        String str2;
        int i3 = this.h;
        if (i3 != 630) {
            if (i3 != 640) {
                if (i3 != 830) {
                    if (i3 != 840) {
                        str2 = String.valueOf(this.h);
                        if (z) {
                            an.a("[Upload] Success: %s", str2);
                        } else {
                            an.e("[Upload] Failed to upload(%d) %s: %s", Integer.valueOf(i), str2, str);
                            if (this.f) {
                                this.m.a(i2, (be) null);
                            }
                        }
                        if (this.d + this.e > 0) {
                            this.m.a(this.m.a(this.t) + this.d + this.e, this.t);
                        }
                        if (this.o != null) {
                            this.o.a(this.h, beVar, this.d, this.e, z, str);
                        }
                        if (this.p != null) {
                            this.p.a(this.h, beVar, this.d, this.e, z, str);
                            return;
                        }
                        return;
                    }
                }
            }
            str2 = "userinfo";
            if (z) {
            }
            if (this.d + this.e > 0) {
            }
            if (this.o != null) {
            }
            if (this.p != null) {
            }
        }
        str2 = "crash";
        if (z) {
        }
        if (this.d + this.e > 0) {
        }
        if (this.o != null) {
        }
        if (this.p != null) {
        }
    }

    protected boolean a(be beVar, com.tencent.bugly.crashreport.common.info.a aVar, com.tencent.bugly.crashreport.common.strategy.a aVar2) {
        if (beVar == null) {
            an.d("resp == null!", new Object[0]);
            return false;
        }
        if (beVar.a != 0) {
            an.e("resp result error %d", Byte.valueOf(beVar.a));
            return false;
        }
        try {
            if (!ap.a(beVar.d) && !com.tencent.bugly.crashreport.common.info.a.b().i().equals(beVar.d)) {
                ae.a().a(com.tencent.bugly.crashreport.common.strategy.a.a, "key_ip", beVar.d.getBytes("UTF-8"), (ad) null, true);
                aVar.d(beVar.d);
            }
            if (!ap.a(beVar.g) && !com.tencent.bugly.crashreport.common.info.a.b().j().equals(beVar.g)) {
                ae.a().a(com.tencent.bugly.crashreport.common.strategy.a.a, "key_imei", beVar.g.getBytes("UTF-8"), (ad) null, true);
                aVar.e(beVar.g);
            }
        } catch (Throwable th) {
            an.a(th);
        }
        aVar.n = beVar.e;
        if (beVar.b == 510) {
            if (beVar.c == null) {
                an.e("[Upload] Strategy data is null. Response cmd: %d", Integer.valueOf(beVar.b));
                return false;
            }
            bg bgVar = (bg) ah.a(beVar.c, bg.class);
            if (bgVar == null) {
                an.e("[Upload] Failed to decode strategy from server. Response cmd: %d", Integer.valueOf(beVar.b));
                return false;
            }
            aVar2.a(bgVar);
        }
        return true;
    }

    @Override // java.lang.Runnable
    public void run() {
        byte[] a;
        Map<String, String> map;
        int parseInt;
        int i = 0;
        try {
            this.c = 0;
            this.d = 0L;
            this.e = 0L;
            byte[] bArr = this.i;
            if (com.tencent.bugly.crashreport.common.info.b.f(this.g) == null) {
                a(null, false, 0, "network is not available", 0);
                return;
            }
            if (bArr != null && bArr.length != 0) {
                long a2 = this.m.a(this.t);
                if (bArr.length + a2 >= PlaybackStateCompat.ACTION_SET_SHUFFLE_MODE) {
                    an.e("[Upload] Upload too much data, try next time: %d/%d", Long.valueOf(a2), Long.valueOf(PlaybackStateCompat.ACTION_SET_SHUFFLE_MODE));
                    a(null, false, 0, "over net consume: 2048K", 0);
                    return;
                }
                an.c("[Upload] Run upload task with cmd: %d", Integer.valueOf(this.h));
                if (this.g != null && this.j != null && this.k != null && this.l != null) {
                    StrategyBean c = this.k.c();
                    if (c == null) {
                        a(null, false, 0, "illegal local strategy", 0);
                        return;
                    }
                    HashMap hashMap = new HashMap();
                    hashMap.put("prodId", this.j.f());
                    hashMap.put("bundleId", this.j.d);
                    hashMap.put("appVer", this.j.o);
                    if (this.s != null) {
                        hashMap.putAll(this.s);
                    }
                    if (this.f) {
                        hashMap.put("cmd", Integer.toString(this.h));
                        hashMap.put(ConstantsAPI.Token.WX_TOKEN_PLATFORMID_KEY, Byte.toString((byte) 1));
                        this.j.getClass();
                        hashMap.put("sdkVer", "2.6.5");
                        hashMap.put("strategylastUpdateTime", Long.toString(c.p));
                        if (!this.m.a(hashMap)) {
                            a(null, false, 0, "failed to add security info to HTTP headers", 0);
                            return;
                        }
                        byte[] a3 = ap.a(bArr, 2);
                        if (a3 == null) {
                            a(null, false, 0, "failed to zip request body", 0);
                            return;
                        }
                        bArr = this.m.a(a3);
                        if (bArr == null) {
                            a(null, false, 0, "failed to encrypt request body", 0);
                            return;
                        }
                    }
                    a();
                    String str = this.q;
                    int i2 = 0;
                    int i3 = 0;
                    int i4 = -1;
                    while (true) {
                        int i5 = i2 + 1;
                        if (i2 < this.a) {
                            if (i5 > 1) {
                                an.d("[Upload] Failed to upload last time, wait and try(%d) again.", Integer.valueOf(i5));
                                ap.b(this.b);
                                if (i5 == this.a) {
                                    an.d("[Upload] Use the back-up url at the last time: %s", this.r);
                                    str = this.r;
                                }
                            }
                            an.c("[Upload] Send %d bytes", Integer.valueOf(bArr.length));
                            if (this.f) {
                                str = a(str);
                            }
                            an.c("[Upload] Upload to %s with cmd %d (pid=%d | tid=%d).", str, Integer.valueOf(this.h), Integer.valueOf(Process.myPid()), Integer.valueOf(Process.myTid()));
                            a = this.l.a(str, bArr, this, hashMap);
                            if (a == null) {
                                a(1, "Failed to upload for no response!");
                            } else {
                                map = this.l.b;
                                if (!this.f) {
                                    break;
                                }
                                if (!a(map)) {
                                    an.c("[Upload] Headers from server is not valid, just try again (pid=%d | tid=%d).", Integer.valueOf(Process.myPid()), Integer.valueOf(Process.myTid()));
                                    a(1, "[Upload] Failed to upload for no status header.");
                                    if (map != null) {
                                        for (Map.Entry<String, String> entry : map.entrySet()) {
                                            an.c(String.format("[key]: %s, [value]: %s", entry.getKey(), entry.getValue()), new Object[0]);
                                        }
                                    }
                                    an.c("[Upload] Failed to upload for no status header.", new Object[0]);
                                } else {
                                    try {
                                        parseInt = Integer.parseInt(map.get("status"));
                                    } catch (Throwable unused) {
                                    }
                                    try {
                                        an.c("[Upload] Status from server is %d (pid=%d | tid=%d).", Integer.valueOf(parseInt), Integer.valueOf(Process.myPid()), Integer.valueOf(Process.myTid()));
                                        if (parseInt != 0) {
                                            if (parseInt == 2) {
                                                if (this.d + this.e > 0) {
                                                    this.m.a(this.m.a(this.t) + this.d + this.e, this.t);
                                                }
                                                this.m.a(parseInt, (be) null);
                                                an.a("[Upload] Session ID is invalid, will try again immediately (pid=%d | tid=%d).", Integer.valueOf(Process.myPid()), Integer.valueOf(Process.myTid()));
                                                this.m.a(this.n, this.h, this.i, this.q, this.r, this.o, this.a, this.b, true, this.s);
                                                return;
                                            }
                                            a(null, false, 1, "status of server is " + parseInt, parseInt);
                                            return;
                                        }
                                        i4 = parseInt;
                                    } catch (Throwable unused2) {
                                        i4 = parseInt;
                                        a(1, "[Upload] Failed to upload for format of status header is invalid: " + Integer.toString(i4));
                                        i2 = i5;
                                        i3 = 1;
                                    }
                                }
                            }
                            i2 = i5;
                            i3 = 1;
                        } else {
                            a(null, false, i3, "failed after many attempts", 0);
                            return;
                        }
                    }
                    an.c("[Upload] Received %d bytes", Integer.valueOf(a.length));
                    if (this.f) {
                        if (a.length == 0) {
                            for (Map.Entry<String, String> entry2 : map.entrySet()) {
                                an.c("[Upload] HTTP headers from server: key = %s, value = %s", entry2.getKey(), entry2.getValue());
                            }
                            a(null, false, 1, "response data from server is empty", 0);
                            return;
                        }
                        byte[] b = this.m.b(a);
                        if (b == null) {
                            a(null, false, 1, "failed to decrypt response from server", 0);
                            return;
                        }
                        a = ap.b(b, 2);
                        if (a == null) {
                            a(null, false, 1, "failed unzip(Gzip) response from server", 0);
                            return;
                        }
                    }
                    be a4 = ah.a(a, c, this.f);
                    if (a4 == null) {
                        a(null, false, 1, "failed to decode response package", 0);
                        return;
                    }
                    if (this.f) {
                        this.m.a(i4, a4);
                    }
                    Object[] objArr = new Object[2];
                    objArr[0] = Integer.valueOf(a4.b);
                    if (a4.c != null) {
                        i = a4.c.length;
                    }
                    objArr[1] = Integer.valueOf(i);
                    an.c("[Upload] Response cmd is: %d, length of sBuffer is: %d", objArr);
                    if (!a(a4, this.j, this.k)) {
                        a(a4, false, 2, "failed to process response package", 0);
                        return;
                    } else {
                        a(a4, true, 2, "successfully uploaded", 0);
                        return;
                    }
                }
                a(null, false, 0, "illegal access error", 0);
                return;
            }
            a(null, false, 0, "request package is empty!", 0);
        } catch (Throwable th) {
            if (an.a(th)) {
                return;
            }
            th.printStackTrace();
        }
    }

    public void a(String str, long j, String str2) {
        this.c++;
        this.d += j;
    }

    public void a(long j) {
        this.e += j;
    }

    private static String a(String str) {
        if (ap.a(str)) {
            return str;
        }
        try {
            return String.format("%s?aid=%s", str, UUID.randomUUID().toString());
        } catch (Throwable th) {
            an.a(th);
            return str;
        }
    }

    private static boolean a(Map<String, String> map) {
        if (map == null || map.size() == 0) {
            an.d("[Upload] Headers is empty.", new Object[0]);
            return false;
        }
        if (!map.containsKey("status")) {
            an.d("[Upload] Headers does not contain %s", "status");
            return false;
        }
        if (!map.containsKey("Bugly-Version")) {
            an.d("[Upload] Headers does not contain %s", "Bugly-Version");
            return false;
        }
        String str = map.get("Bugly-Version");
        if (!str.contains("bugly")) {
            an.d("[Upload] Bugly version is not valid: %s", str);
            return false;
        }
        an.c("[Upload] Bugly version from headers is: %s", str);
        return true;
    }
}
