package com.mimikko.mimikkoui.launcher3.customization.allapps;

import android.content.Context;
import com.android.launcher3.allapps.AllAppsGridAdapter;
import com.android.launcher3.allapps.e;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: MimikkoAlphabeticalAppsList.java */
/* loaded from: classes2.dex */
public class c extends com.android.launcher3.allapps.e {
    private a clJ;

    /* compiled from: MimikkoAlphabeticalAppsList.java */
    public interface a {
        void refresh();
    }

    @Override // com.android.launcher3.allapps.e
    protected void B(int i, int i2) {
    }

    public c(Context context) {
        super(context);
    }

    public List<e.b> ajj() {
        return this.Qg;
    }

    public List<e.a> le(int i) {
        int i2;
        int size = this.Qg.size();
        if (i < 0 || i > size) {
            throw new IllegalArgumentException("postion is out of bound ! It should be a arrange of [0,mFastScrollerSections.size() - 1]");
        }
        int i3 = this.Qg.get(i).Qw.position;
        if (i == this.Qg.size() - 1) {
            i2 = this.Qf.size();
        } else {
            i2 = this.Qg.get(i + 1).Qw.position;
        }
        return this.Qf.subList(i3, i2);
    }

    public void a(a aVar) {
        this.clJ = aVar;
    }

    public void b(d dVar) {
        this.mAdapter = dVar;
    }

    public String lf(int i) {
        if (i < 0 || i > this.Qg.size()) {
            return null;
        }
        return this.Qg.get(i).Qr;
    }

    public e.b lg(int i) {
        return this.Qg.get(i);
    }

    public List<String> ajk() {
        ArrayList arrayList = new ArrayList(this.Qg.size());
        Iterator<e.b> it = this.Qg.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().Qr);
        }
        return arrayList;
    }

    @Override // com.android.launcher3.allapps.e
    protected void oq() {
        if (this.Od != 0) {
            int i = 0;
            int i2 = -1;
            while (i < this.Qg.size()) {
                int i3 = i2;
                int i4 = 0;
                int i5 = 0;
                for (e.a aVar : le(i)) {
                    aVar.Qs = 0;
                    if (i4 % this.Od == 0) {
                        i3++;
                        i5 = 0;
                    }
                    aVar.Qs = i3;
                    aVar.Qt = i5;
                    i4++;
                    i5++;
                }
                i++;
                i2 = i3;
            }
            this.Qo = i2;
            float size = 1.0f / this.Qg.size();
            float f = 0.0f;
            for (e.b bVar : this.Qg) {
                if (!AllAppsGridAdapter.aJ(bVar.Qw.Qq)) {
                    bVar.Qx = 0.0f;
                } else {
                    bVar.Qx = f;
                    f += size;
                }
            }
        }
    }

    @Override // com.android.launcher3.allapps.e
    public void k(List<com.android.launcher3.e> list) {
        for (com.android.launcher3.e eVar : list) {
            if (!eVar.gL()) {
                this.Qd.put(eVar.gJ(), eVar);
            }
        }
        ol();
    }

    @Override // com.android.launcher3.allapps.e
    protected void oo() {
        super.oo();
        if (this.clJ != null) {
            this.clJ.refresh();
        }
    }

    @Override // com.android.launcher3.allapps.e
    public void A(int i, int i2) {
        if (this.Od == i || this.Oe == i2) {
            return;
        }
        this.Od = i;
        this.Oe = i2;
        on();
    }
}
