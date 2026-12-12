package com.airbnb.lottie.model.layer;

import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.RectF;
import android.support.annotation.NonNull;
import com.airbnb.lottie.model.content.j;
import def.be;
import def.n;
import java.util.Collections;
import java.util.List;

/* compiled from: ShapeLayer.java */
/* loaded from: classes.dex */
public class e extends a {
    private final n hp;

    e(com.airbnb.lottie.h hVar, Layer layer) {
        super(hVar, layer);
        this.hp = new n(hVar, this, new j("__container", layer.cu()));
        this.hp.b(Collections.emptyList(), Collections.emptyList());
    }

    @Override // com.airbnb.lottie.model.layer.a
    void b(@NonNull Canvas canvas, Matrix matrix, int i) {
        this.hp.a(canvas, matrix, i);
    }

    @Override // com.airbnb.lottie.model.layer.a, def.o
    public void a(RectF rectF, Matrix matrix) {
        super.a(rectF, matrix);
        this.hp.a(rectF, this.jS);
    }

    @Override // com.airbnb.lottie.model.layer.a
    protected void b(be beVar, int i, List<be> list, be beVar2) {
        this.hp.a(beVar, i, list, beVar2);
    }
}
