package com.mimikko.mimikkoui.launcher3.customization.allapps;

import com.android.launcher3.allapps.e;
import java.util.List;

/* compiled from: MimikkoAllAppsFastScrollHelper.java */
/* loaded from: classes2.dex */
public class a {
    private static final int Oi = 100;
    private static final int Oj = 200;
    int Or;
    private MimikkoAllAppRecyclerView clH;
    private c clh;
    int Ol = -1;
    final int[] Os = new int[10];
    Runnable Ot = new Runnable() { // from class: com.mimikko.mimikkoui.launcher3.customization.allapps.a.1
        @Override // java.lang.Runnable
        public void run() {
            if (a.this.Or < a.this.Os.length) {
                a.this.clH.scrollBy(0, a.this.Os[a.this.Or]);
                a.this.Or++;
                a.this.clH.postOnAnimation(a.this.Ot);
            }
        }
    };

    public a(MimikkoAllAppRecyclerView mimikkoAllAppRecyclerView, c cVar) {
        this.clH = mimikkoAllAppRecyclerView;
        this.clh = cVar;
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
        this.clH.removeCallbacks(this.Ot);
        List<e.b> oe = this.clh.oe();
        int min = (oe.size() <= 0 || oe.get(0) != bVar) ? Math.min(i2, this.clH.z(bVar.Qw.position, 0)) : 0;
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
        this.clH.postOnAnimation(this.Ot);
    }

    public void hb() {
        this.clH.removeCallbacks(this.Ot);
        this.Ol = -1;
    }
}
