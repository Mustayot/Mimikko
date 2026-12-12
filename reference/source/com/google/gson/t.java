package com.google.gson;

import com.google.gson.stream.JsonToken;
import java.io.EOFException;
import java.io.IOException;
import java.io.Reader;
import java.io.StringReader;
import java.util.Iterator;
import java.util.NoSuchElementException;

/* compiled from: JsonStreamParser.java */
/* loaded from: classes.dex */
public final class t implements Iterator<k> {
    private final com.google.gson.stream.a aUZ;
    private final Object lock;

    public t(String str) {
        this(new StringReader(str));
    }

    public t(Reader reader) {
        this.aUZ = new com.google.gson.stream.a(reader);
        this.aUZ.setLenient(true);
        this.lock = new Object();
    }

    @Override // java.util.Iterator
    /* renamed from: HT, reason: merged with bridge method [inline-methods] */
    public k next() throws o {
        if (!hasNext()) {
            throw new NoSuchElementException();
        }
        try {
            return com.google.gson.internal.j.h(this.aUZ);
        } catch (o e) {
            if (e.getCause() instanceof EOFException) {
                throw new NoSuchElementException();
            }
            throw e;
        } catch (OutOfMemoryError e2) {
            throw new o("Failed parsing JSON source to Json", e2);
        } catch (StackOverflowError e3) {
            throw new o("Failed parsing JSON source to Json", e3);
        }
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        boolean z;
        synchronized (this.lock) {
            try {
                try {
                    try {
                        z = this.aUZ.Io() != JsonToken.END_DOCUMENT;
                    } catch (IOException e) {
                        throw new l(e);
                    }
                } catch (com.google.gson.stream.d e2) {
                    throw new u(e2);
                }
            } catch (Throwable th) {
                throw th;
            }
        }
        return z;
    }

    @Override // java.util.Iterator
    public void remove() {
        throw new UnsupportedOperationException();
    }
}
