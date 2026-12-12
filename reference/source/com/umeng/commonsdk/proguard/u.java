package com.umeng.commonsdk.proguard;

import com.umeng.commonsdk.proguard.ae;
import java.io.ByteArrayOutputStream;
import java.io.UnsupportedEncodingException;

/* compiled from: TSerializer.java */
/* loaded from: classes2.dex */
public class u {
    private final ByteArrayOutputStream a;
    private final aw b;
    private ak c;

    public u() {
        this(new ae.a());
    }

    public u(am amVar) {
        this.a = new ByteArrayOutputStream();
        this.b = new aw(this.a);
        this.c = amVar.a(this.b);
    }

    public byte[] a(l lVar) throws r {
        this.a.reset();
        lVar.write(this.c);
        return this.a.toByteArray();
    }

    public String a(l lVar, String str) throws r {
        try {
            return new String(a(lVar), str);
        } catch (UnsupportedEncodingException unused) {
            throw new r("JVM DOES NOT SUPPORT ENCODING: " + str);
        }
    }

    public String b(l lVar) throws r {
        return new String(a(lVar));
    }
}
