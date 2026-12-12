package com.google.gson;

import java.io.IOException;
import java.io.StringWriter;
import java.math.BigDecimal;
import java.math.BigInteger;

/* compiled from: JsonElement.java */
/* loaded from: classes.dex */
public abstract class k {
    abstract k HD();

    public boolean HE() {
        return this instanceof h;
    }

    public boolean HF() {
        return this instanceof n;
    }

    public boolean HG() {
        return this instanceof q;
    }

    public boolean HH() {
        return this instanceof m;
    }

    public n HI() {
        if (HF()) {
            return (n) this;
        }
        throw new IllegalStateException("Not a JSON Object: " + this);
    }

    public h HJ() {
        if (HE()) {
            return (h) this;
        }
        throw new IllegalStateException("Not a JSON Array: " + this);
    }

    public q HK() {
        if (HG()) {
            return (q) this;
        }
        throw new IllegalStateException("Not a JSON Primitive: " + this);
    }

    public m HL() {
        if (HH()) {
            return (m) this;
        }
        throw new IllegalStateException("Not a JSON Null: " + this);
    }

    public boolean getAsBoolean() {
        throw new UnsupportedOperationException(getClass().getSimpleName());
    }

    Boolean HM() {
        throw new UnsupportedOperationException(getClass().getSimpleName());
    }

    public Number Hv() {
        throw new UnsupportedOperationException(getClass().getSimpleName());
    }

    public String Hw() {
        throw new UnsupportedOperationException(getClass().getSimpleName());
    }

    public double getAsDouble() {
        throw new UnsupportedOperationException(getClass().getSimpleName());
    }

    public float Hz() {
        throw new UnsupportedOperationException(getClass().getSimpleName());
    }

    public long getAsLong() {
        throw new UnsupportedOperationException(getClass().getSimpleName());
    }

    public int getAsInt() {
        throw new UnsupportedOperationException(getClass().getSimpleName());
    }

    public byte HA() {
        throw new UnsupportedOperationException(getClass().getSimpleName());
    }

    public char HB() {
        throw new UnsupportedOperationException(getClass().getSimpleName());
    }

    public BigDecimal Hx() {
        throw new UnsupportedOperationException(getClass().getSimpleName());
    }

    public BigInteger Hy() {
        throw new UnsupportedOperationException(getClass().getSimpleName());
    }

    public short HC() {
        throw new UnsupportedOperationException(getClass().getSimpleName());
    }

    public String toString() {
        try {
            StringWriter stringWriter = new StringWriter();
            com.google.gson.stream.c cVar = new com.google.gson.stream.c(stringWriter);
            cVar.setLenient(true);
            com.google.gson.internal.j.b(this, cVar);
            return stringWriter.toString();
        } catch (IOException e) {
            throw new AssertionError(e);
        }
    }
}
