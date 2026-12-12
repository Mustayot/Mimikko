package com.bumptech.glide.load;

import android.content.Context;
import android.support.annotation.NonNull;
import com.bumptech.glide.load.engine.t;
import java.security.MessageDigest;
import java.util.Arrays;
import java.util.Collection;
import java.util.Iterator;

/* compiled from: MultiTransformation.java */
/* loaded from: classes.dex */
public class e<T> implements j<T> {
    private final Collection<? extends j<T>> axF;

    @SafeVarargs
    public e(@NonNull j<T>... jVarArr) {
        if (jVarArr.length == 0) {
            throw new IllegalArgumentException("MultiTransformation must contain at least one Transformation");
        }
        this.axF = Arrays.asList(jVarArr);
    }

    public e(@NonNull Collection<? extends j<T>> collection) {
        if (collection.isEmpty()) {
            throw new IllegalArgumentException("MultiTransformation must contain at least one Transformation");
        }
        this.axF = collection;
    }

    @Override // com.bumptech.glide.load.j
    @NonNull
    public t<T> a(@NonNull Context context, @NonNull t<T> tVar, int i, int i2) {
        Iterator<? extends j<T>> it = this.axF.iterator();
        t<T> tVar2 = tVar;
        while (it.hasNext()) {
            t<T> a = it.next().a(context, tVar2, i, i2);
            if (tVar2 != null && !tVar2.equals(tVar) && !tVar2.equals(a)) {
                tVar2.recycle();
            }
            tVar2 = a;
        }
        return tVar2;
    }

    @Override // com.bumptech.glide.load.d
    public boolean equals(Object obj) {
        if (obj instanceof e) {
            return this.axF.equals(((e) obj).axF);
        }
        return false;
    }

    @Override // com.bumptech.glide.load.d
    public int hashCode() {
        return this.axF.hashCode();
    }

    @Override // com.bumptech.glide.load.d
    public void a(@NonNull MessageDigest messageDigest) {
        Iterator<? extends j<T>> it = this.axF.iterator();
        while (it.hasNext()) {
            it.next().a(messageDigest);
        }
    }
}
