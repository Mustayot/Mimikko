package com.android.launcher3.allapps;

import android.support.v7.widget.RecyclerView;
import com.android.launcher3.allapps.AllAppsGridAdapter;
import com.android.launcher3.allapps.e;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;

/* compiled from: AllAppsFastScrollHelper.java */
/* loaded from: classes.dex */
public class c implements AllAppsGridAdapter.b {
    private static final int Oi = 100;
    private static final int Oj = 200;
    private e NW;
    private AllAppsRecyclerView Ok;
    String Om;
    String On;
    private boolean Oo;
    private boolean Op;
    int Or;
    int Ol = -1;
    private HashSet<RecyclerView.ViewHolder> Oq = new HashSet<>();
    final int[] Os = new int[10];
    Runnable Ot = new Runnable() { // from class: com.android.launcher3.allapps.c.1
        @Override // java.lang.Runnable
        public void run() {
            if (c.this.Or < c.this.Os.length) {
                c.this.Ok.scrollBy(0, c.this.Os[c.this.Or]);
                c.this.Or++;
                c.this.Ok.postOnAnimation(c.this.Ot);
            }
        }
    };
    Runnable Ou = new Runnable() { // from class: com.android.launcher3.allapps.c.2
        @Override // java.lang.Runnable
        public void run() {
            c.this.Om = c.this.On;
            c.this.Oo = true;
            c.this.Op = true;
            c.this.nO();
        }
    };

    public c(AllAppsRecyclerView allAppsRecyclerView, e eVar) {
        this.Ok = allAppsRecyclerView;
        this.NW = eVar;
    }

    public void a(AllAppsGridAdapter allAppsGridAdapter) {
        allAppsGridAdapter.a(this);
    }

    public boolean a(int i, int i2, e.b bVar) {
        if (this.Ol == bVar.Qw.position) {
            return false;
        }
        this.Ol = bVar.Qw.position;
        b(i, i2, bVar);
        return true;
    }

    private void b(int i, int i2, e.b bVar) {
        this.Ok.removeCallbacks(this.Ot);
        this.Ok.removeCallbacks(this.Ou);
        nN();
        if (this.Oo) {
            this.Om = bVar.Qr;
            this.On = null;
            nO();
        } else {
            this.Om = null;
            this.On = bVar.Qr;
            this.Oo = false;
            nO();
            this.Ok.postDelayed(this.Ou, this.Op ? 200L : 100L);
        }
        List<e.b> oe = this.NW.oe();
        int min = (oe.size() <= 0 || oe.get(0) != bVar) ? Math.min(i2, this.Ok.z(bVar.Qw.position, 0)) : 0;
        int length = this.Os.length;
        int i3 = min - i;
        float signum = Math.signum(i3);
        double d = signum;
        double ceil = Math.ceil(Math.abs(i3) / length);
        Double.isNaN(d);
        int i4 = (int) (d * ceil);
        int i5 = i3;
        for (int i6 = 0; i6 < length; i6++) {
            this.Os[i6] = (int) (Math.min(Math.abs(i4), Math.abs(i5)) * signum);
            i5 -= i4;
        }
        this.Or = 0;
        this.Ok.postOnAnimation(this.Ot);
    }

    public void hb() {
        this.Ok.removeCallbacks(this.Ot);
        this.Ok.removeCallbacks(this.Ou);
        this.Oo = false;
        this.Op = false;
        this.Om = null;
        this.On = null;
        this.Ol = -1;
        nO();
        this.Oq.clear();
    }

    @Override // com.android.launcher3.allapps.AllAppsGridAdapter.b
    public void a(AllAppsGridAdapter.d dVar) {
        if (this.Om == null && this.On == null) {
            return;
        }
        this.Oq.add(dVar);
    }

    private void nN() {
        int childCount = this.Ok.getChildCount();
        for (int i = 0; i < childCount; i++) {
            RecyclerView.ViewHolder childViewHolder = this.Ok.getChildViewHolder(this.Ok.getChildAt(i));
            if (childViewHolder != null) {
                this.Oq.add(childViewHolder);
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void nO() {
        e.a aVar;
        Iterator<RecyclerView.ViewHolder> it = this.Oq.iterator();
        while (it.hasNext()) {
            RecyclerView.ViewHolder next = it.next();
            int adapterPosition = next.getAdapterPosition();
            boolean z = false;
            if (this.Om != null && adapterPosition > -1 && adapterPosition < this.NW.of().size() && (aVar = this.NW.of().get(adapterPosition)) != null && this.Om.equals(aVar.Qr) && aVar.position == this.Ol) {
                z = true;
            }
            next.itemView.setActivated(z);
        }
    }
}
