package io.requery.meta;

import java.util.Iterator;
import java.util.Set;

/* compiled from: Types.java */
/* loaded from: classes2.dex */
public final class u {
    private u() {
    }

    public static boolean b(Set<r<?>> set, Set<r<?>> set2) {
        Iterator<r<?>> it = set.iterator();
        while (it.hasNext()) {
            for (a<?, ?> aVar : it.next().getAttributes()) {
                if (aVar.aGO()) {
                    a aVar2 = aVar.aGL() != null ? aVar.aGL().get() : null;
                    if (aVar.aGF() != null) {
                        aVar2 = aVar.aGF().get();
                    }
                    if (aVar2 != null && set2.contains(aVar2.aGw())) {
                        return true;
                    }
                }
            }
        }
        return false;
    }
}
