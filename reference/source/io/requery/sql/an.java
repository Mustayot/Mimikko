package io.requery.sql;

/* compiled from: OptimisticLockException.java */
/* loaded from: classes2.dex */
public class an extends io.requery.w {
    private final Object entity;

    an(Object obj, Object obj2) {
        super("Couldn't update (" + obj + ") with version " + obj2 + " entity may have been modified or deleted");
        this.entity = obj;
    }

    public Object entity() {
        return this.entity;
    }
}
