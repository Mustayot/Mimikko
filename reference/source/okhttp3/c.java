package okhttp3;

import def.cdf;
import def.cdg;
import def.cdh;
import def.cdi;
import def.cdk;
import def.cdl;
import def.cds;
import def.cea;
import def.ceb;
import java.io.Closeable;
import java.io.File;
import java.io.Flushable;
import java.io.IOException;
import java.security.cert.Certificate;
import java.security.cert.CertificateEncodingException;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import javax.annotation.Nullable;
import okhttp3.ab;
import okhttp3.ad;
import okhttp3.internal.Util;
import okhttp3.internal.cache.CacheRequest;
import okhttp3.internal.cache.CacheStrategy;
import okhttp3.internal.cache.DiskLruCache;
import okhttp3.internal.cache.InternalCache;
import okhttp3.internal.http.HttpHeaders;
import okhttp3.internal.http.HttpMethod;
import okhttp3.internal.http.StatusLine;
import okhttp3.internal.io.FileSystem;
import okhttp3.internal.platform.Platform;
import okhttp3.u;

/* compiled from: Cache.java */
/* loaded from: classes.dex */
public final class c implements Closeable, Flushable {
    private static final int XC = 201105;
    private static final int dSV = 0;
    private static final int dSW = 1;
    private static final int dSX = 2;
    final InternalCache dSY;
    final DiskLruCache dSZ;
    int dTa;
    int dTb;
    private int dTc;
    private int dTd;
    private int hitCount;

    public c(File file, long j) {
        this(file, j, FileSystem.SYSTEM);
    }

    c(File file, long j, FileSystem fileSystem) {
        this.dSY = new InternalCache() { // from class: okhttp3.c.1
            @Override // okhttp3.internal.cache.InternalCache
            public ad get(ab abVar) throws IOException {
                return c.this.get(abVar);
            }

            @Override // okhttp3.internal.cache.InternalCache
            public CacheRequest put(ad adVar) throws IOException {
                return c.this.put(adVar);
            }

            @Override // okhttp3.internal.cache.InternalCache
            public void remove(ab abVar) throws IOException {
                c.this.remove(abVar);
            }

            @Override // okhttp3.internal.cache.InternalCache
            public void update(ad adVar, ad adVar2) {
                c.this.update(adVar, adVar2);
            }

            @Override // okhttp3.internal.cache.InternalCache
            public void trackConditionalCacheHit() {
                c.this.trackConditionalCacheHit();
            }

            @Override // okhttp3.internal.cache.InternalCache
            public void trackResponse(CacheStrategy cacheStrategy) {
                c.this.trackResponse(cacheStrategy);
            }
        };
        this.dSZ = DiskLruCache.create(fileSystem, file, XC, 2, j);
    }

    public static String a(v vVar) {
        return cdi.encodeUtf8(vVar.toString()).md5().hex();
    }

    @Nullable
    ad get(ab abVar) {
        try {
            DiskLruCache.Snapshot snapshot = this.dSZ.get(a(abVar.aRf()));
            if (snapshot == null) {
                return null;
            }
            try {
                C0159c c0159c = new C0159c(snapshot.getSource(0));
                ad a2 = c0159c.a(snapshot);
                if (c0159c.a(abVar, a2)) {
                    return a2;
                }
                Util.closeQuietly(a2.aTK());
                return null;
            } catch (IOException unused) {
                Util.closeQuietly(snapshot);
                return null;
            }
        } catch (IOException unused2) {
            return null;
        }
    }

    @Nullable
    CacheRequest put(ad adVar) {
        DiskLruCache.Editor editor;
        String method = adVar.request().method();
        if (HttpMethod.invalidatesCache(adVar.request().method())) {
            try {
                remove(adVar.request());
            } catch (IOException unused) {
            }
            return null;
        }
        if (!method.equals("GET") || HttpHeaders.hasVaryAll(adVar)) {
            return null;
        }
        C0159c c0159c = new C0159c(adVar);
        try {
            editor = this.dSZ.edit(a(adVar.request().aRf()));
            if (editor == null) {
                return null;
            }
            try {
                c0159c.b(editor);
                return new a(editor);
            } catch (IOException unused2) {
                a(editor);
                return null;
            }
        } catch (IOException unused3) {
            editor = null;
        }
    }

    void remove(ab abVar) throws IOException {
        this.dSZ.remove(a(abVar.aRf()));
    }

    void update(ad adVar, ad adVar2) {
        DiskLruCache.Editor editor;
        C0159c c0159c = new C0159c(adVar2);
        try {
            editor = ((b) adVar.aTK()).dTn.edit();
            if (editor != null) {
                try {
                    c0159c.b(editor);
                    editor.commit();
                } catch (IOException unused) {
                    a(editor);
                }
            }
        } catch (IOException unused2) {
            editor = null;
        }
    }

    private void a(@Nullable DiskLruCache.Editor editor) {
        if (editor != null) {
            try {
                editor.abort();
            } catch (IOException unused) {
            }
        }
    }

    public void initialize() throws IOException {
        this.dSZ.initialize();
    }

    public void delete() throws IOException {
        this.dSZ.delete();
    }

    public void evictAll() throws IOException {
        this.dSZ.evictAll();
    }

    public Iterator<String> aRq() throws IOException {
        return new Iterator<String>() { // from class: okhttp3.c.2

            @Nullable
            String dTf;
            boolean dTg;
            final Iterator<DiskLruCache.Snapshot> delegate;

            {
                this.delegate = c.this.dSZ.snapshots();
            }

            @Override // java.util.Iterator
            public boolean hasNext() {
                if (this.dTf != null) {
                    return true;
                }
                this.dTg = false;
                while (this.delegate.hasNext()) {
                    DiskLruCache.Snapshot next = this.delegate.next();
                    try {
                        this.dTf = cds.e(next.getSource(0)).aUk();
                        return true;
                    } catch (IOException unused) {
                    } finally {
                        next.close();
                    }
                }
                return false;
            }

            @Override // java.util.Iterator
            public String next() {
                if (!hasNext()) {
                    throw new NoSuchElementException();
                }
                String str = this.dTf;
                this.dTf = null;
                this.dTg = true;
                return str;
            }

            @Override // java.util.Iterator
            public void remove() {
                if (!this.dTg) {
                    throw new IllegalStateException("remove() before next()");
                }
                this.delegate.remove();
            }
        };
    }

    public synchronized int aRr() {
        return this.dTb;
    }

    public synchronized int aRs() {
        return this.dTa;
    }

    public long size() throws IOException {
        return this.dSZ.size();
    }

    public long maxSize() {
        return this.dSZ.getMaxSize();
    }

    @Override // java.io.Flushable
    public void flush() throws IOException {
        this.dSZ.flush();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        this.dSZ.close();
    }

    public File directory() {
        return this.dSZ.getDirectory();
    }

    public boolean isClosed() {
        return this.dSZ.isClosed();
    }

    synchronized void trackResponse(CacheStrategy cacheStrategy) {
        this.dTd++;
        if (cacheStrategy.networkRequest != null) {
            this.dTc++;
        } else if (cacheStrategy.cacheResponse != null) {
            this.hitCount++;
        }
    }

    synchronized void trackConditionalCacheHit() {
        this.hitCount++;
    }

    public synchronized int aRt() {
        return this.dTc;
    }

    public synchronized int hitCount() {
        return this.hitCount;
    }

    public synchronized int aRu() {
        return this.dTd;
    }

    /* compiled from: Cache.java */
    /* loaded from: classes2.dex */
    private final class a implements CacheRequest {
        private final DiskLruCache.Editor dTh;
        private cea dTi;
        private cea dTj;
        boolean done;

        a(final DiskLruCache.Editor editor) {
            this.dTh = editor;
            this.dTi = editor.newSink(1);
            this.dTj = new cdk(this.dTi) { // from class: okhttp3.c.a.1
                @Override // def.cdk, def.cea, java.io.Closeable, java.lang.AutoCloseable
                public void close() throws IOException {
                    synchronized (c.this) {
                        if (a.this.done) {
                            return;
                        }
                        a.this.done = true;
                        c.this.dTa++;
                        super.close();
                        editor.commit();
                    }
                }
            };
        }

        @Override // okhttp3.internal.cache.CacheRequest
        public void abort() {
            synchronized (c.this) {
                if (this.done) {
                    return;
                }
                this.done = true;
                c.this.dTb++;
                Util.closeQuietly(this.dTi);
                try {
                    this.dTh.abort();
                } catch (IOException unused) {
                }
            }
        }

        @Override // okhttp3.internal.cache.CacheRequest
        public cea body() {
            return this.dTj;
        }
    }

    /* compiled from: Cache.java */
    /* renamed from: okhttp3.c$c, reason: collision with other inner class name */
    private static final class C0159c {
        private static final String dTs = Platform.get().getPrefix() + "-Sent-Millis";
        private static final String dTt = Platform.get().getPrefix() + "-Received-Millis";
        private final int code;
        private final u dTu;
        private final String dTv;
        private final u dTw;

        @Nullable
        private final t handshake;
        private final String message;
        private final Protocol protocol;
        private final long receivedResponseMillis;
        private final long sentRequestMillis;
        private final String url;

        C0159c(ceb cebVar) throws IOException {
            TlsVersion tlsVersion;
            try {
                cdh e = cds.e(cebVar);
                this.url = e.aUk();
                this.dTv = e.aUk();
                u.a aVar = new u.a();
                int a = c.a(e);
                for (int i = 0; i < a; i++) {
                    aVar.oh(e.aUk());
                }
                this.dTu = aVar.aSD();
                StatusLine parse = StatusLine.parse(e.aUk());
                this.protocol = parse.protocol;
                this.code = parse.code;
                this.message = parse.message;
                u.a aVar2 = new u.a();
                int a2 = c.a(e);
                for (int i2 = 0; i2 < a2; i2++) {
                    aVar2.oh(e.aUk());
                }
                String str = aVar2.get(dTs);
                String str2 = aVar2.get(dTt);
                aVar2.oj(dTs);
                aVar2.oj(dTt);
                this.sentRequestMillis = str != null ? Long.parseLong(str) : 0L;
                this.receivedResponseMillis = str2 != null ? Long.parseLong(str2) : 0L;
                this.dTw = aVar2.aSD();
                if (aRv()) {
                    String aUk = e.aUk();
                    if (aUk.length() > 0) {
                        throw new IOException("expected \"\" but was \"" + aUk + "\"");
                    }
                    i nW = i.nW(e.aUk());
                    List<Certificate> b = b(e);
                    List<Certificate> b2 = b(e);
                    if (!e.aUa()) {
                        tlsVersion = TlsVersion.forJavaName(e.aUk());
                    } else {
                        tlsVersion = TlsVersion.SSL_3_0;
                    }
                    this.handshake = t.a(tlsVersion, nW, b, b2);
                } else {
                    this.handshake = null;
                }
            } finally {
                cebVar.close();
            }
        }

        C0159c(ad adVar) {
            this.url = adVar.request().aRf().toString();
            this.dTu = HttpHeaders.varyHeaders(adVar);
            this.dTv = adVar.request().method();
            this.protocol = adVar.protocol();
            this.code = adVar.code();
            this.message = adVar.message();
            this.dTw = adVar.headers();
            this.handshake = adVar.handshake();
            this.sentRequestMillis = adVar.aTQ();
            this.receivedResponseMillis = adVar.aTR();
        }

        public void b(DiskLruCache.Editor editor) throws IOException {
            cdg f = cds.f(editor.newSink(0));
            f.oW(this.url).sC(10);
            f.oW(this.dTv).sC(10);
            f.dO(this.dTu.size()).sC(10);
            int size = this.dTu.size();
            for (int i = 0; i < size; i++) {
                f.oW(this.dTu.sh(i)).oW(": ").oW(this.dTu.sj(i)).sC(10);
            }
            f.oW(new StatusLine(this.protocol, this.code, this.message).toString()).sC(10);
            f.dO(this.dTw.size() + 2).sC(10);
            int size2 = this.dTw.size();
            for (int i2 = 0; i2 < size2; i2++) {
                f.oW(this.dTw.sh(i2)).oW(": ").oW(this.dTw.sj(i2)).sC(10);
            }
            f.oW(dTs).oW(": ").dO(this.sentRequestMillis).sC(10);
            f.oW(dTt).oW(": ").dO(this.receivedResponseMillis).sC(10);
            if (aRv()) {
                f.sC(10);
                f.oW(this.handshake.aSu().javaName()).sC(10);
                a(f, this.handshake.aSv());
                a(f, this.handshake.aSx());
                f.oW(this.handshake.aSt().javaName()).sC(10);
            }
            f.close();
        }

        private boolean aRv() {
            return this.url.startsWith("https://");
        }

        private List<Certificate> b(cdh cdhVar) throws IOException {
            int a = c.a(cdhVar);
            if (a == -1) {
                return Collections.emptyList();
            }
            try {
                CertificateFactory certificateFactory = CertificateFactory.getInstance("X.509");
                ArrayList arrayList = new ArrayList(a);
                for (int i = 0; i < a; i++) {
                    String aUk = cdhVar.aUk();
                    cdf cdfVar = new cdf();
                    cdfVar.d(cdi.decodeBase64(aUk));
                    arrayList.add(certificateFactory.generateCertificate(cdfVar.aUb()));
                }
                return arrayList;
            } catch (CertificateException e) {
                throw new IOException(e.getMessage());
            }
        }

        private void a(cdg cdgVar, List<Certificate> list) throws IOException {
            try {
                cdgVar.dO(list.size()).sC(10);
                int size = list.size();
                for (int i = 0; i < size; i++) {
                    cdgVar.oW(cdi.of(list.get(i).getEncoded()).base64()).sC(10);
                }
            } catch (CertificateEncodingException e) {
                throw new IOException(e.getMessage());
            }
        }

        public boolean a(ab abVar, ad adVar) {
            return this.url.equals(abVar.aRf().toString()) && this.dTv.equals(abVar.method()) && HttpHeaders.varyMatches(adVar, this.dTu, abVar);
        }

        public ad a(DiskLruCache.Snapshot snapshot) {
            String str = this.dTw.get("Content-Type");
            String str2 = this.dTw.get("Content-Length");
            return new ad.a().b(new ab.a().oQ(this.url).a(this.dTv, null).c(this.dTu).build()).a(this.protocol).sp(this.code).oS(this.message).d(this.dTw).a(new b(snapshot, str, str2)).a(this.handshake).dy(this.sentRequestMillis).dz(this.receivedResponseMillis).aTS();
        }
    }

    static int a(cdh cdhVar) throws IOException {
        try {
            long aUg = cdhVar.aUg();
            String aUk = cdhVar.aUk();
            if (aUg >= 0 && aUg <= 2147483647L && aUk.isEmpty()) {
                return (int) aUg;
            }
            throw new IOException("expected an int but was \"" + aUg + aUk + "\"");
        } catch (NumberFormatException e) {
            throw new IOException(e.getMessage());
        }
    }

    /* compiled from: Cache.java */
    private static class b extends ae {

        @Nullable
        private final String contentType;
        final DiskLruCache.Snapshot dTn;
        private final cdh dTo;

        @Nullable
        private final String dTp;

        b(final DiskLruCache.Snapshot snapshot, String str, String str2) {
            this.dTn = snapshot;
            this.contentType = str;
            this.dTp = str2;
            this.dTo = cds.e(new cdl(snapshot.getSource(1)) { // from class: okhttp3.c.b.1
                @Override // def.cdl, def.ceb, java.io.Closeable, java.lang.AutoCloseable
                public void close() throws IOException {
                    snapshot.close();
                    super.close();
                }
            });
        }

        @Override // okhttp3.ae
        public x contentType() {
            if (this.contentType != null) {
                return x.oN(this.contentType);
            }
            return null;
        }

        @Override // okhttp3.ae
        public long contentLength() {
            try {
                if (this.dTp != null) {
                    return Long.parseLong(this.dTp);
                }
                return -1L;
            } catch (NumberFormatException unused) {
                return -1L;
            }
        }

        @Override // okhttp3.ae
        public cdh source() {
            return this.dTo;
        }
    }
}
