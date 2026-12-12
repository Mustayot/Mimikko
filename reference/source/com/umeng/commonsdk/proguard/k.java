package com.umeng.commonsdk.proguard;

/* compiled from: TApplicationException.java */
/* loaded from: classes2.dex */
public class k extends r {
    public static final int a = 0;
    public static final int b = 1;
    public static final int c = 2;
    public static final int d = 3;
    public static final int e = 4;
    public static final int f = 5;
    public static final int g = 6;
    public static final int h = 7;
    private static final ap j = new ap("TApplicationException");
    private static final af k = new af("message", (byte) 11, 1);
    private static final af l = new af("type", (byte) 8, 2);
    private static final long m = 1;
    protected int i;

    public k() {
        this.i = 0;
    }

    public k(int i) {
        this.i = 0;
        this.i = i;
    }

    public k(int i, String str) {
        super(str);
        this.i = 0;
        this.i = i;
    }

    public k(String str) {
        super(str);
        this.i = 0;
    }

    public int a() {
        return this.i;
    }

    public static k a(ak akVar) throws r {
        akVar.j();
        String str = null;
        int i = 0;
        while (true) {
            af l2 = akVar.l();
            if (l2.b != 0) {
                switch (l2.c) {
                    case 1:
                        if (l2.b == 11) {
                            str = akVar.z();
                            break;
                        } else {
                            an.a(akVar, l2.b);
                            break;
                        }
                    case 2:
                        if (l2.b == 8) {
                            i = akVar.w();
                            break;
                        } else {
                            an.a(akVar, l2.b);
                            break;
                        }
                    default:
                        an.a(akVar, l2.b);
                        break;
                }
                akVar.m();
            } else {
                akVar.k();
                return new k(i, str);
            }
        }
    }

    public void b(ak akVar) throws r {
        akVar.a(j);
        if (getMessage() != null) {
            akVar.a(k);
            akVar.a(getMessage());
            akVar.c();
        }
        akVar.a(l);
        akVar.a(this.i);
        akVar.c();
        akVar.d();
        akVar.b();
    }
}
