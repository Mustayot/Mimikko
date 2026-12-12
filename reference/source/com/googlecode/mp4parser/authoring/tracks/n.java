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

/* compiled from: DivideTimeScaleTrack.java */
/* loaded from: classes.dex */
public class n implements abf {
    abf bcG;
    private int bdx;

    public n(abf abfVar, int i) {
        this.bcG = abfVar;
        this.bdx = i;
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
    public long[] JZ() {
        long[] jArr = new long[this.bcG.JZ().length];
        for (int i = 0; i < this.bcG.JZ().length; i++) {
            jArr[i] = this.bcG.JZ()[i] / this.bdx;
        }
        return jArr;
    }

    @Override // def.abf
    public List<ta.a> JJ() {
        return Kx();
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
        abgVar.ai(this.bcG.Ka().CE() / this.bdx);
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

    List<ta.a> Kx() {
        List<ta.a> JJ = this.bcG.JJ();
        if (JJ == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList(JJ.size());
        for (ta.a aVar : JJ) {
            arrayList.add(new ta.a(aVar.getCount(), aVar.getOffset() / this.bdx));
        }
        return arrayList;
    }

    @Override // def.abf
    public us JM() {
        return this.bcG.JM();
    }

    @Override // def.abf
    public long getDuration() {
        long j = 0;
        for (long j2 : JZ()) {
            j += j2;
        }
        return j;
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
