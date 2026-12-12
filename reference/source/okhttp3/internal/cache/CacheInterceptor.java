package okhttp3.internal.cache;

import def.cdf;
import def.cdg;
import def.cdh;
import def.cds;
import def.cea;
import def.ceb;
import def.cec;
import java.io.IOException;
import java.util.concurrent.TimeUnit;
import okhttp3.Protocol;
import okhttp3.ab;
import okhttp3.ad;
import okhttp3.ae;
import okhttp3.internal.Internal;
import okhttp3.internal.Util;
import okhttp3.internal.cache.CacheStrategy;
import okhttp3.internal.http.HttpHeaders;
import okhttp3.internal.http.HttpMethod;
import okhttp3.internal.http.RealResponseBody;
import okhttp3.u;
import okhttp3.w;

/* loaded from: classes2.dex */
public final class CacheInterceptor implements w {
    final InternalCache cache;

    public CacheInterceptor(InternalCache internalCache) {
        this.cache = internalCache;
    }

    @Override // okhttp3.w
    public ad intercept(w.a aVar) throws IOException {
        ad adVar = this.cache != null ? this.cache.get(aVar.request()) : null;
        CacheStrategy cacheStrategy = new CacheStrategy.Factory(System.currentTimeMillis(), aVar.request(), adVar).get();
        ab abVar = cacheStrategy.networkRequest;
        ad adVar2 = cacheStrategy.cacheResponse;
        if (this.cache != null) {
            this.cache.trackResponse(cacheStrategy);
        }
        if (adVar != null && adVar2 == null) {
            Util.closeQuietly(adVar.aTK());
        }
        if (abVar == null && adVar2 == null) {
            return new ad.a().b(aVar.request()).a(Protocol.HTTP_1_1).sp(504).oS("Unsatisfiable Request (only-if-cached)").a(Util.EMPTY_RESPONSE).dy(-1L).dz(System.currentTimeMillis()).aTS();
        }
        if (abVar == null) {
            return adVar2.aTL().b(stripBody(adVar2)).aTS();
        }
        try {
            ad proceed = aVar.proceed(abVar);
            if (proceed == null && adVar != null) {
            }
            if (adVar2 != null) {
                if (proceed.code() == 304) {
                    ad aTS = adVar2.aTL().d(combine(adVar2.headers(), proceed.headers())).dy(proceed.aTQ()).dz(proceed.aTR()).b(stripBody(adVar2)).a(stripBody(proceed)).aTS();
                    proceed.aTK().close();
                    this.cache.trackConditionalCacheHit();
                    this.cache.update(adVar2, aTS);
                    return aTS;
                }
                Util.closeQuietly(adVar2.aTK());
            }
            ad aTS2 = proceed.aTL().b(stripBody(adVar2)).a(stripBody(proceed)).aTS();
            if (this.cache != null) {
                if (HttpHeaders.hasBody(aTS2) && CacheStrategy.isCacheable(aTS2, abVar)) {
                    return cacheWritingResponse(this.cache.put(aTS2), aTS2);
                }
                if (HttpMethod.invalidatesCache(abVar.method())) {
                    try {
                        this.cache.remove(abVar);
                    } catch (IOException unused) {
                    }
                }
            }
            return aTS2;
        } finally {
            if (adVar != null) {
                Util.closeQuietly(adVar.aTK());
            }
        }
    }

    private static ad stripBody(ad adVar) {
        return (adVar == null || adVar.aTK() == null) ? adVar : adVar.aTL().a((ae) null).aTS();
    }

    private ad cacheWritingResponse(final CacheRequest cacheRequest, ad adVar) throws IOException {
        cea body;
        if (cacheRequest == null || (body = cacheRequest.body()) == null) {
            return adVar;
        }
        final cdh source = adVar.aTK().source();
        final cdg f = cds.f(body);
        return adVar.aTL().a(new RealResponseBody(adVar.oO("Content-Type"), adVar.aTK().contentLength(), cds.e(new ceb() { // from class: okhttp3.internal.cache.CacheInterceptor.1
            boolean cacheRequestClosed;

            @Override // def.ceb
            public long read(cdf cdfVar, long j) throws IOException {
                try {
                    long read = source.read(cdfVar, j);
                    if (read == -1) {
                        if (!this.cacheRequestClosed) {
                            this.cacheRequestClosed = true;
                            f.close();
                        }
                        return -1L;
                    }
                    cdfVar.a(f.aTW(), cdfVar.size() - read, read);
                    f.aUr();
                    return read;
                } catch (IOException e) {
                    if (!this.cacheRequestClosed) {
                        this.cacheRequestClosed = true;
                        cacheRequest.abort();
                    }
                    throw e;
                }
            }

            @Override // def.ceb
            public cec timeout() {
                return source.timeout();
            }

            @Override // def.ceb, java.io.Closeable, java.lang.AutoCloseable
            public void close() throws IOException {
                if (!this.cacheRequestClosed && !Util.discard(this, 100, TimeUnit.MILLISECONDS)) {
                    this.cacheRequestClosed = true;
                    cacheRequest.abort();
                }
                source.close();
            }
        }))).aTS();
    }

    private static u combine(u uVar, u uVar2) {
        u.a aVar = new u.a();
        int size = uVar.size();
        for (int i = 0; i < size; i++) {
            String sh = uVar.sh(i);
            String sj = uVar.sj(i);
            if ((!"Warning".equalsIgnoreCase(sh) || !sj.startsWith("1")) && (isContentSpecificHeader(sh) || !isEndToEnd(sh) || uVar2.get(sh) == null)) {
                Internal.instance.addLenient(aVar, sh, sj);
            }
        }
        int size2 = uVar2.size();
        for (int i2 = 0; i2 < size2; i2++) {
            String sh2 = uVar2.sh(i2);
            if (!isContentSpecificHeader(sh2) && isEndToEnd(sh2)) {
                Internal.instance.addLenient(aVar, sh2, uVar2.sj(i2));
            }
        }
        return aVar.aSD();
    }

    static boolean isEndToEnd(String str) {
        return ("Connection".equalsIgnoreCase(str) || "Keep-Alive".equalsIgnoreCase(str) || "Proxy-Authenticate".equalsIgnoreCase(str) || "Proxy-Authorization".equalsIgnoreCase(str) || "TE".equalsIgnoreCase(str) || "Trailers".equalsIgnoreCase(str) || "Transfer-Encoding".equalsIgnoreCase(str) || "Upgrade".equalsIgnoreCase(str)) ? false : true;
    }

    static boolean isContentSpecificHeader(String str) {
        return "Content-Length".equalsIgnoreCase(str) || com.alibaba.sdk.android.oss.common.utils.HttpHeaders.CONTENT_ENCODING.equalsIgnoreCase(str) || "Content-Type".equalsIgnoreCase(str);
    }
}
