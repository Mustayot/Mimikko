package okhttp3;

import com.tencent.bugly.beta.tinker.TinkerReport;
import def.cdf;
import def.cdh;
import java.io.Closeable;
import java.io.IOException;
import java.util.Collections;
import java.util.List;
import javax.annotation.Nullable;
import okhttp3.internal.http.HttpHeaders;
import okhttp3.u;

/* compiled from: Response.java */
/* loaded from: classes.dex */
public final class ad implements Closeable {

    @Nullable
    final ad cacheResponse;
    final int code;
    private volatile d dXX;

    @Nullable
    final ae dYd;

    @Nullable
    final ad dYe;

    @Nullable
    final ad dYf;
    final long dYg;
    final long dYh;

    @Nullable
    final t handshake;
    final u headers;
    final String message;
    final Protocol protocol;
    final ab request;

    ad(a aVar) {
        this.request = aVar.request;
        this.protocol = aVar.protocol;
        this.code = aVar.code;
        this.message = aVar.message;
        this.handshake = aVar.handshake;
        this.headers = aVar.dXY.aSD();
        this.dYd = aVar.dYd;
        this.dYe = aVar.dYe;
        this.cacheResponse = aVar.cacheResponse;
        this.dYf = aVar.dYf;
        this.dYg = aVar.dYg;
        this.dYh = aVar.dYh;
    }

    public ab request() {
        return this.request;
    }

    public Protocol protocol() {
        return this.protocol;
    }

    public int code() {
        return this.code;
    }

    public boolean isSuccessful() {
        return this.code >= 200 && this.code < 300;
    }

    public String message() {
        return this.message;
    }

    public t handshake() {
        return this.handshake;
    }

    public List<String> oP(String str) {
        return this.headers.og(str);
    }

    @Nullable
    public String oO(String str) {
        return aR(str, null);
    }

    @Nullable
    public String aR(String str, @Nullable String str2) {
        String str3 = this.headers.get(str);
        return str3 != null ? str3 : str2;
    }

    public u headers() {
        return this.headers;
    }

    public ae dx(long j) throws IOException {
        cdh source = this.dYd.source();
        source.dB(j);
        cdf clone = source.aTW().clone();
        if (clone.size() > j) {
            cdf cdfVar = new cdf();
            cdfVar.write(clone, j);
            clone.clear();
            clone = cdfVar;
        }
        return ae.create(this.dYd.contentType(), clone.size(), clone);
    }

    @Nullable
    public ae aTK() {
        return this.dYd;
    }

    public a aTL() {
        return new a(this);
    }

    public boolean isRedirect() {
        switch (this.code) {
            case 300:
            case TinkerReport.KEY_LOADED_MISMATCH_LIB /* 301 */:
            case TinkerReport.KEY_LOADED_MISMATCH_RESOURCE /* 302 */:
            case TinkerReport.KEY_LOADED_MISSING_DEX /* 303 */:
            case 307:
            case 308:
                return true;
            case 304:
            case TinkerReport.KEY_LOADED_MISSING_PATCH_FILE /* 305 */:
            case TinkerReport.KEY_LOADED_MISSING_PATCH_INFO /* 306 */:
            default:
                return false;
        }
    }

    @Nullable
    public ad aTM() {
        return this.dYe;
    }

    @Nullable
    public ad aTN() {
        return this.cacheResponse;
    }

    @Nullable
    public ad aTO() {
        return this.dYf;
    }

    public List<h> aTP() {
        String str;
        if (this.code == 401) {
            str = "WWW-Authenticate";
        } else {
            if (this.code != 407) {
                return Collections.emptyList();
            }
            str = "Proxy-Authenticate";
        }
        return HttpHeaders.parseChallenges(headers(), str);
    }

    public d aTG() {
        d dVar = this.dXX;
        if (dVar != null) {
            return dVar;
        }
        d a2 = d.a(this.headers);
        this.dXX = a2;
        return a2;
    }

    public long aTQ() {
        return this.dYg;
    }

    public long aTR() {
        return this.dYh;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() {
        if (this.dYd == null) {
            throw new IllegalStateException("response is not eligible for a body and must not be closed");
        }
        this.dYd.close();
    }

    public String toString() {
        return "Response{protocol=" + this.protocol + ", code=" + this.code + ", message=" + this.message + ", url=" + this.request.aRf() + '}';
    }

    /* compiled from: Response.java */
    public static class a {
        ad cacheResponse;
        int code;
        u.a dXY;
        ae dYd;
        ad dYe;
        ad dYf;
        long dYg;
        long dYh;

        @Nullable
        t handshake;
        String message;
        Protocol protocol;
        ab request;

        public a() {
            this.code = -1;
            this.dXY = new u.a();
        }

        a(ad adVar) {
            this.code = -1;
            this.request = adVar.request;
            this.protocol = adVar.protocol;
            this.code = adVar.code;
            this.message = adVar.message;
            this.handshake = adVar.handshake;
            this.dXY = adVar.headers.aSB();
            this.dYd = adVar.dYd;
            this.dYe = adVar.dYe;
            this.cacheResponse = adVar.cacheResponse;
            this.dYf = adVar.dYf;
            this.dYg = adVar.dYg;
            this.dYh = adVar.dYh;
        }

        public a b(ab abVar) {
            this.request = abVar;
            return this;
        }

        public a a(Protocol protocol) {
            this.protocol = protocol;
            return this;
        }

        public a sp(int i) {
            this.code = i;
            return this;
        }

        public a oS(String str) {
            this.message = str;
            return this;
        }

        public a a(@Nullable t tVar) {
            this.handshake = tVar;
            return this;
        }

        public a aS(String str, String str2) {
            this.dXY.aH(str, str2);
            return this;
        }

        public a aT(String str, String str2) {
            this.dXY.aF(str, str2);
            return this;
        }

        public a oT(String str) {
            this.dXY.oj(str);
            return this;
        }

        public a d(u uVar) {
            this.dXY = uVar.aSB();
            return this;
        }

        public a a(@Nullable ae aeVar) {
            this.dYd = aeVar;
            return this;
        }

        public a a(@Nullable ad adVar) {
            if (adVar != null) {
                a("networkResponse", adVar);
            }
            this.dYe = adVar;
            return this;
        }

        public a b(@Nullable ad adVar) {
            if (adVar != null) {
                a("cacheResponse", adVar);
            }
            this.cacheResponse = adVar;
            return this;
        }

        private void a(String str, ad adVar) {
            if (adVar.dYd != null) {
                throw new IllegalArgumentException(str + ".body != null");
            }
            if (adVar.dYe != null) {
                throw new IllegalArgumentException(str + ".networkResponse != null");
            }
            if (adVar.cacheResponse != null) {
                throw new IllegalArgumentException(str + ".cacheResponse != null");
            }
            if (adVar.dYf == null) {
                return;
            }
            throw new IllegalArgumentException(str + ".priorResponse != null");
        }

        public a c(@Nullable ad adVar) {
            if (adVar != null) {
                d(adVar);
            }
            this.dYf = adVar;
            return this;
        }

        private void d(ad adVar) {
            if (adVar.dYd != null) {
                throw new IllegalArgumentException("priorResponse.body != null");
            }
        }

        public a dy(long j) {
            this.dYg = j;
            return this;
        }

        public a dz(long j) {
            this.dYh = j;
            return this;
        }

        public ad aTS() {
            if (this.request == null) {
                throw new IllegalStateException("request == null");
            }
            if (this.protocol == null) {
                throw new IllegalStateException("protocol == null");
            }
            if (this.code < 0) {
                throw new IllegalStateException("code < 0: " + this.code);
            }
            if (this.message == null) {
                throw new IllegalStateException("message == null");
            }
            return new ad(this);
        }
    }
}
