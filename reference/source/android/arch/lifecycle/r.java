package android.arch.lifecycle;

import java.util.HashMap;
import java.util.Iterator;

/* compiled from: ViewModelStore.java */
/* loaded from: classes.dex */
public class r {
    private final HashMap<String, p> bY = new HashMap<>();

    final void a(String str, p pVar) {
        p put = this.bY.put(str, pVar);
        if (put != null) {
            put.onCleared();
        }
    }

    final p k(String str) {
        return this.bY.get(str);
    }

    public final void clear() {
        Iterator<p> it = this.bY.values().iterator();
        while (it.hasNext()) {
            it.next().onCleared();
        }
        this.bY.clear();
    }
}
