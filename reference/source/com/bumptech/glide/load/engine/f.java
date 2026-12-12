package com.bumptech.glide.load.engine;

import com.bumptech.glide.Priority;
import com.bumptech.glide.j;
import com.bumptech.glide.load.engine.DecodeJob;
import def.mi;
import def.mx;
import def.od;
import def.ov;
import java.io.File;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* compiled from: DecodeHelper.java */
/* loaded from: classes.dex */
final class f<Transcode> {
    private com.bumptech.glide.f aur;
    private Class<Transcode> avo;
    private Object avr;
    private com.bumptech.glide.load.d ayM;
    private com.bumptech.glide.load.g ayO;
    private Class<?> ayQ;
    private DecodeJob.d ayR;
    private Map<Class<?>, com.bumptech.glide.load.j<?>> ayS;
    private boolean ayT;
    private boolean ayU;
    private Priority ayV;
    private h ayW;
    private boolean ayX;
    private boolean ayY;
    private int height;
    private int width;
    private final List<od.a<?>> ayP = new ArrayList();
    private final List<com.bumptech.glide.load.d> ayD = new ArrayList();

    f() {
    }

    /* JADX WARN: Multi-variable type inference failed */
    <R> void a(com.bumptech.glide.f fVar, Object obj, com.bumptech.glide.load.d dVar, int i, int i2, h hVar, Class<?> cls, Class<R> cls2, Priority priority, com.bumptech.glide.load.g gVar, Map<Class<?>, com.bumptech.glide.load.j<?>> map, boolean z, boolean z2, DecodeJob.d dVar2) {
        this.aur = fVar;
        this.avr = obj;
        this.ayM = dVar;
        this.width = i;
        this.height = i2;
        this.ayW = hVar;
        this.ayQ = cls;
        this.ayR = dVar2;
        this.avo = cls2;
        this.ayV = priority;
        this.ayO = gVar;
        this.ayS = map;
        this.ayX = z;
        this.ayY = z2;
    }

    void clear() {
        this.aur = null;
        this.avr = null;
        this.ayM = null;
        this.ayQ = null;
        this.avo = null;
        this.ayO = null;
        this.ayV = null;
        this.ayS = null;
        this.ayW = null;
        this.ayP.clear();
        this.ayT = false;
        this.ayD.clear();
        this.ayU = false;
    }

    mx xj() {
        return this.ayR.xj();
    }

    h xk() {
        return this.ayW;
    }

    Priority xl() {
        return this.ayV;
    }

    com.bumptech.glide.load.g xm() {
        return this.ayO;
    }

    com.bumptech.glide.load.d xn() {
        return this.ayM;
    }

    int getWidth() {
        return this.width;
    }

    int getHeight() {
        return this.height;
    }

    mi vI() {
        return this.aur.vI();
    }

    Class<?> xo() {
        return this.avo;
    }

    Class<?> xp() {
        return this.avr.getClass();
    }

    List<Class<?>> xq() {
        return this.aur.vO().c(this.avr.getClass(), this.ayQ, this.avo);
    }

    /* JADX WARN: Multi-variable type inference failed */
    boolean s(Class<?> cls) {
        return t(cls) != null;
    }

    <Data> r<Data, ?, Transcode> t(Class<Data> cls) {
        return this.aur.vO().a(cls, this.ayQ, this.avo);
    }

    boolean xr() {
        return this.ayY;
    }

    <Z> com.bumptech.glide.load.j<Z> u(Class<Z> cls) {
        com.bumptech.glide.load.j<Z> jVar = (com.bumptech.glide.load.j) this.ayS.get(cls);
        if (jVar == null) {
            Iterator<Map.Entry<Class<?>, com.bumptech.glide.load.j<?>>> it = this.ayS.entrySet().iterator();
            while (true) {
                if (!it.hasNext()) {
                    break;
                }
                Map.Entry<Class<?>, com.bumptech.glide.load.j<?>> next = it.next();
                if (next.getKey().isAssignableFrom(cls)) {
                    jVar = (com.bumptech.glide.load.j) next.getValue();
                    break;
                }
            }
        }
        if (jVar != null) {
            return jVar;
        }
        if (this.ayS.isEmpty() && this.ayX) {
            throw new IllegalArgumentException("Missing transformation for " + cls + ". If you wish to ignore unknown resource types, use the optional transformation methods.");
        }
        return ov.zc();
    }

    boolean a(t<?> tVar) {
        return this.aur.vO().a(tVar);
    }

    <Z> com.bumptech.glide.load.i<Z> b(t<Z> tVar) {
        return this.aur.vO().b(tVar);
    }

    List<od<File, ?>> m(File file) throws j.c {
        return this.aur.vO().B(file);
    }

    boolean c(com.bumptech.glide.load.d dVar) {
        List<od.a<?>> xs = xs();
        int size = xs.size();
        for (int i = 0; i < size; i++) {
            if (xs.get(i).ayH.equals(dVar)) {
                return true;
            }
        }
        return false;
    }

    List<od.a<?>> xs() {
        if (!this.ayT) {
            this.ayT = true;
            this.ayP.clear();
            List B = this.aur.vO().B(this.avr);
            int size = B.size();
            for (int i = 0; i < size; i++) {
                od.a<?> b = ((od) B.get(i)).b(this.avr, this.width, this.height, this.ayO);
                if (b != null) {
                    this.ayP.add(b);
                }
            }
        }
        return this.ayP;
    }

    List<com.bumptech.glide.load.d> xt() {
        if (!this.ayU) {
            this.ayU = true;
            this.ayD.clear();
            List<od.a<?>> xs = xs();
            int size = xs.size();
            for (int i = 0; i < size; i++) {
                od.a<?> aVar = xs.get(i);
                if (!this.ayD.contains(aVar.ayH)) {
                    this.ayD.add(aVar.ayH);
                }
                for (int i2 = 0; i2 < aVar.aDO.size(); i2++) {
                    if (!this.ayD.contains(aVar.aDO.get(i2))) {
                        this.ayD.add(aVar.aDO.get(i2));
                    }
                }
            }
        }
        return this.ayD;
    }

    <X> com.bumptech.glide.load.a<X> z(X x) throws j.e {
        return this.aur.vO().z(x);
    }
}
