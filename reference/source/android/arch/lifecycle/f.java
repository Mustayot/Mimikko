package android.arch.lifecycle;

import android.arch.lifecycle.Lifecycle;
import android.support.annotation.MainThread;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.util.Log;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.Map;

/* compiled from: LifecycleRegistry.java */
/* loaded from: classes.dex */
public class f extends Lifecycle {
    private static final String LOG_TAG = "LifecycleRegistry";
    private final WeakReference<e> bu;
    private def.e<d, a> bs = new def.e<>();
    private int bv = 0;
    private boolean bw = false;
    private boolean bx = false;
    private ArrayList<Lifecycle.State> by = new ArrayList<>();
    private Lifecycle.State bt = Lifecycle.State.INITIALIZED;

    public f(@NonNull e eVar) {
        this.bu = new WeakReference<>(eVar);
    }

    @MainThread
    public void a(@NonNull Lifecycle.State state) {
        b(state);
    }

    public void a(@NonNull Lifecycle.Event event) {
        b(b(event));
    }

    private void b(Lifecycle.State state) {
        if (this.bt == state) {
            return;
        }
        this.bt = state;
        if (this.bw || this.bv != 0) {
            this.bx = true;
            return;
        }
        this.bw = true;
        sync();
        this.bw = false;
    }

    private boolean ac() {
        if (this.bs.size() == 0) {
            return true;
        }
        Lifecycle.State state = this.bs.X().getValue().bt;
        Lifecycle.State state2 = this.bs.Y().getValue().bt;
        return state == state2 && this.bt == state2;
    }

    private Lifecycle.State c(d dVar) {
        Map.Entry<d, a> h = this.bs.h(dVar);
        return a(a(this.bt, h != null ? h.getValue().bt : null), this.by.isEmpty() ? null : this.by.get(this.by.size() - 1));
    }

    @Override // android.arch.lifecycle.Lifecycle
    public void a(@NonNull d dVar) {
        e eVar;
        a aVar = new a(dVar, this.bt == Lifecycle.State.DESTROYED ? Lifecycle.State.DESTROYED : Lifecycle.State.INITIALIZED);
        if (this.bs.putIfAbsent(dVar, aVar) == null && (eVar = this.bu.get()) != null) {
            boolean z = this.bv != 0 || this.bw;
            Lifecycle.State c = c(dVar);
            this.bv++;
            while (aVar.bt.compareTo(c) < 0 && this.bs.contains(dVar)) {
                c(aVar.bt);
                aVar.b(eVar, e(aVar.bt));
                ad();
                c = c(dVar);
            }
            if (!z) {
                sync();
            }
            this.bv--;
        }
    }

    private void ad() {
        this.by.remove(this.by.size() - 1);
    }

    private void c(Lifecycle.State state) {
        this.by.add(state);
    }

    @Override // android.arch.lifecycle.Lifecycle
    public void b(@NonNull d dVar) {
        this.bs.remove(dVar);
    }

    public int ae() {
        return this.bs.size();
    }

    @Override // android.arch.lifecycle.Lifecycle
    @NonNull
    public Lifecycle.State ab() {
        return this.bt;
    }

    static Lifecycle.State b(Lifecycle.Event event) {
        switch (event) {
            case ON_CREATE:
            case ON_STOP:
                return Lifecycle.State.CREATED;
            case ON_START:
            case ON_PAUSE:
                return Lifecycle.State.STARTED;
            case ON_RESUME:
                return Lifecycle.State.RESUMED;
            case ON_DESTROY:
                return Lifecycle.State.DESTROYED;
            default:
                throw new IllegalArgumentException("Unexpected event value " + event);
        }
    }

    private static Lifecycle.Event d(Lifecycle.State state) {
        switch (state) {
            case INITIALIZED:
                throw new IllegalArgumentException();
            case CREATED:
                return Lifecycle.Event.ON_DESTROY;
            case STARTED:
                return Lifecycle.Event.ON_STOP;
            case RESUMED:
                return Lifecycle.Event.ON_PAUSE;
            case DESTROYED:
                throw new IllegalArgumentException();
            default:
                throw new IllegalArgumentException("Unexpected state value " + state);
        }
    }

    private static Lifecycle.Event e(Lifecycle.State state) {
        switch (state) {
            case INITIALIZED:
            case DESTROYED:
                return Lifecycle.Event.ON_CREATE;
            case CREATED:
                return Lifecycle.Event.ON_START;
            case STARTED:
                return Lifecycle.Event.ON_RESUME;
            case RESUMED:
                throw new IllegalArgumentException();
            default:
                throw new IllegalArgumentException("Unexpected state value " + state);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    private void g(e eVar) {
        def.f<d, a>.d W = this.bs.W();
        while (W.hasNext() && !this.bx) {
            Map.Entry next = W.next();
            a aVar = (a) next.getValue();
            while (aVar.bt.compareTo(this.bt) < 0 && !this.bx && this.bs.contains(next.getKey())) {
                c(aVar.bt);
                aVar.b(eVar, e(aVar.bt));
                ad();
            }
        }
    }

    private void h(e eVar) {
        Iterator<Map.Entry<d, a>> descendingIterator = this.bs.descendingIterator();
        while (descendingIterator.hasNext() && !this.bx) {
            Map.Entry<d, a> next = descendingIterator.next();
            a value = next.getValue();
            while (value.bt.compareTo(this.bt) > 0 && !this.bx && this.bs.contains(next.getKey())) {
                Lifecycle.Event d = d(value.bt);
                c(b(d));
                value.b(eVar, d);
                ad();
            }
        }
    }

    private void sync() {
        e eVar = this.bu.get();
        if (eVar == null) {
            Log.w(LOG_TAG, "LifecycleOwner is garbage collected, you shouldn't try dispatch new events from it.");
            return;
        }
        while (!ac()) {
            this.bx = false;
            if (this.bt.compareTo(this.bs.X().getValue().bt) < 0) {
                h(eVar);
            }
            Map.Entry<d, a> Y = this.bs.Y();
            if (!this.bx && Y != null && this.bt.compareTo(Y.getValue().bt) > 0) {
                g(eVar);
            }
        }
        this.bx = false;
    }

    static Lifecycle.State a(@NonNull Lifecycle.State state, @Nullable Lifecycle.State state2) {
        return (state2 == null || state2.compareTo(state) >= 0) ? state : state2;
    }

    /* compiled from: LifecycleRegistry.java */
    static class a {
        GenericLifecycleObserver bA;
        Lifecycle.State bt;

        a(d dVar, Lifecycle.State state) {
            this.bA = h.i(dVar);
            this.bt = state;
        }

        void b(e eVar, Lifecycle.Event event) {
            Lifecycle.State b = f.b(event);
            this.bt = f.a(this.bt, b);
            this.bA.a(eVar, event);
            this.bt = b;
        }
    }
}
