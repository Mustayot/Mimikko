package com.airbnb.lottie.model.layer;

import android.annotation.SuppressLint;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RectF;
import android.os.Build;
import android.support.annotation.CallSuper;
import android.support.annotation.FloatRange;
import android.support.annotation.Nullable;
import com.airbnb.lottie.model.content.Mask;
import com.airbnb.lottie.model.layer.Layer;
import def.af;
import def.ah;
import def.al;
import def.at;
import def.be;
import def.bf;
import def.dy;
import def.m;
import def.o;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;

/* compiled from: BaseLayer.java */
/* loaded from: classes.dex */
public abstract class a implements af.a, bf, o {
    private static final int jI = 19;
    final com.airbnb.lottie.h es;
    final at ho;
    private final String jR;
    final Layer jT;

    @Nullable
    private al jU;

    @Nullable
    private a jV;

    @Nullable
    private a jW;
    private List<a> jX;
    private final Path path = new Path();
    private final Matrix matrix = new Matrix();
    private final Paint jJ = new Paint(1);
    private final Paint jK = new Paint(1);
    private final Paint jL = new Paint(1);
    private final Paint jM = new Paint(1);
    private final Paint jN = new Paint();
    private final RectF gu = new RectF();
    private final RectF jO = new RectF();
    private final RectF jP = new RectF();
    private final RectF jQ = new RectF();
    final Matrix jS = new Matrix();
    private final List<af<?, ?>> jY = new ArrayList();
    private boolean visible = true;

    abstract void b(Canvas canvas, Matrix matrix, int i);

    void b(be beVar, int i, List<be> list, be beVar2) {
    }

    @Override // def.m
    public void b(List<m> list, List<m> list2) {
    }

    @Nullable
    static a a(Layer layer, com.airbnb.lottie.h hVar, com.airbnb.lottie.f fVar) {
        switch (layer.dE()) {
            case Shape:
                return new e(hVar, layer);
            case PreComp:
                return new b(hVar, layer, fVar.p(layer.dB()), fVar);
            case Solid:
                return new f(hVar, layer);
            case Image:
                return new c(hVar, layer);
            case Null:
                return new d(hVar, layer);
            case Text:
                return new g(hVar, layer);
            default:
                com.airbnb.lottie.e.warn("Unknown layer type " + layer.dE());
                return null;
        }
    }

    a(com.airbnb.lottie.h hVar, Layer layer) {
        this.es = hVar;
        this.jT = layer;
        this.jR = layer.getName() + "#draw";
        this.jN.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
        this.jK.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
        this.jL.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_OUT));
        if (layer.dF() == Layer.MatteType.Invert) {
            this.jM.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_OUT));
        } else {
            this.jM.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
        }
        this.ho = layer.dm().cK();
        this.ho.a((af.a) this);
        if (layer.ci() != null && !layer.ci().isEmpty()) {
            this.jU = new al(layer.ci());
            Iterator<af<com.airbnb.lottie.model.content.h, Path>> it = this.jU.cj().iterator();
            while (it.hasNext()) {
                it.next().b(this);
            }
            for (af<Integer, Integer> afVar : this.jU.ck()) {
                a(afVar);
                afVar.b(this);
            }
        }
        dv();
    }

    @Override // def.af.a
    public void bP() {
        invalidateSelf();
    }

    Layer dt() {
        return this.jT;
    }

    void b(@Nullable a aVar) {
        this.jV = aVar;
    }

    boolean du() {
        return this.jV != null;
    }

    void c(@Nullable a aVar) {
        this.jW = aVar;
    }

    private void dv() {
        if (!this.jT.dA().isEmpty()) {
            final ah ahVar = new ah(this.jT.dA());
            ahVar.cc();
            ahVar.b(new af.a() { // from class: com.airbnb.lottie.model.layer.a.1
                @Override // def.af.a
                public void bP() {
                    a.this.setVisible(ahVar.getValue().floatValue() == 1.0f);
                }
            });
            setVisible(ahVar.getValue().floatValue() == 1.0f);
            a(ahVar);
            return;
        }
        setVisible(true);
    }

    private void invalidateSelf() {
        this.es.invalidateSelf();
    }

    @SuppressLint({"WrongConstant"})
    private void a(Canvas canvas, RectF rectF, Paint paint, boolean z) {
        if (Build.VERSION.SDK_INT < 23) {
            canvas.saveLayer(rectF, paint, z ? 31 : 19);
        } else {
            canvas.saveLayer(rectF, paint);
        }
    }

    public void a(af<?, ?> afVar) {
        this.jY.add(afVar);
    }

    @Override // def.o
    @CallSuper
    public void a(RectF rectF, Matrix matrix) {
        this.jS.set(matrix);
        this.jS.preConcat(this.ho.getMatrix());
    }

    @Override // def.o
    public void a(Canvas canvas, Matrix matrix, int i) {
        com.airbnb.lottie.e.beginSection(this.jR);
        if (!this.visible) {
            com.airbnb.lottie.e.n(this.jR);
            return;
        }
        dx();
        com.airbnb.lottie.e.beginSection("Layer#parentMatrix");
        this.matrix.reset();
        this.matrix.set(matrix);
        for (int size = this.jX.size() - 1; size >= 0; size--) {
            this.matrix.preConcat(this.jX.get(size).ho.getMatrix());
        }
        com.airbnb.lottie.e.n("Layer#parentMatrix");
        int intValue = (int) ((((i / 255.0f) * this.ho.cm().getValue().intValue()) / 100.0f) * 255.0f);
        if (!du() && !dw()) {
            this.matrix.preConcat(this.ho.getMatrix());
            com.airbnb.lottie.e.beginSection("Layer#drawLayer");
            b(canvas, this.matrix, intValue);
            com.airbnb.lottie.e.n("Layer#drawLayer");
            d(com.airbnb.lottie.e.n(this.jR));
            return;
        }
        com.airbnb.lottie.e.beginSection("Layer#computeBounds");
        this.gu.set(0.0f, 0.0f, 0.0f, 0.0f);
        a(this.gu, this.matrix);
        c(this.gu, this.matrix);
        this.matrix.preConcat(this.ho.getMatrix());
        b(this.gu, this.matrix);
        this.gu.set(0.0f, 0.0f, canvas.getWidth(), canvas.getHeight());
        com.airbnb.lottie.e.n("Layer#computeBounds");
        com.airbnb.lottie.e.beginSection("Layer#saveLayer");
        a(canvas, this.gu, this.jJ, true);
        com.airbnb.lottie.e.n("Layer#saveLayer");
        b(canvas);
        com.airbnb.lottie.e.beginSection("Layer#drawLayer");
        b(canvas, this.matrix, intValue);
        com.airbnb.lottie.e.n("Layer#drawLayer");
        if (dw()) {
            a(canvas, this.matrix);
        }
        if (du()) {
            com.airbnb.lottie.e.beginSection("Layer#drawMatte");
            com.airbnb.lottie.e.beginSection("Layer#saveLayer");
            a(canvas, this.gu, this.jM, false);
            com.airbnb.lottie.e.n("Layer#saveLayer");
            b(canvas);
            this.jV.a(canvas, matrix, intValue);
            com.airbnb.lottie.e.beginSection("Layer#restoreLayer");
            canvas.restore();
            com.airbnb.lottie.e.n("Layer#restoreLayer");
            com.airbnb.lottie.e.n("Layer#drawMatte");
        }
        com.airbnb.lottie.e.beginSection("Layer#restoreLayer");
        canvas.restore();
        com.airbnb.lottie.e.n("Layer#restoreLayer");
        d(com.airbnb.lottie.e.n(this.jR));
    }

    private void d(float f) {
        this.es.getComposition().getPerformanceTracker().a(this.jT.getName(), f);
    }

    private void b(Canvas canvas) {
        com.airbnb.lottie.e.beginSection("Layer#clearLayer");
        canvas.drawRect(this.gu.left - 1.0f, this.gu.top - 1.0f, this.gu.right + 1.0f, this.gu.bottom + 1.0f, this.jN);
        com.airbnb.lottie.e.n("Layer#clearLayer");
    }

    /* JADX WARN: Removed duplicated region for block: B:7:0x001b  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private void b(RectF rectF, Matrix matrix) {
        this.jO.set(0.0f, 0.0f, 0.0f, 0.0f);
        if (dw()) {
            int size = this.jU.ci().size();
            for (int i = 0; i < size; i++) {
                this.jU.ci().get(i);
                this.path.set(this.jU.cj().get(i).getValue());
                this.path.transform(matrix);
                switch (r3.da()) {
                    case MaskModeSubtract:
                        return;
                    case MaskModeIntersect:
                        return;
                    default:
                        this.path.computeBounds(this.jQ, false);
                        if (i == 0) {
                            this.jO.set(this.jQ);
                        } else {
                            this.jO.set(Math.min(this.jO.left, this.jQ.left), Math.min(this.jO.top, this.jQ.top), Math.max(this.jO.right, this.jQ.right), Math.max(this.jO.bottom, this.jQ.bottom));
                        }
                }
                while (i < size) {
                }
            }
            rectF.set(Math.max(rectF.left, this.jO.left), Math.max(rectF.top, this.jO.top), Math.min(rectF.right, this.jO.right), Math.min(rectF.bottom, this.jO.bottom));
        }
    }

    private void c(RectF rectF, Matrix matrix) {
        if (du() && this.jT.dF() != Layer.MatteType.Invert) {
            this.jV.a(this.jP, matrix);
            rectF.set(Math.max(rectF.left, this.jP.left), Math.max(rectF.top, this.jP.top), Math.min(rectF.right, this.jP.right), Math.min(rectF.bottom, this.jP.bottom));
        }
    }

    private void a(Canvas canvas, Matrix matrix) {
        a(canvas, matrix, Mask.MaskMode.MaskModeAdd);
        a(canvas, matrix, Mask.MaskMode.MaskModeIntersect);
        a(canvas, matrix, Mask.MaskMode.MaskModeSubtract);
    }

    private void a(Canvas canvas, Matrix matrix, Mask.MaskMode maskMode) {
        Paint paint;
        boolean z = true;
        if (AnonymousClass2.kc[maskMode.ordinal()] == 1) {
            paint = this.jL;
        } else {
            paint = this.jK;
        }
        int size = this.jU.ci().size();
        int i = 0;
        while (true) {
            if (i >= size) {
                z = false;
                break;
            } else if (this.jU.ci().get(i).da() == maskMode) {
                break;
            } else {
                i++;
            }
        }
        if (z) {
            com.airbnb.lottie.e.beginSection("Layer#drawMask");
            com.airbnb.lottie.e.beginSection("Layer#saveLayer");
            a(canvas, this.gu, paint, false);
            com.airbnb.lottie.e.n("Layer#saveLayer");
            b(canvas);
            for (int i2 = 0; i2 < size; i2++) {
                if (this.jU.ci().get(i2).da() == maskMode) {
                    this.path.set(this.jU.cj().get(i2).getValue());
                    this.path.transform(matrix);
                    af<Integer, Integer> afVar = this.jU.ck().get(i2);
                    int alpha = this.jJ.getAlpha();
                    this.jJ.setAlpha((int) (afVar.getValue().intValue() * 2.55f));
                    canvas.drawPath(this.path, this.jJ);
                    this.jJ.setAlpha(alpha);
                }
            }
            com.airbnb.lottie.e.beginSection("Layer#restoreLayer");
            canvas.restore();
            com.airbnb.lottie.e.n("Layer#restoreLayer");
            com.airbnb.lottie.e.n("Layer#drawMask");
        }
    }

    boolean dw() {
        return (this.jU == null || this.jU.cj().isEmpty()) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setVisible(boolean z) {
        if (z != this.visible) {
            this.visible = z;
            invalidateSelf();
        }
    }

    void setProgress(@FloatRange(from = 0.0d, to = 1.0d) float f) {
        this.ho.setProgress(f);
        if (this.jU != null) {
            for (int i = 0; i < this.jU.cj().size(); i++) {
                this.jU.cj().get(i).setProgress(f);
            }
        }
        if (this.jT.dy() != 0.0f) {
            f /= this.jT.dy();
        }
        if (this.jV != null) {
            this.jV.setProgress(this.jV.jT.dy() * f);
        }
        for (int i2 = 0; i2 < this.jY.size(); i2++) {
            this.jY.get(i2).setProgress(f);
        }
    }

    private void dx() {
        if (this.jX != null) {
            return;
        }
        if (this.jW == null) {
            this.jX = Collections.emptyList();
            return;
        }
        this.jX = new ArrayList();
        for (a aVar = this.jW; aVar != null; aVar = aVar.jW) {
            this.jX.add(aVar);
        }
    }

    @Override // def.m
    public String getName() {
        return this.jT.getName();
    }

    @Override // def.bf
    public void a(be beVar, int i, List<be> list, be beVar2) {
        if (beVar.e(getName(), i)) {
            if (!"__container".equals(getName())) {
                beVar2 = beVar2.B(getName());
                if (beVar.g(getName(), i)) {
                    list.add(beVar2.a(this));
                }
            }
            if (beVar.h(getName(), i)) {
                b(beVar, i + beVar.f(getName(), i), list, beVar2);
            }
        }
    }

    @Override // def.bf
    @CallSuper
    public <T> void a(T t, @Nullable dy<T> dyVar) {
        this.ho.b(t, dyVar);
    }
}
