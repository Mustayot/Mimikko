package com.google.gson.internal.bind;

import com.google.gson.stream.JsonToken;
import com.google.gson.u;
import com.google.gson.v;
import com.google.gson.w;
import def.zw;
import def.zx;
import java.io.IOException;
import java.text.DateFormat;
import java.text.ParseException;
import java.text.ParsePosition;
import java.util.Date;
import java.util.Locale;

/* compiled from: DateTypeAdapter.java */
/* loaded from: classes.dex */
public final class b extends v<Date> {
    public static final w aWc = new w() { // from class: com.google.gson.internal.bind.DateTypeAdapter$1
        @Override // com.google.gson.w
        public <T> v<T> a(com.google.gson.e eVar, zx<T> zxVar) {
            if (zxVar.IA() == Date.class) {
                return new b();
            }
            return null;
        }
    };
    private final DateFormat aUj = DateFormat.getDateTimeInstance(2, 2, Locale.US);
    private final DateFormat aUk = DateFormat.getDateTimeInstance(2, 2);

    @Override // com.google.gson.v
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public Date b(com.google.gson.stream.a aVar) throws IOException {
        if (aVar.Io() == JsonToken.NULL) {
            aVar.nextNull();
            return null;
        }
        return cg(aVar.nextString());
    }

    private synchronized Date cg(String str) {
        try {
            try {
                try {
                } catch (ParseException e) {
                    throw new u(str, e);
                }
            } catch (ParseException unused) {
                return zw.parse(str, new ParsePosition(0));
            }
        } catch (ParseException unused2) {
            return this.aUj.parse(str);
        }
        return this.aUk.parse(str);
    }

    @Override // com.google.gson.v
    public synchronized void a(com.google.gson.stream.c cVar, Date date) throws IOException {
        if (date == null) {
            cVar.Iz();
        } else {
            cVar.cr(this.aUj.format(date));
        }
    }
}
