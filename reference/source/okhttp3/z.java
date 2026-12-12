package okhttp3;

import java.net.Proxy;
import java.net.ProxySelector;
import java.net.Socket;
import java.security.GeneralSecurityException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import java.util.Random;
import java.util.concurrent.TimeUnit;
import javax.annotation.Nullable;
import javax.net.SocketFactory;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.SSLContext;
import javax.net.ssl.SSLSocket;
import javax.net.ssl.SSLSocketFactory;
import javax.net.ssl.TrustManager;
import javax.net.ssl.X509TrustManager;
import okhttp3.ad;
import okhttp3.ag;
import okhttp3.e;
import okhttp3.internal.Internal;
import okhttp3.internal.Util;
import okhttp3.internal.cache.InternalCache;
import okhttp3.internal.connection.RealConnection;
import okhttp3.internal.connection.RouteDatabase;
import okhttp3.internal.connection.StreamAllocation;
import okhttp3.internal.platform.Platform;
import okhttp3.internal.tls.CertificateChainCleaner;
import okhttp3.internal.tls.OkHostnameVerifier;
import okhttp3.internal.ws.RealWebSocket;
import okhttp3.r;
import okhttp3.u;

/* compiled from: OkHttpClient.java */
/* loaded from: classes.dex */
public class z implements Cloneable, ag.a, e.a {
    static final List<Protocol> dXH = Util.immutableList(Protocol.HTTP_2, Protocol.HTTP_1_1);
    static final List<l> dXI = Util.immutableList(l.dWo, l.dWq);

    @Nullable
    final Proxy bxb;
    final int connectTimeout;
    final k connectionPool;
    final List<l> connectionSpecs;
    final n cookieJar;
    final q dSP;
    final SocketFactory dSQ;
    final b dSR;

    @Nullable
    final SSLSocketFactory dSS;
    final g dST;

    @Nullable
    final InternalCache dSY;

    @Nullable
    final CertificateChainCleaner dTN;
    final p dXJ;
    final List<w> dXK;
    final r.a dXL;

    @Nullable
    final c dXM;
    final b dXN;
    final boolean dXO;
    final boolean dXP;
    final boolean dXQ;
    final int dXR;
    final HostnameVerifier hostnameVerifier;
    final List<w> interceptors;
    final List<Protocol> protocols;
    final ProxySelector proxySelector;
    final int readTimeout;
    final int writeTimeout;

    static {
        Internal.instance = new Internal() { // from class: okhttp3.z.1
            @Override // okhttp3.internal.Internal
            public void addLenient(u.a aVar, String str) {
                aVar.oh(str);
            }

            @Override // okhttp3.internal.Internal
            public void addLenient(u.a aVar, String str, String str2) {
                aVar.aG(str, str2);
            }

            @Override // okhttp3.internal.Internal
            public void setCache(a aVar, InternalCache internalCache) {
                aVar.a(internalCache);
            }

            @Override // okhttp3.internal.Internal
            public boolean connectionBecameIdle(k kVar, RealConnection realConnection) {
                return kVar.b(realConnection);
            }

            @Override // okhttp3.internal.Internal
            public RealConnection get(k kVar, okhttp3.a aVar, StreamAllocation streamAllocation, af afVar) {
                return kVar.a(aVar, streamAllocation, afVar);
            }

            @Override // okhttp3.internal.Internal
            public boolean equalsNonHost(okhttp3.a aVar, okhttp3.a aVar2) {
                return aVar.a(aVar2);
            }

            @Override // okhttp3.internal.Internal
            public Socket deduplicate(k kVar, okhttp3.a aVar, StreamAllocation streamAllocation) {
                return kVar.a(aVar, streamAllocation);
            }

            @Override // okhttp3.internal.Internal
            public void put(k kVar, RealConnection realConnection) {
                kVar.a(realConnection);
            }

            @Override // okhttp3.internal.Internal
            public RouteDatabase routeDatabase(k kVar) {
                return kVar.routeDatabase;
            }

            @Override // okhttp3.internal.Internal
            public int code(ad.a aVar) {
                return aVar.code;
            }

            @Override // okhttp3.internal.Internal
            public void apply(l lVar, SSLSocket sSLSocket, boolean z) {
                lVar.a(sSLSocket, z);
            }

            @Override // okhttp3.internal.Internal
            public boolean isInvalidHttpUrlHost(IllegalArgumentException illegalArgumentException) {
                return illegalArgumentException.getMessage().startsWith("Invalid URL host");
            }

            @Override // okhttp3.internal.Internal
            public StreamAllocation streamAllocation(e eVar) {
                return ((aa) eVar).streamAllocation();
            }

            @Override // okhttp3.internal.Internal
            public e newWebSocketCall(z zVar, ab abVar) {
                return aa.a(zVar, abVar, true);
            }
        };
    }

    public z() {
        this(new a());
    }

    z(a aVar) {
        boolean z;
        this.dXJ = aVar.dXJ;
        this.bxb = aVar.bxb;
        this.protocols = aVar.protocols;
        this.connectionSpecs = aVar.connectionSpecs;
        this.interceptors = Util.immutableList(aVar.interceptors);
        this.dXK = Util.immutableList(aVar.dXK);
        this.dXL = aVar.dXL;
        this.proxySelector = aVar.proxySelector;
        this.cookieJar = aVar.cookieJar;
        this.dXM = aVar.dXM;
        this.dSY = aVar.dSY;
        this.dSQ = aVar.dSQ;
        Iterator<l> it = this.connectionSpecs.iterator();
        loop0: while (true) {
            while (it.hasNext()) {
                z = z || it.next().aRU();
            }
        }
        if (aVar.dSS != null || !z) {
            this.dSS = aVar.dSS;
            this.dTN = aVar.dTN;
        } else {
            X509TrustManager platformTrustManager = Util.platformTrustManager();
            this.dSS = a(platformTrustManager);
            this.dTN = CertificateChainCleaner.get(platformTrustManager);
        }
        if (this.dSS != null) {
            Platform.get().configureSslSocketFactory(this.dSS);
        }
        this.hostnameVerifier = aVar.hostnameVerifier;
        this.dST = aVar.dST.a(this.dTN);
        this.dSR = aVar.dSR;
        this.dXN = aVar.dXN;
        this.connectionPool = aVar.connectionPool;
        this.dSP = aVar.dSP;
        this.dXO = aVar.dXO;
        this.dXP = aVar.dXP;
        this.dXQ = aVar.dXQ;
        this.connectTimeout = aVar.connectTimeout;
        this.readTimeout = aVar.readTimeout;
        this.writeTimeout = aVar.writeTimeout;
        this.dXR = aVar.dXR;
        if (this.interceptors.contains(null)) {
            throw new IllegalStateException("Null interceptor: " + this.interceptors);
        }
        if (this.dXK.contains(null)) {
            throw new IllegalStateException("Null network interceptor: " + this.dXK);
        }
    }

    private static SSLSocketFactory a(X509TrustManager x509TrustManager) {
        try {
            SSLContext sSLContext = Platform.get().getSSLContext();
            sSLContext.init(null, new TrustManager[]{x509TrustManager}, null);
            return sSLContext.getSocketFactory();
        } catch (GeneralSecurityException e) {
            throw Util.assertionError("No System TLS", e);
        }
    }

    public int connectTimeoutMillis() {
        return this.connectTimeout;
    }

    public int readTimeoutMillis() {
        return this.readTimeout;
    }

    public int writeTimeoutMillis() {
        return this.writeTimeout;
    }

    public int aTj() {
        return this.dXR;
    }

    public Proxy aRm() {
        return this.bxb;
    }

    public ProxySelector aRl() {
        return this.proxySelector;
    }

    public n aTk() {
        return this.cookieJar;
    }

    @Nullable
    public c aTl() {
        return this.dXM;
    }

    InternalCache aTm() {
        return this.dXM != null ? this.dXM.dSY : this.dSY;
    }

    public q aRg() {
        return this.dSP;
    }

    public SocketFactory aRh() {
        return this.dSQ;
    }

    public SSLSocketFactory aRn() {
        return this.dSS;
    }

    public HostnameVerifier aRo() {
        return this.hostnameVerifier;
    }

    public g aRp() {
        return this.dST;
    }

    public b aTn() {
        return this.dXN;
    }

    public b aRi() {
        return this.dSR;
    }

    public k aTo() {
        return this.connectionPool;
    }

    public boolean aTp() {
        return this.dXO;
    }

    public boolean aTq() {
        return this.dXP;
    }

    public boolean aTr() {
        return this.dXQ;
    }

    public p aTs() {
        return this.dXJ;
    }

    public List<Protocol> aRj() {
        return this.protocols;
    }

    public List<l> aRk() {
        return this.connectionSpecs;
    }

    public List<w> aTt() {
        return this.interceptors;
    }

    public List<w> aTu() {
        return this.dXK;
    }

    public r.a aTv() {
        return this.dXL;
    }

    @Override // okhttp3.e.a
    public e a(ab abVar) {
        return aa.a(this, abVar, false);
    }

    @Override // okhttp3.ag.a
    public ag a(ab abVar, ah ahVar) {
        RealWebSocket realWebSocket = new RealWebSocket(abVar, ahVar, new Random(), this.dXR);
        realWebSocket.connect(this);
        return realWebSocket;
    }

    public a aTw() {
        return new a(this);
    }

    /* compiled from: OkHttpClient.java */
    public static final class a {

        @Nullable
        Proxy bxb;
        int connectTimeout;
        k connectionPool;
        List<l> connectionSpecs;
        n cookieJar;
        q dSP;
        SocketFactory dSQ;
        b dSR;

        @Nullable
        SSLSocketFactory dSS;
        g dST;

        @Nullable
        InternalCache dSY;

        @Nullable
        CertificateChainCleaner dTN;
        p dXJ;
        final List<w> dXK;
        r.a dXL;

        @Nullable
        c dXM;
        b dXN;
        boolean dXO;
        boolean dXP;
        boolean dXQ;
        int dXR;
        HostnameVerifier hostnameVerifier;
        final List<w> interceptors;
        List<Protocol> protocols;
        ProxySelector proxySelector;
        int readTimeout;
        int writeTimeout;

        public a() {
            this.interceptors = new ArrayList();
            this.dXK = new ArrayList();
            this.dXJ = new p();
            this.protocols = z.dXH;
            this.connectionSpecs = z.dXI;
            this.dXL = r.a(r.dWN);
            this.proxySelector = ProxySelector.getDefault();
            this.cookieJar = n.dWF;
            this.dSQ = SocketFactory.getDefault();
            this.hostnameVerifier = OkHostnameVerifier.INSTANCE;
            this.dST = g.dTL;
            this.dSR = b.dSU;
            this.dXN = b.dSU;
            this.connectionPool = new k();
            this.dSP = q.dWM;
            this.dXO = true;
            this.dXP = true;
            this.dXQ = true;
            this.connectTimeout = 10000;
            this.readTimeout = 10000;
            this.writeTimeout = 10000;
            this.dXR = 0;
        }

        a(z zVar) {
            this.interceptors = new ArrayList();
            this.dXK = new ArrayList();
            this.dXJ = zVar.dXJ;
            this.bxb = zVar.bxb;
            this.protocols = zVar.protocols;
            this.connectionSpecs = zVar.connectionSpecs;
            this.interceptors.addAll(zVar.interceptors);
            this.dXK.addAll(zVar.dXK);
            this.dXL = zVar.dXL;
            this.proxySelector = zVar.proxySelector;
            this.cookieJar = zVar.cookieJar;
            this.dSY = zVar.dSY;
            this.dXM = zVar.dXM;
            this.dSQ = zVar.dSQ;
            this.dSS = zVar.dSS;
            this.dTN = zVar.dTN;
            this.hostnameVerifier = zVar.hostnameVerifier;
            this.dST = zVar.dST;
            this.dSR = zVar.dSR;
            this.dXN = zVar.dXN;
            this.connectionPool = zVar.connectionPool;
            this.dSP = zVar.dSP;
            this.dXO = zVar.dXO;
            this.dXP = zVar.dXP;
            this.dXQ = zVar.dXQ;
            this.connectTimeout = zVar.connectTimeout;
            this.readTimeout = zVar.readTimeout;
            this.writeTimeout = zVar.writeTimeout;
            this.dXR = zVar.dXR;
        }

        public a a(long j, TimeUnit timeUnit) {
            this.connectTimeout = Util.checkDuration(com.alipay.sdk.data.a.i, j, timeUnit);
            return this;
        }

        public a b(long j, TimeUnit timeUnit) {
            this.readTimeout = Util.checkDuration(com.alipay.sdk.data.a.i, j, timeUnit);
            return this;
        }

        public a c(long j, TimeUnit timeUnit) {
            this.writeTimeout = Util.checkDuration(com.alipay.sdk.data.a.i, j, timeUnit);
            return this;
        }

        public a d(long j, TimeUnit timeUnit) {
            this.dXR = Util.checkDuration(com.umeng.commonsdk.proguard.g.az, j, timeUnit);
            return this;
        }

        public a c(@Nullable Proxy proxy) {
            this.bxb = proxy;
            return this;
        }

        public a a(ProxySelector proxySelector) {
            this.proxySelector = proxySelector;
            return this;
        }

        public a a(n nVar) {
            if (nVar == null) {
                throw new NullPointerException("cookieJar == null");
            }
            this.cookieJar = nVar;
            return this;
        }

        void a(@Nullable InternalCache internalCache) {
            this.dSY = internalCache;
            this.dXM = null;
        }

        public a a(@Nullable c cVar) {
            this.dXM = cVar;
            this.dSY = null;
            return this;
        }

        public a a(q qVar) {
            if (qVar == null) {
                throw new NullPointerException("dns == null");
            }
            this.dSP = qVar;
            return this;
        }

        public a a(SocketFactory socketFactory) {
            if (socketFactory == null) {
                throw new NullPointerException("socketFactory == null");
            }
            this.dSQ = socketFactory;
            return this;
        }

        public a a(SSLSocketFactory sSLSocketFactory) {
            if (sSLSocketFactory == null) {
                throw new NullPointerException("sslSocketFactory == null");
            }
            this.dSS = sSLSocketFactory;
            this.dTN = Platform.get().buildCertificateChainCleaner(sSLSocketFactory);
            return this;
        }

        public a a(SSLSocketFactory sSLSocketFactory, X509TrustManager x509TrustManager) {
            if (sSLSocketFactory == null) {
                throw new NullPointerException("sslSocketFactory == null");
            }
            if (x509TrustManager == null) {
                throw new NullPointerException("trustManager == null");
            }
            this.dSS = sSLSocketFactory;
            this.dTN = CertificateChainCleaner.get(x509TrustManager);
            return this;
        }

        public a a(HostnameVerifier hostnameVerifier) {
            if (hostnameVerifier == null) {
                throw new NullPointerException("hostnameVerifier == null");
            }
            this.hostnameVerifier = hostnameVerifier;
            return this;
        }

        public a a(g gVar) {
            if (gVar == null) {
                throw new NullPointerException("certificatePinner == null");
            }
            this.dST = gVar;
            return this;
        }

        public a a(b bVar) {
            if (bVar == null) {
                throw new NullPointerException("authenticator == null");
            }
            this.dXN = bVar;
            return this;
        }

        public a b(b bVar) {
            if (bVar == null) {
                throw new NullPointerException("proxyAuthenticator == null");
            }
            this.dSR = bVar;
            return this;
        }

        public a a(k kVar) {
            if (kVar == null) {
                throw new NullPointerException("connectionPool == null");
            }
            this.connectionPool = kVar;
            return this;
        }

        public a gG(boolean z) {
            this.dXO = z;
            return this;
        }

        public a gH(boolean z) {
            this.dXP = z;
            return this;
        }

        public a gI(boolean z) {
            this.dXQ = z;
            return this;
        }

        public a a(p pVar) {
            if (pVar == null) {
                throw new IllegalArgumentException("dispatcher == null");
            }
            this.dXJ = pVar;
            return this;
        }

        public a ch(List<Protocol> list) {
            ArrayList arrayList = new ArrayList(list);
            if (!arrayList.contains(Protocol.H2_PRIOR_KNOWLEDGE) && !arrayList.contains(Protocol.HTTP_1_1)) {
                throw new IllegalArgumentException("protocols must contain h2_prior_knowledge or http/1.1: " + arrayList);
            }
            if (arrayList.contains(Protocol.H2_PRIOR_KNOWLEDGE) && arrayList.size() > 1) {
                throw new IllegalArgumentException("protocols containing h2_prior_knowledge cannot use other protocols: " + arrayList);
            }
            if (arrayList.contains(Protocol.HTTP_1_0)) {
                throw new IllegalArgumentException("protocols must not contain http/1.0: " + arrayList);
            }
            if (arrayList.contains(null)) {
                throw new IllegalArgumentException("protocols must not contain null");
            }
            arrayList.remove(Protocol.SPDY_3);
            this.protocols = Collections.unmodifiableList(arrayList);
            return this;
        }

        public a ci(List<l> list) {
            this.connectionSpecs = Util.immutableList(list);
            return this;
        }

        public List<w> aTt() {
            return this.interceptors;
        }

        public a a(w wVar) {
            if (wVar == null) {
                throw new IllegalArgumentException("interceptor == null");
            }
            this.interceptors.add(wVar);
            return this;
        }

        public List<w> aTu() {
            return this.dXK;
        }

        public a b(w wVar) {
            if (wVar == null) {
                throw new IllegalArgumentException("interceptor == null");
            }
            this.dXK.add(wVar);
            return this;
        }

        public a b(r rVar) {
            if (rVar == null) {
                throw new NullPointerException("eventListener == null");
            }
            this.dXL = r.a(rVar);
            return this;
        }

        public a a(r.a aVar) {
            if (aVar == null) {
                throw new NullPointerException("eventListenerFactory == null");
            }
            this.dXL = aVar;
            return this;
        }

        public z aTx() {
            return new z(this);
        }
    }
}
