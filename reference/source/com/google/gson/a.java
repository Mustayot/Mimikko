package com.google.gson;

import com.google.gson.stream.JsonToken;
import def.zw;
import java.io.IOException;
import java.sql.Timestamp;
import java.text.DateFormat;
import java.text.ParseException;
import java.text.ParsePosition;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

/* compiled from: DefaultDateTypeAdapter.java */
/* loaded from: classes.dex */
final class a extends v<Date> {
    private static final String aUh = "DefaultDateTypeAdapter";
    private final Class<? extends Date> aUi;
    private final DateFormat aUj;
    private final DateFormat aUk;

    a(Class<? extends Date> cls) {
        this(cls, DateFormat.getDateTimeInstance(2, 2, Locale.US), DateFormat.getDateTimeInstance(2, 2));
    }

    a(Class<? extends Date> cls, String str) {
        this(cls, new SimpleDateFormat(str, Locale.US), new SimpleDateFormat(str));
    }

    a(Class<? extends Date> cls, int i) {
        this(cls, DateFormat.getDateInstance(i, Locale.US), DateFormat.getDateInstance(i));
    }

    public a(int i, int i2) {
        this((Class<? extends Date>) Date.class, DateFormat.getDateTimeInstance(i, i2, Locale.US), DateFormat.getDateTimeInstance(i, i2));
    }

    public a(Class<? extends Date> cls, int i, int i2) {
        this(cls, DateFormat.getDateTimeInstance(i, i2, Locale.US), DateFormat.getDateTimeInstance(i, i2));
    }

    a(Class<? extends Date> cls, DateFormat dateFormat, DateFormat dateFormat2) {
        if (cls != Date.class && cls != java.sql.Date.class && cls != Timestamp.class) {
            throw new IllegalArgumentException("Date type must be one of " + Date.class + ", " + Timestamp.class + ", or " + java.sql.Date.class + " but was " + cls);
        }
        this.aUi = cls;
        this.aUj = dateFormat;
        this.aUk = dateFormat2;
    }

    @Override // com.google.gson.v
    public void a(com.google.gson.stream.c cVar, Date date) throws IOException {
        synchronized (this.aUk) {
            cVar.cr(this.aUj.format(date));
        }
    }

    @Override // com.google.gson.v
    /* renamed from: a, reason: merged with bridge method [inline-methods] */
    public Date b(com.google.gson.stream.a aVar) throws IOException {
        if (aVar.Io() != JsonToken.STRING) {
            throw new o("The date should be a string value");
        }
        Date cg = cg(aVar.nextString());
        if (this.aUi == Date.class) {
            return cg;
        }
        if (this.aUi == Timestamp.class) {
            return new Timestamp(cg.getTime());
        }
        if (this.aUi == java.sql.Date.class) {
            return new java.sql.Date(cg.getTime());
        }
        throw new AssertionError();
    }

    private Date cg(String str) {
        Date parse;
        synchronized (this.aUk) {
            try {
                try {
                    try {
                        parse = this.aUk.parse(str);
                    } catch (ParseException e) {
                        throw new u(str, e);
                    }
                } catch (ParseException unused) {
                    return zw.parse(str, new ParsePosition(0));
                }
            } catch (ParseException unused2) {
                return this.aUj.parse(str);
            }
        }
        return parse;
    }

    public String toString() {
        return aUh + '(' + this.aUk.getClass().getSimpleName() + ')';
    }
}
