package com.annimon.stream.operator;

import def.id;
import def.kv;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.Queue;

/* loaded from: classes.dex */
public class ObjMerge<T> extends kv<T> {
    private final Iterator<? extends T> atH;
    private final Iterator<? extends T> atI;
    private final id<? super T, ? super T, MergeResult> atW;
    private final Queue<T> atX = new LinkedList();
    private final Queue<T> atY = new LinkedList();

    public enum MergeResult {
        TAKE_FIRST,
        TAKE_SECOND
    }

    public ObjMerge(Iterator<? extends T> it, Iterator<? extends T> it2, id<? super T, ? super T, MergeResult> idVar) {
        this.atH = it;
        this.atI = it2;
        this.atW = idVar;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        return !this.atX.isEmpty() || !this.atY.isEmpty() || this.atH.hasNext() || this.atI.hasNext();
    }

    @Override // def.kv
    public T vx() {
        if (!this.atX.isEmpty()) {
            T poll = this.atX.poll();
            return this.atI.hasNext() ? d(poll, this.atI.next()) : poll;
        }
        if (!this.atY.isEmpty()) {
            T poll2 = this.atY.poll();
            return this.atH.hasNext() ? d(this.atH.next(), poll2) : poll2;
        }
        if (!this.atH.hasNext()) {
            return this.atI.next();
        }
        if (!this.atI.hasNext()) {
            return this.atH.next();
        }
        return d(this.atH.next(), this.atI.next());
    }

    /* renamed from: com.annimon.stream.operator.ObjMerge$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] atZ = new int[MergeResult.values().length];

        static {
            try {
                atZ[MergeResult.TAKE_FIRST.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                atZ[MergeResult.TAKE_SECOND.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
        }
    }

    private T d(T t, T t2) {
        if (AnonymousClass1.atZ[this.atW.apply(t, t2).ordinal()] == 1) {
            this.atY.add(t2);
            return t;
        }
        this.atX.add(t);
        return t2;
    }
}
