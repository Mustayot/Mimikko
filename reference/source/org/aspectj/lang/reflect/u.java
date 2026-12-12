package org.aspectj.lang.reflect;

/* compiled from: NoSuchAdviceException.java */
/* loaded from: classes2.dex */
public class u extends Exception {
    private static final long serialVersionUID = 3256444698657634352L;
    private String name;

    public u(String str) {
        this.name = str;
    }

    public String getName() {
        return this.name;
    }
}
