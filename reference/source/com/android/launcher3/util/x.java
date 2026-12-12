package com.android.launcher3.util;

/* compiled from: RunnableWithId.java */
/* loaded from: classes.dex */
public abstract class x implements Runnable {
    public static final int ana = 1;
    public static final int anb = 2;
    public final int id;

    public x(int i) {
        this.id = i;
    }

    public boolean equals(Object obj) {
        return (obj instanceof x) && ((x) obj).id == this.id;
    }
}
