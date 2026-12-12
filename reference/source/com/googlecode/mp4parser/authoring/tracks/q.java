package com.googlecode.mp4parser.authoring.tracks;

import def.aba;
import def.abd;
import def.abf;
import def.abg;
import def.afk;
import def.ta;
import def.uj;
import def.uk;
import def.us;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/* compiled from: MultiplyTimeScaleTrack.java */
/* loaded from: classes.dex */
public class q implements abf {
    abf bcG;
    private int bfL;

    public q(abf abfVar, int i) {
        this.bcG = abfVar;
        this.bfL = i;
    }

    static List<ta.a> e(List<ta.a> list, int i) {
        if (list == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList(list.size());
        for (ta.a aVar : list) {
            arrayList.add(new ta.a(aVar.getCount(), aVar.getOffset() * i));
        }
        return arrayList;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.bcG.close();
    }

    @Override // def.abf
    public uk Dk() {
        return this.bcG.Dk();
    }

    @Override // def.abf
    public List<ta.a> JJ() {
        return e(this.bcG.JJ(), this.bfL);
    }

    @Override // def.abf
    public long[] JK() {
        return this.bcG.JK();
    }

    @Override // def.abf
    public List<uj.a> JL() {
        return this.bcG.JL();
    }

    @Override // def.abf
    public abg Ka() {
        abg abgVar = (abg) this.bcG.Ka().clone();
        abgVar.ai(this.bcG.Ka().CE() * this.bfL);
        return abgVar;
    }

    @Override // def.abf
    public String getHandler() {
        return this.bcG.getHandler();
    }

    @Override // def.abf
    public List<abd> JY() {
        return this.bcG.JY();
    }

    @Override // def.abf
    public long[] JZ() {
        long[] jArr = new long[this.bcG.JZ().length];
        for (int i = 0; i < this.bcG.JZ().length; i++) {
            jArr[i] = this.bcG.JZ()[i] * this.bfL;
        }
        return jArr;
    }

    @Override // def.abf
    public us JM() {
        return this.bcG.JM();
    }

    @Override // def.abf
    public long getDuration() {
        return this.bcG.getDuration() * this.bfL;
    }

    public String toString() {
        return "MultiplyTimeScaleTrack{source=" + this.bcG + '}';
    }

    @Override // def.abf
    public String getName() {
        return "timscale(" + this.bcG.getName() + ")";
    }

    @Override // def.abf
    public List<aba> JN() {
        return this.bcG.JN();
    }

    @Override // def.abf
    public Map<afk, long[]> JO() {
        return this.bcG.JO();
    }
}
