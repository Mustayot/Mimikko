package io.requery.meta;

import def.btu;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashSet;

/* compiled from: ImmutableType.java */
/* loaded from: classes2.dex */
final class j<T> extends d<T> {
    j(s<T> sVar) {
        this.dEX = sVar.aGr();
        this.dEY = sVar.aGZ();
        this.name = sVar.getName();
        this.dFa = sVar.xU();
        this.dFc = sVar.isReadOnly();
        this.dFd = sVar.isImmutable();
        this.dFe = sVar.aHd();
        this.dFb = sVar.aHc();
        this.dFh = sVar.aHi();
        this.dCX = sVar.aHj();
        this.dFj = sVar.aHk();
        this.dFk = sVar.aHl();
        this.dFl = sVar.aHg();
        this.dFm = sVar.aHh();
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        LinkedHashSet linkedHashSet2 = new LinkedHashSet();
        for (a aVar : sVar.getAttributes()) {
            bO(aVar);
            linkedHashSet.add(aVar);
            if (aVar.aGS()) {
                linkedHashSet2.add(aVar);
            }
        }
        this.dFf = Collections.unmodifiableSet(linkedHashSet);
        this.dFn = Collections.unmodifiableSet(linkedHashSet2);
        if (linkedHashSet2.size() == 1) {
            this.dFo = (a) linkedHashSet2.iterator().next();
        }
        Iterator<o<?>> it = sVar.dFg.iterator();
        while (it.hasNext()) {
            bO(it.next());
        }
        if (this.dFh == null) {
            this.dFh = new btu<T>() { // from class: io.requery.meta.j.1
                @Override // def.btu
                public T get() {
                    try {
                        return j.this.aGr().newInstance();
                    } catch (IllegalAccessException | InstantiationException e) {
                        throw new RuntimeException(e);
                    }
                }
            };
        }
    }

    private void bO(Object obj) {
        if (obj instanceof t) {
            ((t) obj).c(this);
            return;
        }
        throw new UnsupportedOperationException();
    }
}
