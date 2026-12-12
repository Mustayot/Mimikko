package com.umeng.commonsdk.proguard;

/* compiled from: TTransportException.java */
/* loaded from: classes2.dex */
public class az extends r {
    public static final int a = 0;
    public static final int b = 1;
    public static final int c = 2;
    public static final int d = 3;
    public static final int e = 4;
    private static final long g = 1;
    protected int f;

    public az() {
        this.f = 0;
    }

    public az(int i) {
        this.f = 0;
        this.f = i;
    }

    public az(int i, String str) {
        super(str);
        this.f = 0;
        this.f = i;
    }

    public az(String str) {
        super(str);
        this.f = 0;
    }

    public az(int i, Throwable th) {
        super(th);
        this.f = 0;
        this.f = i;
    }

    public az(Throwable th) {
        super(th);
        this.f = 0;
    }

    public az(String str, Throwable th) {
        super(str, th);
        this.f = 0;
    }

    public az(int i, String str, Throwable th) {
        super(str, th);
        this.f = 0;
        this.f = i;
    }

    public int a() {
        return this.f;
    }
}
