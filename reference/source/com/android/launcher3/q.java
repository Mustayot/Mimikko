package com.android.launcher3;

import android.os.Process;
import com.android.launcher3.al;
import java.util.ArrayList;

/* compiled from: FolderInfo.java */
/* loaded from: classes.dex */
public class q extends aa {
    public static final int wR = 0;
    public static final int wS = 1;
    public static final int wT = 2;
    public static final int wU = 4;
    public int wV;
    public ArrayList<bb> wW = new ArrayList<>();
    ArrayList<a> wX = new ArrayList<>();

    /* compiled from: FolderInfo.java */
    public interface a {
        void a(bb bbVar, int i);

        void a(CharSequence charSequence);

        void b(bb bbVar);

        void iw();

        void onItemsChanged(boolean z);
    }

    public q() {
        this.ze = 2;
        this.yl = Process.myUserHandle();
    }

    public void b(bb bbVar, boolean z) {
        a(bbVar, this.wW.size(), z);
    }

    public void a(bb bbVar, int i, boolean z) {
        int c = bf.c(i, 0, this.wW.size());
        this.wW.add(c, bbVar);
        for (int i2 = 0; i2 < this.wX.size(); i2++) {
            this.wX.get(i2).a(bbVar, c);
        }
        Z(z);
    }

    public void c(bb bbVar, boolean z) {
        this.wW.remove(bbVar);
        for (int i = 0; i < this.wX.size(); i++) {
            this.wX.get(i).b(bbVar);
        }
        Z(z);
    }

    public void setTitle(CharSequence charSequence) {
        this.title = charSequence;
        for (int i = 0; i < this.wX.size(); i++) {
            this.wX.get(i).a(charSequence);
        }
    }

    @Override // com.android.launcher3.aa
    public void a(com.android.launcher3.util.d dVar) {
        super.a(dVar);
        dVar.b("title", this.title).a(al.d.EK, Integer.valueOf(this.wV));
    }

    public void a(a aVar) {
        this.wX.add(aVar);
    }

    public void b(a aVar) {
        this.wX.remove(aVar);
    }

    public void Z(boolean z) {
        for (int i = 0; i < this.wX.size(); i++) {
            this.wX.get(i).onItemsChanged(z);
        }
    }

    public void iw() {
        for (int i = 0; i < this.wX.size(); i++) {
            this.wX.get(i).iw();
        }
    }

    public boolean T(int i) {
        return (i & this.wV) != 0;
    }

    public void a(int i, boolean z, com.android.launcher3.model.j jVar) {
        int i2 = this.wV;
        if (z) {
            this.wV = i | this.wV;
        } else {
            this.wV = (i ^ (-1)) & this.wV;
        }
        if (jVar == null || i2 == this.wV) {
            return;
        }
        jVar.m(this);
    }
}
