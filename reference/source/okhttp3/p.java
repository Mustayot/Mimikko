package okhttp3;

import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Deque;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.SynchronousQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import javax.annotation.Nullable;
import okhttp3.aa;
import okhttp3.internal.Util;

/* compiled from: Dispatcher.java */
/* loaded from: classes.dex */
public final class p {

    @Nullable
    private Runnable dWI;

    @Nullable
    private ExecutorService executorService;
    private int dWG = 64;
    private int dWH = 5;
    private final Deque<aa.a> dWJ = new ArrayDeque();
    private final Deque<aa.a> dWK = new ArrayDeque();
    private final Deque<aa> dWL = new ArrayDeque();

    public p(ExecutorService executorService) {
        this.executorService = executorService;
    }

    public p() {
    }

    public synchronized ExecutorService aSk() {
        if (this.executorService == null) {
            this.executorService = new ThreadPoolExecutor(0, Integer.MAX_VALUE, 60L, TimeUnit.SECONDS, new SynchronousQueue(), Util.threadFactory("OkHttp Dispatcher", false));
        }
        return this.executorService;
    }

    public synchronized void se(int i) {
        if (i < 1) {
            throw new IllegalArgumentException("max < 1: " + i);
        }
        this.dWG = i;
        aSn();
    }

    public synchronized int aSl() {
        return this.dWG;
    }

    public synchronized void sf(int i) {
        if (i < 1) {
            throw new IllegalArgumentException("max < 1: " + i);
        }
        this.dWH = i;
        aSn();
    }

    public synchronized int aSm() {
        return this.dWH;
    }

    public synchronized void J(@Nullable Runnable runnable) {
        this.dWI = runnable;
    }

    synchronized void a(aa.a aVar) {
        if (this.dWK.size() < this.dWG && b(aVar) < this.dWH) {
            this.dWK.add(aVar);
            aSk().execute(aVar);
        } else {
            this.dWJ.add(aVar);
        }
    }

    public synchronized void cancelAll() {
        Iterator<aa.a> it = this.dWJ.iterator();
        while (it.hasNext()) {
            it.next().aTD().cancel();
        }
        Iterator<aa.a> it2 = this.dWK.iterator();
        while (it2.hasNext()) {
            it2.next().aTD().cancel();
        }
        Iterator<aa> it3 = this.dWL.iterator();
        while (it3.hasNext()) {
            it3.next().cancel();
        }
    }

    private void aSn() {
        if (this.dWK.size() < this.dWG && !this.dWJ.isEmpty()) {
            Iterator<aa.a> it = this.dWJ.iterator();
            while (it.hasNext()) {
                aa.a next = it.next();
                if (b(next) < this.dWH) {
                    it.remove();
                    this.dWK.add(next);
                    aSk().execute(next);
                }
                if (this.dWK.size() >= this.dWG) {
                    return;
                }
            }
        }
    }

    private int b(aa.a aVar) {
        int i = 0;
        for (aa.a aVar2 : this.dWK) {
            if (!aVar2.aTD().forWebSocket && aVar2.aSK().equals(aVar.aSK())) {
                i++;
            }
        }
        return i;
    }

    synchronized void a(aa aaVar) {
        this.dWL.add(aaVar);
    }

    void c(aa.a aVar) {
        a(this.dWK, aVar, true);
    }

    void b(aa aaVar) {
        a(this.dWL, aaVar, false);
    }

    private <T> void a(Deque<T> deque, T t, boolean z) {
        int aSr;
        Runnable runnable;
        synchronized (this) {
            if (!deque.remove(t)) {
                throw new AssertionError("Call wasn't in-flight!");
            }
            if (z) {
                aSn();
            }
            aSr = aSr();
            runnable = this.dWI;
        }
        if (aSr != 0 || runnable == null) {
            return;
        }
        runnable.run();
    }

    public synchronized List<e> aSo() {
        ArrayList arrayList;
        arrayList = new ArrayList();
        Iterator<aa.a> it = this.dWJ.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().aTD());
        }
        return Collections.unmodifiableList(arrayList);
    }

    public synchronized List<e> aSp() {
        ArrayList arrayList;
        arrayList = new ArrayList();
        arrayList.addAll(this.dWL);
        Iterator<aa.a> it = this.dWK.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().aTD());
        }
        return Collections.unmodifiableList(arrayList);
    }

    public synchronized int aSq() {
        return this.dWJ.size();
    }

    public synchronized int aSr() {
        return this.dWK.size() + this.dWL.size();
    }
}
