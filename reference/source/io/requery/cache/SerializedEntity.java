package io.requery.cache;

import io.requery.meta.r;
import io.requery.proxy.PropertyState;
import io.requery.proxy.i;
import java.io.IOException;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.Serializable;

/* loaded from: classes2.dex */
class SerializedEntity<E> implements Serializable {
    private transient E entity;
    private final Class<E> entityClass;

    public SerializedEntity(Class<E> cls, E e) {
        this.entityClass = cls;
        this.entity = e;
    }

    private void readObject(ObjectInputStream objectInputStream) throws IOException, ClassNotFoundException {
        objectInputStream.defaultReadObject();
        r an = e.an(this.entityClass);
        this.entity = (E) an.aHi().get();
        i iVar = (i) an.aHj().apply(this.entity);
        for (io.requery.meta.a<E, ?> aVar : an.getAttributes()) {
            if (aVar.aGO()) {
                iVar.a(aVar, PropertyState.FETCH);
            } else {
                iVar.setObject(aVar, objectInputStream.readObject(), PropertyState.LOADED);
            }
        }
    }

    private void writeObject(ObjectOutputStream objectOutputStream) throws IOException {
        objectOutputStream.defaultWriteObject();
        r an = e.an(this.entityClass);
        i iVar = (i) an.aHj().apply(this.entity);
        for (io.requery.meta.a aVar : an.getAttributes()) {
            if (!aVar.aGO()) {
                objectOutputStream.writeObject(iVar.a(aVar, false));
            }
        }
    }

    public E getEntity() {
        return this.entity;
    }
}
