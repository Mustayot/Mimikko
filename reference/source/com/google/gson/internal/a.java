package com.google.gson.internal;

/* compiled from: $Gson$Preconditions.java */
/* loaded from: classes.dex */
public final class a {
    private a() {
        throw new UnsupportedOperationException();
    }

    public static <T> T checkNotNull(T t) {
        if (t != null) {
            return t;
        }
        throw new NullPointerException();
    }

    public static void checkArgument(boolean z) {
        if (!z) {
            throw new IllegalArgumentException();
        }
    }
}
