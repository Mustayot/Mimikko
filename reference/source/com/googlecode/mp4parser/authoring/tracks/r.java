package com.googlecode.mp4parser.authoring.tracks;

import def.aay;
import def.abd;
import def.abe;
import def.abf;
import def.abg;
import def.ta;
import def.uj;
import def.uk;
import def.us;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.AbstractList;
import java.util.List;

/* compiled from: ReplaceSampleTrack.java */
/* loaded from: classes.dex */
public class r extends aay {
    private List<abd> aNE;
    private long aNw;
    abf bcN;
    private abd bfM;

    public r(abf abfVar, long j, ByteBuffer byteBuffer) {
        super("replace(" + abfVar.getName() + ")");
        this.bcN = abfVar;
        this.aNw = j;
        this.bfM = new abe(byteBuffer);
        this.aNE = new a(this, null);
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.bcN.close();
    }

    @Override // def.abf
    public List<abd> JY() {
        return this.aNE;
    }

    @Override // def.abf
    public uk Dk() {
        return this.bcN.Dk();
    }

    @Override // def.abf
    public synchronized long[] JZ() {
        return this.bcN.JZ();
    }

    @Override // def.aay, def.abf
    public List<ta.a> JJ() {
        return this.bcN.JJ();
    }

    @Override // def.aay, def.abf
    public synchronized long[] JK() {
        return this.bcN.JK();
    }

    @Override // def.aay, def.abf
    public List<uj.a> JL() {
        return this.bcN.JL();
    }

    @Override // def.abf
    public abg Ka() {
        return this.bcN.Ka();
    }

    @Override // def.abf
    public String getHandler() {
        return this.bcN.getHandler();
    }

    @Override // def.aay, def.abf
    public us JM() {
        return this.bcN.JM();
    }

    /* compiled from: ReplaceSampleTrack.java */
    private class a extends AbstractList<abd> {
        private a() {
        }

        /* synthetic */ a(r rVar, a aVar) {
            this();
        }

        @Override // java.util.AbstractList, java.util.List
        /* renamed from: eg, reason: merged with bridge method [inline-methods] */
        public abd get(int i) {
            if (r.this.aNw == i) {
                return r.this.bfM;
            }
            return r.this.bcN.JY().get(i);
        }

        @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
        public int size() {
            return r.this.bcN.JY().size();
        }
    }
}
