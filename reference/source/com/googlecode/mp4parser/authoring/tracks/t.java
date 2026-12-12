package com.googlecode.mp4parser.authoring.tracks;

import com.umeng.commonsdk.proguard.ar;
import def.aba;
import def.abd;
import def.abe;
import def.abf;
import def.abg;
import def.afk;
import def.agv;
import def.ta;
import def.uj;
import def.uk;
import def.us;
import def.wg;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.Arrays;
import java.util.LinkedList;
import java.util.List;
import java.util.Map;

/* compiled from: SilenceTrackImpl.java */
/* loaded from: classes.dex */
public class t implements abf {
    List<abd> aNE = new LinkedList();
    long[] baP;
    abf bcG;
    String name;

    @Override // def.abf
    public List<ta.a> JJ() {
        return null;
    }

    @Override // def.abf
    public long[] JK() {
        return null;
    }

    @Override // def.abf
    public List<uj.a> JL() {
        return null;
    }

    @Override // def.abf
    public us JM() {
        return null;
    }

    @Override // def.abf
    public List<aba> JN() {
        return null;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
    }

    public t(abf abfVar, long j) {
        this.bcG = abfVar;
        this.name = j + "ms silence";
        if (wg.aNK.equals(abfVar.Dk().Dh().getType())) {
            int bA = agv.bA(((Ka().CE() * j) / 1000) / 1024);
            this.baP = new long[bA];
            Arrays.fill(this.baP, ((Ka().CE() * j) / bA) / 1000);
            while (true) {
                int i = bA - 1;
                if (bA <= 0) {
                    return;
                }
                this.aNE.add(new abe((ByteBuffer) ByteBuffer.wrap(new byte[]{33, ar.n, 4, 96, -116, 28}).rewind()));
                bA = i;
            }
        } else {
            throw new RuntimeException("Tracks of type " + abfVar.getClass().getSimpleName() + " are not supported");
        }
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
    public long getDuration() {
        long j = 0;
        for (long j2 : this.baP) {
            j += j2;
        }
        return j;
    }

    @Override // def.abf
    public abg Ka() {
        return this.bcG.Ka();
    }

    @Override // def.abf
    public String getHandler() {
        return this.bcG.getHandler();
    }

    @Override // def.abf
    public List<abd> JY() {
        return this.aNE;
    }

    @Override // def.abf
    public String getName() {
        return this.name;
    }

    @Override // def.abf
    public Map<afk, long[]> JO() {
        return this.bcG.JO();
    }
}
