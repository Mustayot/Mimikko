package com.googlecode.mp4parser.authoring.tracks;

import def.aap;
import def.aay;
import def.abd;
import def.abe;
import def.abg;
import def.ta;
import def.uj;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: AbstractH26XTrack.java */
/* loaded from: classes.dex */
public abstract class c extends aay {
    static int bcm = 67107840;
    private aap aND;
    protected long[] baP;
    abg baT;
    protected List<ta.a> bcn;
    protected List<uj.a> bco;
    protected List<Integer> bcp;

    @Override // def.abf
    public abg Ka() {
        return this.baT;
    }

    public c(aap aapVar) {
        super(aapVar.toString());
        this.bcn = new ArrayList();
        this.bco = new ArrayList();
        this.bcp = new ArrayList();
        this.baT = new abg();
        this.aND = aapVar;
    }

    /* compiled from: AbstractH26XTrack.java */
    public static class a {
        ByteBuffer aFQ;
        aap aND;
        long bcq = 0;
        int bcr = 0;
        long start;

        public void Kh() throws IOException {
            this.aFQ = this.aND.l(this.bcq, Math.min(this.aND.size() - this.bcq, c.bcm));
        }

        public a(aap aapVar) throws IOException {
            this.aND = aapVar;
            Kh();
        }

        public boolean Ki() throws IOException {
            if (this.aFQ.limit() - this.bcr >= 3) {
                return this.aFQ.get(this.bcr) == 0 && this.aFQ.get(this.bcr + 1) == 0 && this.aFQ.get(this.bcr + 2) == 1;
            }
            if (this.bcq + this.bcr + 3 < this.aND.size()) {
                return false;
            }
            throw new EOFException();
        }

        public boolean Kj() throws IOException {
            if (this.aFQ.limit() - this.bcr >= 3) {
                return this.aFQ.get(this.bcr) == 0 && this.aFQ.get(this.bcr + 1) == 0 && (this.aFQ.get(this.bcr + 2) == 0 || this.aFQ.get(this.bcr + 2) == 1);
            }
            if (this.bcq + this.bcr + 3 > this.aND.size()) {
                return this.bcq + ((long) this.bcr) == this.aND.size();
            }
            this.bcq = this.start;
            this.bcr = 0;
            Kh();
            return Kj();
        }

        public void Kk() {
            this.bcr++;
        }

        public void Kl() {
            this.bcr += 3;
            this.start = this.bcq + this.bcr;
        }

        public ByteBuffer Km() {
            if (this.start >= this.bcq) {
                this.aFQ.position((int) (this.start - this.bcq));
                ByteBuffer slice = this.aFQ.slice();
                slice.limit((int) (this.bcr - (this.start - this.bcq)));
                return slice;
            }
            throw new RuntimeException("damn! NAL exceeds buffer");
        }
    }

    protected ByteBuffer a(a aVar) throws IOException {
        while (!aVar.Ki()) {
            try {
                aVar.Kk();
            } catch (EOFException unused) {
                return null;
            }
        }
        aVar.Kl();
        while (!aVar.Kj()) {
            aVar.Kk();
        }
        return aVar.Km();
    }

    protected abd Q(List<? extends ByteBuffer> list) {
        byte[] bArr = new byte[list.size() * 4];
        ByteBuffer wrap = ByteBuffer.wrap(bArr);
        Iterator<? extends ByteBuffer> it = list.iterator();
        while (it.hasNext()) {
            wrap.putInt(it.next().remaining());
        }
        ByteBuffer[] byteBufferArr = new ByteBuffer[list.size() * 2];
        for (int i = 0; i < list.size(); i++) {
            int i2 = i * 2;
            byteBufferArr[i2] = ByteBuffer.wrap(bArr, i * 4, 4);
            byteBufferArr[i2 + 1] = list.get(i);
        }
        return new abe(byteBufferArr);
    }

    @Override // def.abf
    public long[] JZ() {
        return this.baP;
    }

    @Override // def.aay, def.abf
    public List<ta.a> JJ() {
        return this.bcn;
    }

    @Override // def.aay, def.abf
    public long[] JK() {
        long[] jArr = new long[this.bcp.size()];
        for (int i = 0; i < this.bcp.size(); i++) {
            jArr[i] = this.bcp.get(i).intValue();
        }
        return jArr;
    }

    @Override // def.aay, def.abf
    public List<uj.a> JL() {
        return this.bco;
    }

    static InputStream p(InputStream inputStream) {
        return new k(inputStream);
    }

    protected static byte[] M(ByteBuffer byteBuffer) {
        ByteBuffer duplicate = byteBuffer.duplicate();
        byte[] bArr = new byte[duplicate.remaining()];
        duplicate.get(bArr, 0, bArr.length);
        return bArr;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.aND.close();
    }
}
