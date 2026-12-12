package com.airbnb.lottie.model.content;

import android.graphics.PointF;
import android.support.annotation.FloatRange;
import def.ba;
import def.dm;
import java.util.ArrayList;
import java.util.List;

/* compiled from: ShapeData.java */
/* loaded from: classes.dex */
public class h {
    private boolean closed;
    private final List<ba> jx = new ArrayList();
    private PointF jy;

    public h(PointF pointF, boolean z, List<ba> list) {
        this.jy = pointF;
        this.closed = z;
        this.jx.addAll(list);
    }

    public h() {
    }

    private void d(float f, float f2) {
        if (this.jy == null) {
            this.jy = new PointF();
        }
        this.jy.set(f, f2);
    }

    public PointF dn() {
        return this.jy;
    }

    public boolean isClosed() {
        return this.closed;
    }

    /* renamed from: do, reason: not valid java name */
    public List<ba> m6do() {
        return this.jx;
    }

    public void a(h hVar, h hVar2, @FloatRange(from = 0.0d, to = 1.0d) float f) {
        if (this.jy == null) {
            this.jy = new PointF();
        }
        this.closed = hVar.isClosed() || hVar2.isClosed();
        if (hVar.m6do().size() != hVar2.m6do().size()) {
            com.airbnb.lottie.e.warn("Curves must have the same number of control points. Shape 1: " + hVar.m6do().size() + "\tShape 2: " + hVar2.m6do().size());
        }
        if (this.jx.isEmpty()) {
            int min = Math.min(hVar.m6do().size(), hVar2.m6do().size());
            for (int i = 0; i < min; i++) {
                this.jx.add(new ba());
            }
        }
        PointF dn = hVar.dn();
        PointF dn2 = hVar2.dn();
        d(dm.lerp(dn.x, dn2.x, f), dm.lerp(dn.y, dn2.y, f));
        for (int size = this.jx.size() - 1; size >= 0; size--) {
            ba baVar = hVar.m6do().get(size);
            ba baVar2 = hVar2.m6do().get(size);
            PointF cp = baVar.cp();
            PointF cq = baVar.cq();
            PointF cr = baVar.cr();
            PointF cp2 = baVar2.cp();
            PointF cq2 = baVar2.cq();
            PointF cr2 = baVar2.cr();
            this.jx.get(size).a(dm.lerp(cp.x, cp2.x, f), dm.lerp(cp.y, cp2.y, f));
            this.jx.get(size).b(dm.lerp(cq.x, cq2.x, f), dm.lerp(cq.y, cq2.y, f));
            this.jx.get(size).c(dm.lerp(cr.x, cr2.x, f), dm.lerp(cr.y, cr2.y, f));
        }
    }

    public String toString() {
        return "ShapeData{numCurves=" + this.jx.size() + "closed=" + this.closed + '}';
    }
}
