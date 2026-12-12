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
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.logging.Logger;

/* compiled from: ChangeTimeScaleTrack.java */
/* loaded from: classes.dex */
public class j implements abf {
    private static final Logger aKc = Logger.getLogger(j.class.getName());
    long baJ;
    long[] baP;
    abf bcG;
    List<ta.a> bcn;

    public j(abf abfVar, long j, long[] jArr) {
        this.bcG = abfVar;
        this.baJ = j;
        double d = j;
        double CE = abfVar.Ka().CE();
        Double.isNaN(d);
        Double.isNaN(CE);
        double d2 = d / CE;
        this.bcn = a(abfVar.JJ(), d2);
        this.baP = a(abfVar.JZ(), d2, jArr, a(abfVar, jArr, j));
    }

    private static long[] a(abf abfVar, long[] jArr, long j) {
        long[] jArr2 = new long[jArr.length];
        int i = 0;
        long j2 = 0;
        int i2 = 1;
        while (true) {
            long j3 = i2;
            if (j3 > jArr[jArr.length - 1]) {
                return jArr2;
            }
            if (j3 == jArr[i]) {
                jArr2[i] = (j2 * j) / abfVar.Ka().CE();
                i++;
            }
            j2 += abfVar.JZ()[i2 - 1];
            i2++;
        }
    }

    static List<ta.a> a(List<ta.a> list, double d) {
        if (list == null) {
            return null;
        }
        ArrayList arrayList = new ArrayList(list.size());
        for (ta.a aVar : list) {
            int count = aVar.getCount();
            double offset = aVar.getOffset();
            Double.isNaN(offset);
            arrayList.add(new ta.a(count, (int) Math.round(offset * d)));
        }
        return arrayList;
    }

    static long[] a(long[] jArr, double d, long[] jArr2, long[] jArr3) {
        long[] jArr4 = jArr;
        long[] jArr5 = new long[jArr4.length];
        long j = 0;
        int i = 1;
        while (i <= jArr4.length) {
            int i2 = i - 1;
            double d2 = jArr4[i2];
            Double.isNaN(d2);
            long round = Math.round(d2 * d);
            int i3 = i + 1;
            int binarySearch = Arrays.binarySearch(jArr2, i3);
            if (binarySearch >= 0 && jArr3[binarySearch] != j) {
                long j2 = jArr3[binarySearch] - (j + round);
                aKc.finest(String.format("Sample %d %d / %d - correct by %d", Integer.valueOf(i), Long.valueOf(j), Long.valueOf(jArr3[binarySearch]), Long.valueOf(j2)));
                round += j2;
            }
            j += round;
            jArr5[i2] = round;
            i = i3;
            jArr4 = jArr;
        }
        return jArr5;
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
        return this.baP;
    }

    @Override // def.abf
    public List<ta.a> JJ() {
        return this.bcn;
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
        abgVar.ai(this.baJ);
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
    public us JM() {
        return this.bcG.JM();
    }

    @Override // def.abf
    public long getDuration() {
        long j = 0;
        for (long j2 : this.baP) {
            j += j2;
        }
        return j;
    }

    public String toString() {
        return "ChangeTimeScaleTrack{source=" + this.bcG + '}';
    }

    @Override // def.abf
    public String getName() {
        return "timeScale(" + this.bcG.getName() + ")";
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
