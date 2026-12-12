package okhttp3;

import def.cdf;
import def.cdh;
import def.cdi;
import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.nio.charset.Charset;
import javax.annotation.Nullable;
import okhttp3.internal.Util;

/* compiled from: ResponseBody.java */
/* loaded from: classes.dex */
public abstract class ae implements Closeable {
    private Reader reader;

    public abstract long contentLength();

    @Nullable
    public abstract x contentType();

    public abstract cdh source();

    public final InputStream byteStream() {
        return source().aUb();
    }

    public final byte[] bytes() throws IOException {
        long contentLength = contentLength();
        if (contentLength > 2147483647L) {
            throw new IOException("Cannot buffer entire body for content length: " + contentLength);
        }
        cdh source = source();
        try {
            byte[] ap = source.ap();
            Util.closeQuietly(source);
            if (contentLength == -1 || contentLength == ap.length) {
                return ap;
            }
            throw new IOException("Content-Length (" + contentLength + ") and stream length (" + ap.length + ") disagree");
        } catch (Throwable th) {
            Util.closeQuietly(source);
            throw th;
        }
    }

    public final Reader charStream() {
        Reader reader = this.reader;
        if (reader != null) {
            return reader;
        }
        a aVar = new a(source(), charset());
        this.reader = aVar;
        return aVar;
    }

    public final String string() throws IOException {
        cdh source = source();
        try {
            return source.c(Util.bomAwareCharset(source, charset()));
        } finally {
            Util.closeQuietly(source);
        }
    }

    private Charset charset() {
        x contentType = contentType();
        return contentType != null ? contentType.b(Util.UTF_8) : Util.UTF_8;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        Util.closeQuietly(source());
    }

    public static ae create(@Nullable x xVar, String str) {
        Charset charset = Util.UTF_8;
        if (xVar != null && (charset = xVar.charset()) == null) {
            charset = Util.UTF_8;
            xVar = x.oN(xVar + "; charset=utf-8");
        }
        cdf d = new cdf().d(str, charset);
        return create(xVar, d.size(), d);
    }

    public static ae create(@Nullable x xVar, byte[] bArr) {
        return create(xVar, bArr.length, new cdf().bk(bArr));
    }

    public static ae create(@Nullable x xVar, cdi cdiVar) {
        return create(xVar, cdiVar.size(), new cdf().d(cdiVar));
    }

    public static ae create(@Nullable final x xVar, final long j, final cdh cdhVar) {
        if (cdhVar == null) {
            throw new NullPointerException("source == null");
        }
        return new ae() { // from class: okhttp3.ae.1
            @Override // okhttp3.ae
            @Nullable
            public x contentType() {
                return x.this;
            }

            @Override // okhttp3.ae
            public long contentLength() {
                return j;
            }

            @Override // okhttp3.ae
            public cdh source() {
                return cdhVar;
            }
        };
    }

    /* compiled from: ResponseBody.java */
    /* loaded from: classes2.dex */
    static final class a extends Reader {
        private final Charset awa;
        private boolean closed;
        private Reader dYk;
        private final cdh source;

        a(cdh cdhVar, Charset charset) {
            this.source = cdhVar;
            this.awa = charset;
        }

        @Override // java.io.Reader
        public int read(char[] cArr, int i, int i2) throws IOException {
            if (this.closed) {
                throw new IOException("Stream closed");
            }
            Reader reader = this.dYk;
            if (reader == null) {
                InputStreamReader inputStreamReader = new InputStreamReader(this.source.aUb(), Util.bomAwareCharset(this.source, this.awa));
                this.dYk = inputStreamReader;
                reader = inputStreamReader;
            }
            return reader.read(cArr, i, i2);
        }

        @Override // java.io.Reader, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            this.closed = true;
            if (this.dYk != null) {
                this.dYk.close();
            } else {
                this.source.close();
            }
        }
    }
}
