package io.requery.meta;

import java.util.HashSet;
import java.util.Set;

/* compiled from: EntityModelBuilder.java */
/* loaded from: classes2.dex */
public class g {
    private final String name;
    private final Set<r<?>> types = new HashSet();

    public g(String str) {
        this.name = str;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public g d(r<?> rVar) {
        this.types.add(io.requery.util.i.cO(rVar));
        return this;
    }

    public f aHn() {
        return new i(this.name, this.types);
    }
}
