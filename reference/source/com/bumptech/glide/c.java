package com.bumptech.glide;

import android.support.annotation.NonNull;
import def.rf;
import def.ri;

/* compiled from: GenericTransitionOptions.java */
/* loaded from: classes.dex */
public final class c<TranscodeType> extends m<c<TranscodeType>, TranscodeType> {
    @NonNull
    public static <TranscodeType> c<TranscodeType> vF() {
        return new c().wi();
    }

    @NonNull
    public static <TranscodeType> c<TranscodeType> cf(int i) {
        return new c().cj(i);
    }

    @NonNull
    public static <TranscodeType> c<TranscodeType> a(@NonNull ri.a aVar) {
        return new c().b(aVar);
    }

    @NonNull
    public static <TranscodeType> c<TranscodeType> a(@NonNull rf<? super TranscodeType> rfVar) {
        return new c().b(rfVar);
    }
}
