package com.android.launcher3.util;

/* compiled from: Provider.java */
/* loaded from: classes.dex */
public abstract class w<T> {
    public abstract T get();

    public static <T> w<T> of(final T t) {
        return new w<T>() { // from class: com.android.launcher3.util.w.1
            @Override // com.android.launcher3.util.w
            public T get() {
                return (T) t;
            }
        };
    }
}
