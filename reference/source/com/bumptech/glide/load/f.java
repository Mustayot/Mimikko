package com.bumptech.glide.load;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import def.rx;
import java.security.MessageDigest;

/* compiled from: Option.java */
/* loaded from: classes.dex */
public final class f<T> {
    private static final a<Object> axG = new a<Object>() { // from class: com.bumptech.glide.load.f.1
        @Override // com.bumptech.glide.load.f.a
        public void a(@NonNull byte[] bArr, @NonNull Object obj, @NonNull MessageDigest messageDigest) {
        }
    };
    private final a<T> axH;
    private volatile byte[] axI;
    private final T defaultValue;
    private final String key;

    /* compiled from: Option.java */
    public interface a<T> {
        void a(@NonNull byte[] bArr, @NonNull T t, @NonNull MessageDigest messageDigest);
    }

    @NonNull
    public static <T> f<T> aS(@NonNull String str) {
        return new f<>(str, null, wV());
    }

    @NonNull
    public static <T> f<T> e(@NonNull String str, @NonNull T t) {
        return new f<>(str, t, wV());
    }

    @NonNull
    public static <T> f<T> a(@NonNull String str, @NonNull a<T> aVar) {
        return new f<>(str, null, aVar);
    }

    @NonNull
    public static <T> f<T> a(@NonNull String str, @Nullable T t, @NonNull a<T> aVar) {
        return new f<>(str, t, aVar);
    }

    private f(@NonNull String str, @Nullable T t, @NonNull a<T> aVar) {
        this.key = rx.bg(str);
        this.defaultValue = t;
        this.axH = (a) rx.checkNotNull(aVar);
    }

    @Nullable
    public T getDefaultValue() {
        return this.defaultValue;
    }

    public void a(@NonNull T t, @NonNull MessageDigest messageDigest) {
        this.axH.a(wU(), t, messageDigest);
    }

    @NonNull
    private byte[] wU() {
        if (this.axI == null) {
            this.axI = this.key.getBytes(d.axE);
        }
        return this.axI;
    }

    public boolean equals(Object obj) {
        if (obj instanceof f) {
            return this.key.equals(((f) obj).key);
        }
        return false;
    }

    public int hashCode() {
        return this.key.hashCode();
    }

    @NonNull
    private static <T> a<T> wV() {
        return (a<T>) axG;
    }

    public String toString() {
        return "Option{key='" + this.key + "'}";
    }
}
