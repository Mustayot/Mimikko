package com.google.gson.internal.bind;

import com.google.gson.stream.JsonToken;
import com.google.gson.u;
import com.google.gson.v;
import com.google.gson.w;
import def.zx;
import java.io.IOException;
import java.sql.Time;
import java.text.DateFormat;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;

/* compiled from: TimeTypeAdapter.java */
/* loaded from: classes.dex */
public final class g extends v<Time> {
    public static final w aWc = new w() { // from class: com.google.gson.internal.bind.TimeTypeAdapter$1
        @Override // com.google.gson.w
        public <T> v<T> a(com.google.gson.e eVar, zx<T> zxVar) {
            if (zxVar.IA() == Time.class) {
                return new g();
            }
            return null;
        }
    };
    private final DateFormat aWG = new SimpleDateFormat("hh:mm:ss a");

    @Override // com.google.gson.v
    /* renamed from: m, reason: merged with bridge method [inline-methods] */
    public synchronized Time b(com.google.gson.stream.a aVar) throws IOException {
        if (aVar.Io() == JsonToken.NULL) {
            aVar.nextNull();
            return null;
        }
        try {
            return new Time(this.aWG.parse(aVar.nextString()).getTime());
        } catch (ParseException e) {
            throw new u(e);
        }
    }

    @Override // com.google.gson.v
    public synchronized void a(com.google.gson.stream.c cVar, Time time) throws IOException {
        cVar.cr(time == null ? null : this.aWG.format((Date) time));
    }
}
