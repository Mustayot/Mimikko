package okhttp3;

import def.cdg;
import def.cdi;
import def.cds;
import def.ceb;
import java.io.File;
import java.io.IOException;
import java.nio.charset.Charset;
import javax.annotation.Nullable;
import okhttp3.internal.Util;

/* compiled from: RequestBody.java */
/* loaded from: classes.dex */
public abstract class ac {
    public long contentLength() throws IOException {
        return -1L;
    }

    @Nullable
    public abstract x contentType();

    public abstract void writeTo(cdg cdgVar) throws IOException;

    public static ac create(@Nullable x xVar, String str) {
        Charset charset = Util.UTF_8;
        if (xVar != null && (charset = xVar.charset()) == null) {
            charset = Util.UTF_8;
            xVar = x.oN(xVar + "; charset=utf-8");
        }
        return create(xVar, str.getBytes(charset));
    }

    public static ac create(@Nullable final x xVar, final cdi cdiVar) {
        return new ac() { // from class: okhttp3.ac.1
            @Override // okhttp3.ac
            @Nullable
            public x contentType() {
                return x.this;
            }

            @Override // okhttp3.ac
            public long contentLength() throws IOException {
                return cdiVar.size();
            }

            @Override // okhttp3.ac
            public void writeTo(cdg cdgVar) throws IOException {
                cdgVar.d(cdiVar);
            }
        };
    }

    public static ac create(@Nullable x xVar, byte[] bArr) {
        return create(xVar, bArr, 0, bArr.length);
    }

    public static ac create(@Nullable final x xVar, final byte[] bArr, final int i, final int i2) {
        if (bArr == null) {
            throw new NullPointerException("content == null");
        }
        Util.checkOffsetAndCount(bArr.length, i, i2);
        return new ac() { // from class: okhttp3.ac.2
            @Override // okhttp3.ac
            @Nullable
            public x contentType() {
                return x.this;
            }

            @Override // okhttp3.ac
            public long contentLength() {
                return i2;
            }

            @Override // okhttp3.ac
            public void writeTo(cdg cdgVar) throws IOException {
                cdgVar.m(bArr, i, i2);
            }
        };
    }

    public static ac create(@Nullable final x xVar, final File file) {
        if (file == null) {
            throw new NullPointerException("content == null");
        }
        return new ac() { // from class: okhttp3.ac.3
            @Override // okhttp3.ac
            @Nullable
            public x contentType() {
                return x.this;
            }

            @Override // okhttp3.ac
            public long contentLength() {
                return file.length();
            }

            @Override // okhttp3.ac
            public void writeTo(cdg cdgVar) throws IOException {
                ceb source;
                ceb cebVar = null;
                try {
                    source = cds.source(file);
                } catch (Throwable th) {
                    th = th;
                }
                try {
                    cdgVar.a(source);
                    Util.closeQuietly(source);
                } catch (Throwable th2) {
                    th = th2;
                    cebVar = source;
                    Util.closeQuietly(cebVar);
                    throw th;
                }
            }
        };
    }
}
