package com.android.launcher3.util;

import java.util.ArrayList;
import java.util.Collection;
import java.util.HashMap;
import java.util.Map;

/* compiled from: MultiHashMap.java */
/* loaded from: classes.dex */
public class r<K, V> extends HashMap<K, ArrayList<V>> {
    public r() {
    }

    public r(int i) {
        super(i);
    }

    public void addToList(K k, V v) {
        ArrayList arrayList = (ArrayList) get(k);
        if (arrayList == null) {
            ArrayList arrayList2 = new ArrayList();
            arrayList2.add(v);
            put(k, arrayList2);
            return;
        }
        arrayList.add(v);
    }

    @Override // java.util.HashMap, java.util.AbstractMap
    public r<K, V> clone() {
        r<K, V> rVar = new r<>(size());
        for (Map.Entry<K, V> entry : entrySet()) {
            rVar.put(entry.getKey(), new ArrayList((Collection) entry.getValue()));
        }
        return rVar;
    }
}
