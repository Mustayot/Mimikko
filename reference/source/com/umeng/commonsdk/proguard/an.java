package com.umeng.commonsdk.proguard;

import com.umeng.commonsdk.proguard.ae;
import def.byx;

/* compiled from: TProtocolUtil.java */
/* loaded from: classes2.dex */
public class an {
    private static int a = Integer.MAX_VALUE;

    public static void a(int i) {
        a = i;
    }

    public static void a(ak akVar, byte b) throws r {
        a(akVar, b, a);
    }

    public static void a(ak akVar, byte b, int i) throws r {
        if (i <= 0) {
            throw new r("Maximum skip depth exceeded");
        }
        int i2 = 0;
        switch (b) {
            case 2:
                akVar.t();
                return;
            case 3:
                akVar.u();
                return;
            case 4:
                akVar.y();
                return;
            case 5:
            case 7:
            case 9:
            default:
                return;
            case 6:
                akVar.v();
                return;
            case 8:
                akVar.w();
                return;
            case 10:
                akVar.x();
                return;
            case 11:
                akVar.A();
                return;
            case 12:
                akVar.j();
                while (true) {
                    af l = akVar.l();
                    if (l.b != 0) {
                        a(akVar, l.b, i - 1);
                        akVar.m();
                    } else {
                        akVar.k();
                        return;
                    }
                }
            case 13:
                ah n = akVar.n();
                while (i2 < n.c) {
                    int i3 = i - 1;
                    a(akVar, n.a, i3);
                    a(akVar, n.b, i3);
                    i2++;
                }
                akVar.o();
                return;
            case 14:
                ao r = akVar.r();
                while (i2 < r.b) {
                    a(akVar, r.a, i - 1);
                    i2++;
                }
                akVar.s();
                return;
            case 15:
                ag p = akVar.p();
                while (i2 < p.b) {
                    a(akVar, p.a, i - 1);
                    i2++;
                }
                akVar.q();
                return;
        }
    }

    public static am a(byte[] bArr, am amVar) {
        if (bArr[0] > 16) {
            return new ae.a();
        }
        return (bArr.length <= 1 || (bArr[1] & byx.MIN_VALUE) == 0) ? amVar : new ae.a();
    }
}
