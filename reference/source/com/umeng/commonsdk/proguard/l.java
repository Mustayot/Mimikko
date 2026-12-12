package com.umeng.commonsdk.proguard;

import com.umeng.commonsdk.proguard.l;
import com.umeng.commonsdk.proguard.s;
import java.io.Serializable;

/* compiled from: TBase.java */
/* loaded from: classes2.dex */
public interface l<T extends l<?, ?>, F extends s> extends Serializable {
    void clear();

    l<T, F> deepCopy();

    F fieldForId(int i);

    void read(ak akVar) throws r;

    void write(ak akVar) throws r;
}
