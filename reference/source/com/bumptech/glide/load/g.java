package com.bumptech.glide.load;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.support.v4.util.ArrayMap;
import android.support.v4.util.SimpleArrayMap;
import def.rp;
import java.security.MessageDigest;

/* compiled from: Options.java */
/* loaded from: classes.dex */
public final class g implements d {
    private final ArrayMap<f<?>, Object> axJ = new rp();

    public void a(@NonNull g gVar) {
        this.axJ.putAll((SimpleArrayMap<? extends f<?>, ? extends Object>) gVar.axJ);
    }

    @NonNull
    public <T> g a(@NonNull f<T> fVar, @NonNull T t) {
        this.axJ.put(fVar, t);
        return this;
    }

    @Nullable
    public <T> T a(@NonNull f<T> fVar) {
        return this.axJ.containsKey(fVar) ? (T) this.axJ.get(fVar) : fVar.getDefaultValue();
    }

    @Override // com.bumptech.glide.load.d
    public boolean equals(Object obj) {
        if (obj instanceof g) {
            return this.axJ.equals(((g) obj).axJ);
        }
        return false;
    }

    @Override // com.bumptech.glide.load.d
    public int hashCode() {
        return this.axJ.hashCode();
    }

    @Override // com.bumptech.glide.load.d
    public void a(@NonNull MessageDigest messageDigest) {
        for (int i = 0; i < this.axJ.size(); i++) {
            a(this.axJ.keyAt(i), this.axJ.valueAt(i), messageDigest);
        }
    }

    public String toString() {
        return "Options{values=" + this.axJ + '}';
    }

    /* JADX WARN: Multi-variable type inference failed */
    private static <T> void a(@NonNull f<T> fVar, @NonNull Object obj, @NonNull MessageDigest messageDigest) {
        fVar.a((f<T>) obj, messageDigest);
    }
}
