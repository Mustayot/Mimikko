package com.google.gson.internal;

import com.google.gson.l;
import com.google.gson.m;
import com.google.gson.o;
import com.google.gson.u;
import java.io.EOFException;
import java.io.IOException;
import java.io.Writer;

/* compiled from: Streams.java */
/* loaded from: classes.dex */
public final class j {
    private j() {
        throw new UnsupportedOperationException();
    }

    public static com.google.gson.k h(com.google.gson.stream.a aVar) throws o {
        boolean z;
        try {
            try {
                aVar.Io();
                z = false;
            } catch (EOFException e) {
                e = e;
                z = true;
            }
            try {
                return com.google.gson.internal.bind.i.aXO.b(aVar);
            } catch (EOFException e2) {
                e = e2;
                if (z) {
                    return m.aUW;
                }
                throw new u(e);
            }
        } catch (com.google.gson.stream.d e3) {
            throw new u(e3);
        } catch (IOException e4) {
            throw new l(e4);
        } catch (NumberFormatException e5) {
            throw new u(e5);
        }
    }

    public static void b(com.google.gson.k kVar, com.google.gson.stream.c cVar) throws IOException {
        com.google.gson.internal.bind.i.aXO.a(cVar, (com.google.gson.stream.c) kVar);
    }

    public static Writer b(Appendable appendable) {
        return appendable instanceof Writer ? (Writer) appendable : new a(appendable);
    }

    /* compiled from: Streams.java */
    private static final class a extends Writer {
        private final Appendable aAA;
        private final C0028a aVX = new C0028a();

        @Override // java.io.Writer, java.io.Closeable, java.lang.AutoCloseable
        public void close() {
        }

        @Override // java.io.Writer, java.io.Flushable
        public void flush() {
        }

        a(Appendable appendable) {
            this.aAA = appendable;
        }

        @Override // java.io.Writer
        public void write(char[] cArr, int i, int i2) throws IOException {
            this.aVX.chars = cArr;
            this.aAA.append(this.aVX, i, i2 + i);
        }

        @Override // java.io.Writer
        public void write(int i) throws IOException {
            this.aAA.append((char) i);
        }

        /* compiled from: Streams.java */
        /* renamed from: com.google.gson.internal.j$a$a, reason: collision with other inner class name */
        static class C0028a implements CharSequence {
            char[] chars;

            C0028a() {
            }

            @Override // java.lang.CharSequence
            public int length() {
                return this.chars.length;
            }

            @Override // java.lang.CharSequence
            public char charAt(int i) {
                return this.chars[i];
            }

            @Override // java.lang.CharSequence
            public CharSequence subSequence(int i, int i2) {
                return new String(this.chars, i, i2 - i);
            }
        }
    }
}
