package com.google.gson;

import com.google.gson.stream.JsonToken;
import java.io.IOException;
import java.io.Reader;
import java.io.StringReader;

/* compiled from: JsonParser.java */
/* loaded from: classes.dex */
public final class p {
    public k co(String str) throws u {
        return c(new StringReader(str));
    }

    public k c(Reader reader) throws l, u {
        try {
            com.google.gson.stream.a aVar = new com.google.gson.stream.a(reader);
            k h = h(aVar);
            if (!h.HH() && aVar.Io() != JsonToken.END_DOCUMENT) {
                throw new u("Did not consume the entire document.");
            }
            return h;
        } catch (com.google.gson.stream.d e) {
            throw new u(e);
        } catch (IOException e2) {
            throw new l(e2);
        } catch (NumberFormatException e3) {
            throw new u(e3);
        }
    }

    public k h(com.google.gson.stream.a aVar) throws l, u {
        boolean isLenient = aVar.isLenient();
        aVar.setLenient(true);
        try {
            try {
                try {
                    return com.google.gson.internal.j.h(aVar);
                } catch (StackOverflowError e) {
                    throw new o("Failed parsing JSON source: " + aVar + " to Json", e);
                }
            } catch (OutOfMemoryError e2) {
                throw new o("Failed parsing JSON source: " + aVar + " to Json", e2);
            }
        } finally {
            aVar.setLenient(isLenient);
        }
    }
}
