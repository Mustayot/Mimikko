package io.requery.query;

import def.btr;
import def.btu;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Queue;
import java.util.Spliterator;
import java.util.Spliterators;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.stream.Stream;
import java.util.stream.StreamSupport;

/* compiled from: BaseResult.java */
/* loaded from: classes2.dex */
public abstract class d<E> implements aj<E>, io.requery.util.c<E> {
    private final Integer dFM;
    private final Queue<io.requery.util.d<E>> dFN;
    private final AtomicBoolean dFO;

    @Override // io.requery.query.aj
    public abstract io.requery.util.d<E> cl(int i, int i2);

    protected d() {
        this(null);
    }

    protected d(Integer num) {
        this.dFM = num;
        this.dFN = new ConcurrentLinkedQueue();
        this.dFO = new AtomicBoolean();
    }

    @Override // io.requery.query.aj
    public List<E> ve() {
        ArrayList arrayList = this.dFM == null ? new ArrayList() : new ArrayList(this.dFM.intValue());
        f(arrayList);
        return Collections.unmodifiableList(arrayList);
    }

    @Override // io.requery.query.aj
    public <C extends Collection<E>> C f(C c) {
        io.requery.util.d<E> it = iterator();
        while (true) {
            Throwable th = null;
            try {
                try {
                    if (!it.hasNext()) {
                        break;
                    }
                    c.add(it.next());
                } finally {
                }
            } catch (Throwable th2) {
                if (it != null) {
                    if (th != null) {
                        try {
                            it.close();
                        } catch (Throwable th3) {
                            th.addSuppressed(th3);
                        }
                    } else {
                        it.close();
                    }
                }
                throw th2;
            }
        }
        if (it != null) {
            it.close();
        }
        return c;
    }

    /* JADX WARN: Removed duplicated region for block: B:15:0x0016  */
    @Override // io.requery.query.aj
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public E first() {
        Throwable th;
        io.requery.util.d<E> it = iterator();
        try {
            E next = it.next();
            if (it != null) {
                it.close();
            }
            return next;
        } catch (Throwable th2) {
            th = th2;
            th = null;
            if (it != null) {
            }
            throw th;
        }
    }

    @Override // io.requery.query.aj
    public E bR(E e) {
        io.requery.util.d<E> it = iterator();
        Throwable th = null;
        try {
            try {
                if (!it.hasNext()) {
                    if (it != null) {
                        it.close();
                    }
                    return e;
                }
                E next = it.next();
                if (it != null) {
                    it.close();
                }
                return next;
            } finally {
            }
        } catch (Throwable th2) {
            if (it != null) {
                if (th != null) {
                    try {
                        it.close();
                    } catch (Throwable th3) {
                        th.addSuppressed(th3);
                    }
                } else {
                    it.close();
                }
            }
            throw th2;
        }
    }

    @Override // io.requery.query.aj
    public E g(btu<E> btuVar) {
        io.requery.util.d<E> it = iterator();
        Throwable th = null;
        try {
            try {
                if (it.hasNext()) {
                    E next = it.next();
                    if (it != null) {
                        it.close();
                    }
                    return next;
                }
                if (it != null) {
                    it.close();
                }
                return btuVar.get();
            } finally {
            }
        } catch (Throwable th2) {
            if (it != null) {
                if (th != null) {
                    try {
                        it.close();
                    } catch (Throwable th3) {
                        th.addSuppressed(th3);
                    }
                } else {
                    it.close();
                }
            }
            throw th2;
        }
    }

    @Override // io.requery.query.aj
    public E aHI() {
        return bR(null);
    }

    @Override // java.lang.Iterable
    /* renamed from: aHJ */
    public io.requery.util.d<E> iterator() {
        if (this.dFO.get()) {
            throw new IllegalStateException();
        }
        io.requery.util.d<E> cl = cl(0, Integer.MAX_VALUE);
        this.dFN.add(cl);
        return cl;
    }

    @Override // io.requery.query.aj
    public Stream<E> stream() {
        Spliterator spliterator;
        final io.requery.util.d<E> it = iterator();
        if (this.dFM == null) {
            spliterator = Spliterators.spliteratorUnknownSize(it, 0);
        } else {
            spliterator = Spliterators.spliterator(it, this.dFM.intValue(), 0);
        }
        return (Stream) StreamSupport.stream(spliterator, false).onClose(new Runnable() { // from class: io.requery.query.d.1
            @Override // java.lang.Runnable
            public void run() {
                it.close();
            }
        });
    }

    @Override // io.requery.query.aj
    public void a(btr<? super E> btrVar) {
        io.requery.util.d<E> it = iterator();
        while (true) {
            Throwable th = null;
            try {
                try {
                    if (!it.hasNext()) {
                        break;
                    } else {
                        btrVar.accept(it.next());
                    }
                } catch (Throwable th2) {
                    th = th2;
                    throw th;
                }
            } catch (Throwable th3) {
                if (it != null) {
                    if (th != null) {
                        try {
                            it.close();
                        } catch (Throwable th4) {
                            th.addSuppressed(th4);
                        }
                    } else {
                        it.close();
                    }
                }
                throw th3;
            }
        }
        if (it != null) {
            it.close();
        }
    }

    @Override // io.requery.query.aj
    public <K> Map<K, E> a(l<K> lVar) {
        return a(lVar, new HashMap());
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // io.requery.query.aj
    public <K> Map<K, E> a(l<K> lVar, Map<K, E> map) {
        io.requery.util.d<E> it = iterator();
        while (true) {
            Throwable th = null;
            try {
                try {
                    if (!it.hasNext()) {
                        if (it != null) {
                            it.close();
                        }
                        return map;
                    }
                    E next = it.next();
                    io.requery.meta.r aGw = lVar instanceof io.requery.meta.a ? ((io.requery.meta.a) lVar).aGw() : null;
                    if (aGw != null) {
                        map.put(((io.requery.proxy.i) aGw.aHj().apply(next)).c((io.requery.meta.a) lVar), next);
                    } else if (next instanceof au) {
                        map.put(((au) next).get(lVar), next);
                    } else {
                        throw new UnsupportedOperationException();
                    }
                } finally {
                }
            } catch (Throwable th2) {
                if (it != null) {
                    if (th != null) {
                        try {
                            it.close();
                        } catch (Throwable th3) {
                            th.addSuppressed(th3);
                        }
                    } else {
                        it.close();
                    }
                }
                throw th2;
            }
        }
    }

    @Override // io.requery.query.aj, java.lang.AutoCloseable
    public void close() {
        if (this.dFO.compareAndSet(false, true)) {
            io.requery.util.d<E> poll = this.dFN.poll();
            while (poll != null) {
                poll.close();
                poll = this.dFN.poll();
            }
        }
    }
}
