package com.android.launcher3.shortcuts;

import android.annotation.TargetApi;
import android.util.ArrayMap;
import android.util.LruCache;
import java.util.Iterator;
import java.util.List;

/* compiled from: ShortcutCache.java */
@TargetApi(24)
/* loaded from: classes.dex */
public class b {
    private static final int CACHE_SIZE = 30;
    private final LruCache<f, e> ajh = new LruCache<>(30);
    private final ArrayMap<f, e> aji = new ArrayMap<>();

    public void w(List<e> list) {
        Iterator<e> it = list.iterator();
        while (it.hasNext()) {
            f a = f.a(it.next());
            this.ajh.remove(a);
            this.aji.remove(a);
        }
    }

    public e c(f fVar) {
        if (this.aji.containsKey(fVar)) {
            return this.aji.get(fVar);
        }
        return this.ajh.get(fVar);
    }

    public void a(f fVar, e eVar) {
        if (eVar.isPinned()) {
            this.aji.put(fVar, eVar);
        } else {
            this.ajh.put(fVar, eVar);
        }
    }
}
