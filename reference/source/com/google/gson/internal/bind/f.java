package com.google.gson.internal.bind;

import com.google.gson.stream.JsonToken;
import com.google.gson.u;
import com.google.gson.v;
import com.google.gson.w;
import def.zx;
import java.io.IOException;
import java.sql.Date;
import java.text.DateFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;

/* compiled from: SqlDateTypeAdapter.java */
/* loaded from: classes.dex */
public final class f extends v<Date> {
    public static final w aWc = new w() { // from class: com.google.gson.internal.bind.SqlDateTypeAdapter$1
        @Override // com.google.gson.w
        public <T> v<T> a(com.google.gson.e eVar, zx<T> zxVar) {
            if (zxVar.IA() == Date.class) {
                return new f();
            }
            return null;
        }
    };
    private final DateFormat aWG = new SimpleDateFormat("MMM d, yyyy");

    @Override // com.google.gson.v
    /* renamed from: l, reason: merged with bridge method [inline-methods] */
    public synchronized Date b(com.google.gson.stream.a aVar) throws IOException {
        if (aVar.Io() == JsonToken.NULL) {
            aVar.nextNull();
            return null;
        }
        try {
            return new Date(this.aWG.parse(aVar.nextString()).getTime());
        } catch (ParseException e) {
            throw new u(e);
        }
    }

    @Override // com.google.gson.v
    public synchronized void a(com.google.gson.stream.c cVar, Date date) throws IOException {
        cVar.cr(date == null ? null : this.aWG.format((java.util.Date) date));
    }
}
