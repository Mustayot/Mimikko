package com.google.gson.internal.bind;

import com.google.gson.k;
import com.google.gson.m;
import com.google.gson.n;
import com.google.gson.q;
import com.google.gson.stream.JsonToken;
import java.io.IOException;
import java.io.Reader;
import java.util.Iterator;
import java.util.Map;
import kotlin.text.aa;

/* compiled from: JsonTreeReader.java */
/* loaded from: classes.dex */
public final class c extends com.google.gson.stream.a {
    private static final Reader aWh = new Reader() { // from class: com.google.gson.internal.bind.c.1
        @Override // java.io.Reader
        public int read(char[] cArr, int i, int i2) throws IOException {
            throw new AssertionError();
        }

        @Override // java.io.Reader, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            throw new AssertionError();
        }
    };
    private static final Object aWi = new Object();
    private Object[] aWj;
    private int aWk;
    private String[] aWl;
    private int[] aWm;

    public c(k kVar) {
        super(aWh);
        this.aWj = new Object[32];
        this.aWk = 0;
        this.aWl = new String[32];
        this.aWm = new int[32];
        push(kVar);
    }

    @Override // com.google.gson.stream.a
    public void beginArray() throws IOException {
        a(JsonToken.BEGIN_ARRAY);
        push(((com.google.gson.h) Ip()).iterator());
        this.aWm[this.aWk - 1] = 0;
    }

    @Override // com.google.gson.stream.a
    public void endArray() throws IOException {
        a(JsonToken.END_ARRAY);
        Iq();
        Iq();
        if (this.aWk > 0) {
            int[] iArr = this.aWm;
            int i = this.aWk - 1;
            iArr[i] = iArr[i] + 1;
        }
    }

    @Override // com.google.gson.stream.a
    public void beginObject() throws IOException {
        a(JsonToken.BEGIN_OBJECT);
        push(((n) Ip()).entrySet().iterator());
    }

    @Override // com.google.gson.stream.a
    public void endObject() throws IOException {
        a(JsonToken.END_OBJECT);
        Iq();
        Iq();
        if (this.aWk > 0) {
            int[] iArr = this.aWm;
            int i = this.aWk - 1;
            iArr[i] = iArr[i] + 1;
        }
    }

    @Override // com.google.gson.stream.a
    public boolean hasNext() throws IOException {
        JsonToken Io = Io();
        return (Io == JsonToken.END_OBJECT || Io == JsonToken.END_ARRAY) ? false : true;
    }

    @Override // com.google.gson.stream.a
    public JsonToken Io() throws IOException {
        if (this.aWk == 0) {
            return JsonToken.END_DOCUMENT;
        }
        Object Ip = Ip();
        if (Ip instanceof Iterator) {
            boolean z = this.aWj[this.aWk - 2] instanceof n;
            Iterator it = (Iterator) Ip;
            if (!it.hasNext()) {
                return z ? JsonToken.END_OBJECT : JsonToken.END_ARRAY;
            }
            if (z) {
                return JsonToken.NAME;
            }
            push(it.next());
            return Io();
        }
        if (Ip instanceof n) {
            return JsonToken.BEGIN_OBJECT;
        }
        if (Ip instanceof com.google.gson.h) {
            return JsonToken.BEGIN_ARRAY;
        }
        if (Ip instanceof q) {
            q qVar = (q) Ip;
            if (qVar.HS()) {
                return JsonToken.STRING;
            }
            if (qVar.HQ()) {
                return JsonToken.BOOLEAN;
            }
            if (qVar.HR()) {
                return JsonToken.NUMBER;
            }
            throw new AssertionError();
        }
        if (Ip instanceof m) {
            return JsonToken.NULL;
        }
        if (Ip == aWi) {
            throw new IllegalStateException("JsonReader is closed");
        }
        throw new AssertionError();
    }

    private Object Ip() {
        return this.aWj[this.aWk - 1];
    }

    private Object Iq() {
        Object[] objArr = this.aWj;
        int i = this.aWk - 1;
        this.aWk = i;
        Object obj = objArr[i];
        this.aWj[this.aWk] = null;
        return obj;
    }

    private void a(JsonToken jsonToken) throws IOException {
        if (Io() == jsonToken) {
            return;
        }
        throw new IllegalStateException("Expected " + jsonToken + " but was " + Io() + Is());
    }

    @Override // com.google.gson.stream.a
    public String nextName() throws IOException {
        a(JsonToken.NAME);
        Map.Entry entry = (Map.Entry) ((Iterator) Ip()).next();
        String str = (String) entry.getKey();
        this.aWl[this.aWk - 1] = str;
        push(entry.getValue());
        return str;
    }

    @Override // com.google.gson.stream.a
    public String nextString() throws IOException {
        JsonToken Io = Io();
        if (Io != JsonToken.STRING && Io != JsonToken.NUMBER) {
            throw new IllegalStateException("Expected " + JsonToken.STRING + " but was " + Io + Is());
        }
        String Hw = ((q) Iq()).Hw();
        if (this.aWk > 0) {
            int[] iArr = this.aWm;
            int i = this.aWk - 1;
            iArr[i] = iArr[i] + 1;
        }
        return Hw;
    }

    @Override // com.google.gson.stream.a
    public boolean nextBoolean() throws IOException {
        a(JsonToken.BOOLEAN);
        boolean asBoolean = ((q) Iq()).getAsBoolean();
        if (this.aWk > 0) {
            int[] iArr = this.aWm;
            int i = this.aWk - 1;
            iArr[i] = iArr[i] + 1;
        }
        return asBoolean;
    }

    @Override // com.google.gson.stream.a
    public void nextNull() throws IOException {
        a(JsonToken.NULL);
        Iq();
        if (this.aWk > 0) {
            int[] iArr = this.aWm;
            int i = this.aWk - 1;
            iArr[i] = iArr[i] + 1;
        }
    }

    @Override // com.google.gson.stream.a
    public double nextDouble() throws IOException {
        JsonToken Io = Io();
        if (Io != JsonToken.NUMBER && Io != JsonToken.STRING) {
            throw new IllegalStateException("Expected " + JsonToken.NUMBER + " but was " + Io + Is());
        }
        double asDouble = ((q) Ip()).getAsDouble();
        if (!isLenient() && (Double.isNaN(asDouble) || Double.isInfinite(asDouble))) {
            throw new NumberFormatException("JSON forbids NaN and infinities: " + asDouble);
        }
        Iq();
        if (this.aWk > 0) {
            int[] iArr = this.aWm;
            int i = this.aWk - 1;
            iArr[i] = iArr[i] + 1;
        }
        return asDouble;
    }

    @Override // com.google.gson.stream.a
    public long nextLong() throws IOException {
        JsonToken Io = Io();
        if (Io != JsonToken.NUMBER && Io != JsonToken.STRING) {
            throw new IllegalStateException("Expected " + JsonToken.NUMBER + " but was " + Io + Is());
        }
        long asLong = ((q) Ip()).getAsLong();
        Iq();
        if (this.aWk > 0) {
            int[] iArr = this.aWm;
            int i = this.aWk - 1;
            iArr[i] = iArr[i] + 1;
        }
        return asLong;
    }

    @Override // com.google.gson.stream.a
    public int nextInt() throws IOException {
        JsonToken Io = Io();
        if (Io != JsonToken.NUMBER && Io != JsonToken.STRING) {
            throw new IllegalStateException("Expected " + JsonToken.NUMBER + " but was " + Io + Is());
        }
        int asInt = ((q) Ip()).getAsInt();
        Iq();
        if (this.aWk > 0) {
            int[] iArr = this.aWm;
            int i = this.aWk - 1;
            iArr[i] = iArr[i] + 1;
        }
        return asInt;
    }

    @Override // com.google.gson.stream.a, java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.aWj = new Object[]{aWi};
        this.aWk = 1;
    }

    @Override // com.google.gson.stream.a
    public void skipValue() throws IOException {
        if (Io() == JsonToken.NAME) {
            nextName();
            this.aWl[this.aWk - 2] = "null";
        } else {
            Iq();
            if (this.aWk > 0) {
                this.aWl[this.aWk - 1] = "null";
            }
        }
        if (this.aWk > 0) {
            int[] iArr = this.aWm;
            int i = this.aWk - 1;
            iArr[i] = iArr[i] + 1;
        }
    }

    @Override // com.google.gson.stream.a
    public String toString() {
        return getClass().getSimpleName();
    }

    public void Ir() throws IOException {
        a(JsonToken.NAME);
        Map.Entry entry = (Map.Entry) ((Iterator) Ip()).next();
        push(entry.getValue());
        push(new q((String) entry.getKey()));
    }

    private void push(Object obj) {
        if (this.aWk == this.aWj.length) {
            Object[] objArr = new Object[this.aWk * 2];
            int[] iArr = new int[this.aWk * 2];
            String[] strArr = new String[this.aWk * 2];
            System.arraycopy(this.aWj, 0, objArr, 0, this.aWk);
            System.arraycopy(this.aWm, 0, iArr, 0, this.aWk);
            System.arraycopy(this.aWl, 0, strArr, 0, this.aWk);
            this.aWj = objArr;
            this.aWm = iArr;
            this.aWl = strArr;
        }
        Object[] objArr2 = this.aWj;
        int i = this.aWk;
        this.aWk = i + 1;
        objArr2[i] = obj;
    }

    @Override // com.google.gson.stream.a
    public String getPath() {
        StringBuilder sb = new StringBuilder();
        sb.append(aa.dRQ);
        int i = 0;
        while (i < this.aWk) {
            if (this.aWj[i] instanceof com.google.gson.h) {
                i++;
                if (this.aWj[i] instanceof Iterator) {
                    sb.append('[');
                    sb.append(this.aWm[i]);
                    sb.append(']');
                }
            } else if (this.aWj[i] instanceof n) {
                i++;
                if (this.aWj[i] instanceof Iterator) {
                    sb.append('.');
                    if (this.aWl[i] != null) {
                        sb.append(this.aWl[i]);
                    }
                }
            }
            i++;
        }
        return sb.toString();
    }

    private String Is() {
        return " at path " + getPath();
    }
}
