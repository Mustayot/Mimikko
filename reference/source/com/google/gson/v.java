package com.google.gson;

import com.google.gson.stream.JsonToken;
import java.io.IOException;
import java.io.Reader;
import java.io.StringReader;
import java.io.StringWriter;
import java.io.Writer;

/* compiled from: TypeAdapter.java */
/* loaded from: classes.dex */
public abstract class v<T> {
    public abstract void a(com.google.gson.stream.c cVar, T t) throws IOException;

    public abstract T b(com.google.gson.stream.a aVar) throws IOException;

    public final void a(Writer writer, T t) throws IOException {
        a(new com.google.gson.stream.c(writer), (com.google.gson.stream.c) t);
    }

    public final v<T> HU() {
        return new v<T>() { // from class: com.google.gson.v.1
            @Override // com.google.gson.v
            public void a(com.google.gson.stream.c cVar, T t) throws IOException {
                if (t == null) {
                    cVar.Iz();
                } else {
                    v.this.a(cVar, (com.google.gson.stream.c) t);
                }
            }

            @Override // com.google.gson.v
            public T b(com.google.gson.stream.a aVar) throws IOException {
                if (aVar.Io() == JsonToken.NULL) {
                    aVar.nextNull();
                    return null;
                }
                return (T) v.this.b(aVar);
            }
        };
    }

    public final String W(T t) {
        StringWriter stringWriter = new StringWriter();
        try {
            a((Writer) stringWriter, (StringWriter) t);
            return stringWriter.toString();
        } catch (IOException e) {
            throw new AssertionError(e);
        }
    }

    public final k V(T t) {
        try {
            com.google.gson.internal.bind.d dVar = new com.google.gson.internal.bind.d();
            a((com.google.gson.stream.c) dVar, (com.google.gson.internal.bind.d) t);
            return dVar.It();
        } catch (IOException e) {
            throw new l(e);
        }
    }

    public final T d(Reader reader) throws IOException {
        return b(new com.google.gson.stream.a(reader));
    }

    public final T cp(String str) throws IOException {
        return d(new StringReader(str));
    }

    public final T e(k kVar) {
        try {
            return b(new com.google.gson.internal.bind.c(kVar));
        } catch (IOException e) {
            throw new l(e);
        }
    }
}
