package com.google.gson.internal.bind;

import com.google.gson.k;
import com.google.gson.m;
import com.google.gson.n;
import com.google.gson.q;
import java.io.IOException;
import java.io.Writer;
import java.util.ArrayList;
import java.util.List;

/* compiled from: JsonTreeWriter.java */
/* loaded from: classes.dex */
public final class d extends com.google.gson.stream.c {
    private static final Writer aWn = new Writer() { // from class: com.google.gson.internal.bind.d.1
        @Override // java.io.Writer
        public void write(char[] cArr, int i, int i2) {
            throw new AssertionError();
        }

        @Override // java.io.Writer, java.io.Flushable
        public void flush() throws IOException {
            throw new AssertionError();
        }

        @Override // java.io.Writer, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            throw new AssertionError();
        }
    };
    private static final q aWo = new q("closed");
    private final List<k> aWp;
    private String aWq;
    private k aWr;

    @Override // com.google.gson.stream.c, java.io.Flushable
    public void flush() throws IOException {
    }

    public d() {
        super(aWn);
        this.aWp = new ArrayList();
        this.aWr = m.aUW;
    }

    public k It() {
        if (!this.aWp.isEmpty()) {
            throw new IllegalStateException("Expected one JSON element but was " + this.aWp);
        }
        return this.aWr;
    }

    private k Iu() {
        return this.aWp.get(this.aWp.size() - 1);
    }

    private void f(k kVar) {
        if (this.aWq != null) {
            if (!kVar.HH() || IL()) {
                ((n) Iu()).a(this.aWq, kVar);
            }
            this.aWq = null;
            return;
        }
        if (this.aWp.isEmpty()) {
            this.aWr = kVar;
            return;
        }
        k Iu = Iu();
        if (Iu instanceof com.google.gson.h) {
            ((com.google.gson.h) Iu).b(kVar);
            return;
        }
        throw new IllegalStateException();
    }

    @Override // com.google.gson.stream.c
    public com.google.gson.stream.c Iv() throws IOException {
        com.google.gson.h hVar = new com.google.gson.h();
        f(hVar);
        this.aWp.add(hVar);
        return this;
    }

    @Override // com.google.gson.stream.c
    public com.google.gson.stream.c Iw() throws IOException {
        if (this.aWp.isEmpty() || this.aWq != null) {
            throw new IllegalStateException();
        }
        if (Iu() instanceof com.google.gson.h) {
            this.aWp.remove(this.aWp.size() - 1);
            return this;
        }
        throw new IllegalStateException();
    }

    @Override // com.google.gson.stream.c
    public com.google.gson.stream.c Ix() throws IOException {
        n nVar = new n();
        f(nVar);
        this.aWp.add(nVar);
        return this;
    }

    @Override // com.google.gson.stream.c
    public com.google.gson.stream.c Iy() throws IOException {
        if (this.aWp.isEmpty() || this.aWq != null) {
            throw new IllegalStateException();
        }
        if (Iu() instanceof n) {
            this.aWp.remove(this.aWp.size() - 1);
            return this;
        }
        throw new IllegalStateException();
    }

    @Override // com.google.gson.stream.c
    public com.google.gson.stream.c cq(String str) throws IOException {
        if (this.aWp.isEmpty() || this.aWq != null) {
            throw new IllegalStateException();
        }
        if (Iu() instanceof n) {
            this.aWq = str;
            return this;
        }
        throw new IllegalStateException();
    }

    @Override // com.google.gson.stream.c
    public com.google.gson.stream.c cr(String str) throws IOException {
        if (str == null) {
            return Iz();
        }
        f(new q(str));
        return this;
    }

    @Override // com.google.gson.stream.c
    public com.google.gson.stream.c Iz() throws IOException {
        f(m.aUW);
        return this;
    }

    @Override // com.google.gson.stream.c
    public com.google.gson.stream.c bL(boolean z) throws IOException {
        f(new q(Boolean.valueOf(z)));
        return this;
    }

    @Override // com.google.gson.stream.c
    public com.google.gson.stream.c b(Boolean bool) throws IOException {
        if (bool == null) {
            return Iz();
        }
        f(new q(bool));
        return this;
    }

    @Override // com.google.gson.stream.c
    public com.google.gson.stream.c s(double d) throws IOException {
        if (!isLenient() && (Double.isNaN(d) || Double.isInfinite(d))) {
            throw new IllegalArgumentException("JSON forbids NaN and infinities: " + d);
        }
        f(new q((Number) Double.valueOf(d)));
        return this;
    }

    @Override // com.google.gson.stream.c
    public com.google.gson.stream.c aR(long j) throws IOException {
        f(new q((Number) Long.valueOf(j)));
        return this;
    }

    @Override // com.google.gson.stream.c
    public com.google.gson.stream.c b(Number number) throws IOException {
        if (number == null) {
            return Iz();
        }
        if (!isLenient()) {
            double doubleValue = number.doubleValue();
            if (Double.isNaN(doubleValue) || Double.isInfinite(doubleValue)) {
                throw new IllegalArgumentException("JSON forbids NaN and infinities: " + number);
            }
        }
        f(new q(number));
        return this;
    }

    @Override // com.google.gson.stream.c, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        if (!this.aWp.isEmpty()) {
            throw new IOException("Incomplete document");
        }
        this.aWp.add(aWo);
    }
}
