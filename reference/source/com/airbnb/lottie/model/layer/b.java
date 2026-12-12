package com.airbnb.lottie.model.layer;

import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.RectF;
import android.support.annotation.FloatRange;
import android.support.annotation.Nullable;
import android.support.v4.util.LongSparseArray;
import com.airbnb.lottie.l;
import def.af;
import def.au;
import def.be;
import def.bj;
import def.dy;
import java.util.ArrayList;
import java.util.List;

/* compiled from: CompositionLayer.java */
/* loaded from: classes.dex */
public class b extends a {
    private final List<a> eN;
    private final RectF gu;

    @Nullable
    private af<Float, Float> kd;
    private final RectF ke;

    @Nullable
    private Boolean kf;

    @Nullable
    private Boolean kg;

    public b(com.airbnb.lottie.h hVar, Layer layer, List<Layer> list, com.airbnb.lottie.f fVar) {
        super(hVar, layer);
        a aVar;
        this.eN = new ArrayList();
        this.gu = new RectF();
        this.ke = new RectF();
        bj dK = layer.dK();
        if (dK != null) {
            this.kd = dK.cB();
            a(this.kd);
            this.kd.b(this);
        } else {
            this.kd = null;
        }
        LongSparseArray longSparseArray = new LongSparseArray(fVar.bq().size());
        int size = list.size() - 1;
        a aVar2 = null;
        while (true) {
            if (size >= 0) {
                a a = a.a(list.get(size), hVar, fVar);
                if (a != null) {
                    longSparseArray.put(a.dt().getId(), a);
                    if (aVar2 != null) {
                        aVar2.b(a);
                        aVar2 = null;
                    } else {
                        this.eN.add(0, a);
                        switch (r4.dF()) {
                            case Add:
                            case Invert:
                                aVar2 = a;
                                break;
                        }
                    }
                }
                size--;
            } else {
                for (int i = 0; i < longSparseArray.size(); i++) {
                    a aVar3 = (a) longSparseArray.get(longSparseArray.keyAt(i));
                    if (aVar3 != null && (aVar = (a) longSparseArray.get(aVar3.dt().getParentId())) != null) {
                        aVar3.c(aVar);
                    }
                }
                return;
            }
        }
    }

    @Override // com.airbnb.lottie.model.layer.a
    void b(Canvas canvas, Matrix matrix, int i) {
        com.airbnb.lottie.e.beginSection("CompositionLayer#draw");
        canvas.save();
        this.ke.set(0.0f, 0.0f, this.jT.dC(), this.jT.dD());
        matrix.mapRect(this.ke);
        for (int size = this.eN.size() - 1; size >= 0; size--) {
            if (!this.ke.isEmpty() ? canvas.clipRect(this.ke) : true) {
                this.eN.get(size).a(canvas, matrix, i);
            }
        }
        canvas.restore();
        com.airbnb.lottie.e.n("CompositionLayer#draw");
    }

    @Override // com.airbnb.lottie.model.layer.a, def.o
    public void a(RectF rectF, Matrix matrix) {
        super.a(rectF, matrix);
        this.gu.set(0.0f, 0.0f, 0.0f, 0.0f);
        for (int size = this.eN.size() - 1; size >= 0; size--) {
            this.eN.get(size).a(this.gu, this.jS);
            if (rectF.isEmpty()) {
                rectF.set(this.gu);
            } else {
                rectF.set(Math.min(rectF.left, this.gu.left), Math.min(rectF.top, this.gu.top), Math.max(rectF.right, this.gu.right), Math.max(rectF.bottom, this.gu.bottom));
            }
        }
    }

    @Override // com.airbnb.lottie.model.layer.a
    public void setProgress(@FloatRange(from = 0.0d, to = 1.0d) float f) {
        super.setProgress(f);
        if (this.kd != null) {
            f = ((long) (this.kd.getValue().floatValue() * 1000.0f)) / this.es.getComposition().bn();
        }
        if (this.jT.dy() != 0.0f) {
            f /= this.jT.dy();
        }
        float dz = f - this.jT.dz();
        for (int size = this.eN.size() - 1; size >= 0; size--) {
            this.eN.get(size).setProgress(dz);
        }
    }

    public boolean bb() {
        if (this.kg == null) {
            for (int size = this.eN.size() - 1; size >= 0; size--) {
                a aVar = this.eN.get(size);
                if (aVar instanceof e) {
                    if (aVar.dw()) {
                        this.kg = true;
                        return true;
                    }
                } else if ((aVar instanceof b) && ((b) aVar).bb()) {
                    this.kg = true;
                    return true;
                }
            }
            this.kg = false;
        }
        return this.kg.booleanValue();
    }

    public boolean bc() {
        if (this.kf == null) {
            if (du()) {
                this.kf = true;
                return true;
            }
            for (int size = this.eN.size() - 1; size >= 0; size--) {
                if (this.eN.get(size).du()) {
                    this.kf = true;
                    return true;
                }
            }
            this.kf = false;
        }
        return this.kf.booleanValue();
    }

    @Override // com.airbnb.lottie.model.layer.a
    protected void b(be beVar, int i, List<be> list, be beVar2) {
        for (int i2 = 0; i2 < this.eN.size(); i2++) {
            this.eN.get(i2).a(beVar, i, list, beVar2);
        }
    }

    @Override // com.airbnb.lottie.model.layer.a, def.bf
    public <T> void a(T t, @Nullable dy<T> dyVar) {
        super.a((b) t, (dy<b>) dyVar);
        if (t == l.fZ) {
            if (dyVar == null) {
                this.kd = null;
            } else {
                this.kd = new au(dyVar);
                a(this.kd);
            }
        }
    }
}
