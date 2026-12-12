package com.bumptech.glide;

import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.widget.AbsListView;
import def.qk;
import def.qv;
import def.re;
import def.rz;
import java.util.List;
import java.util.Queue;

/* compiled from: ListPreloader.java */
/* loaded from: classes.dex */
public class g<T> implements AbsListView.OnScrollListener {
    private final int auK;
    private final d auL;
    private final l auM;
    private final a<T> auN;
    private final b<T> auO;
    private int auP;
    private int auQ;
    private int auS;
    private int auR = -1;
    private boolean auT = true;

    /* compiled from: ListPreloader.java */
    public interface a<U> {
        @NonNull
        List<U> ci(int i);

        @Nullable
        k<?> x(@NonNull U u);
    }

    /* compiled from: ListPreloader.java */
    public interface b<T> {
        @Nullable
        int[] b(@NonNull T t, int i, int i2);
    }

    @Override // android.widget.AbsListView.OnScrollListener
    public void onScrollStateChanged(AbsListView absListView, int i) {
    }

    public g(@NonNull l lVar, @NonNull a<T> aVar, @NonNull b<T> bVar, int i) {
        this.auM = lVar;
        this.auN = aVar;
        this.auO = bVar;
        this.auK = i;
        this.auL = new d(i + 1);
    }

    @Override // android.widget.AbsListView.OnScrollListener
    public void onScroll(AbsListView absListView, int i, int i2, int i3) {
        this.auS = i3;
        if (i > this.auR) {
            f(i2 + i, true);
        } else if (i < this.auR) {
            f(i, false);
        }
        this.auR = i;
    }

    private void f(int i, boolean z) {
        if (this.auT != z) {
            this.auT = z;
            cancelAll();
        }
        aj(i, (z ? this.auK : -this.auK) + i);
    }

    private void aj(int i, int i2) {
        int min;
        int i3;
        if (i < i2) {
            i3 = Math.max(this.auP, i);
            min = i2;
        } else {
            min = Math.min(this.auQ, i);
            i3 = i2;
        }
        int min2 = Math.min(this.auS, min);
        int min3 = Math.min(this.auS, Math.max(0, i3));
        if (i < i2) {
            for (int i4 = min3; i4 < min2; i4++) {
                b(this.auN.ci(i4), i4, true);
            }
        } else {
            for (int i5 = min2 - 1; i5 >= min3; i5--) {
                b(this.auN.ci(i5), i5, false);
            }
        }
        this.auQ = min3;
        this.auP = min2;
    }

    private void b(List<T> list, int i, boolean z) {
        int size = list.size();
        if (z) {
            for (int i2 = 0; i2 < size; i2++) {
                a(list.get(i2), i, i2);
            }
            return;
        }
        for (int i3 = size - 1; i3 >= 0; i3--) {
            a(list.get(i3), i, i3);
        }
    }

    private void a(@Nullable T t, int i, int i2) {
        int[] b2;
        k<?> x;
        if (t == null || (b2 = this.auO.b(t, i, i2)) == null || (x = this.auN.x(t)) == null) {
            return;
        }
        x.b((k<?>) this.auL.ak(b2[0], b2[1]));
    }

    private void cancelAll() {
        for (int i = 0; i < this.auK; i++) {
            this.auM.d(this.auL.ak(0, 0));
        }
    }

    /* compiled from: ListPreloader.java */
    private static final class d {
        private final Queue<c> queue;

        d(int i) {
            this.queue = rz.dd(i);
            for (int i2 = 0; i2 < i; i2++) {
                this.queue.offer(new c());
            }
        }

        public c ak(int i, int i2) {
            c poll = this.queue.poll();
            this.queue.offer(poll);
            poll.auV = i;
            poll.auU = i2;
            return poll;
        }
    }

    /* compiled from: ListPreloader.java */
    private static final class c extends qk<Object> {
        int auU;
        int auV;

        @Override // def.qw
        public void a(@NonNull Object obj, @Nullable re<? super Object> reVar) {
        }

        @Override // def.qw
        public void b(@NonNull qv qvVar) {
        }

        c() {
        }

        @Override // def.qw
        public void a(@NonNull qv qvVar) {
            qvVar.av(this.auV, this.auU);
        }
    }
}
