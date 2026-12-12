package okhttp3.internal.connection;

import def.bzw;
import def.cdg;
import def.cdh;
import def.cds;
import def.ceb;
import io.reactivex.annotations.SchedulerSupport;
import java.io.IOException;
import java.lang.ref.Reference;
import java.net.ConnectException;
import java.net.ProtocolException;
import java.net.Proxy;
import java.net.Socket;
import java.net.SocketException;
import java.net.SocketTimeoutException;
import java.net.UnknownServiceException;
import java.security.cert.Certificate;
import java.security.cert.X509Certificate;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.TimeUnit;
import javax.annotation.Nullable;
import javax.net.ssl.SSLPeerUnverifiedException;
import javax.net.ssl.SSLSession;
import javax.net.ssl.SSLSocket;
import okhttp3.Protocol;
import okhttp3.a;
import okhttp3.ab;
import okhttp3.ad;
import okhttp3.af;
import okhttp3.e;
import okhttp3.g;
import okhttp3.internal.Internal;
import okhttp3.internal.Util;
import okhttp3.internal.Version;
import okhttp3.internal.http.HttpCodec;
import okhttp3.internal.http.HttpHeaders;
import okhttp3.internal.http1.Http1Codec;
import okhttp3.internal.http2.ErrorCode;
import okhttp3.internal.http2.Http2Codec;
import okhttp3.internal.http2.Http2Connection;
import okhttp3.internal.http2.Http2Stream;
import okhttp3.internal.platform.Platform;
import okhttp3.internal.tls.OkHostnameVerifier;
import okhttp3.internal.ws.RealWebSocket;
import okhttp3.j;
import okhttp3.k;
import okhttp3.l;
import okhttp3.r;
import okhttp3.t;
import okhttp3.v;
import okhttp3.w;
import okhttp3.z;

/* loaded from: classes.dex */
public final class RealConnection extends Http2Connection.Listener implements j {
    private static final int MAX_TUNNEL_ATTEMPTS = 21;
    private static final String NPE_THROW_WITH_NULL = "throw with null exception";
    private final k connectionPool;
    private t handshake;
    private Http2Connection http2Connection;
    public boolean noNewStreams;
    private Protocol protocol;
    private Socket rawSocket;
    private final af route;
    private cdg sink;
    private Socket socket;
    private cdh source;
    public int successCount;
    public int allocationLimit = 1;
    public final List<Reference<StreamAllocation>> allocations = new ArrayList();
    public long idleAtNanos = bzw.MAX_VALUE;

    public RealConnection(k kVar, af afVar) {
        this.connectionPool = kVar;
        this.route = afVar;
    }

    public static RealConnection testConnection(k kVar, af afVar, Socket socket, long j) {
        RealConnection realConnection = new RealConnection(kVar, afVar);
        realConnection.socket = socket;
        realConnection.idleAtNanos = j;
        return realConnection;
    }

    /* JADX WARN: Removed duplicated region for block: B:32:0x00e4  */
    /* JADX WARN: Removed duplicated region for block: B:43:0x00f4 A[ORIG_RETURN, RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:47:0x012f  */
    /* JADX WARN: Removed duplicated region for block: B:49:0x013b  */
    /* JADX WARN: Removed duplicated region for block: B:54:0x0143 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:56:0x0136  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public void connect(int i, int i2, int i3, int i4, boolean z, e eVar, r rVar) {
        if (this.protocol != null) {
            throw new IllegalStateException("already connected");
        }
        List<l> aRk = this.route.aTT().aRk();
        ConnectionSpecSelector connectionSpecSelector = new ConnectionSpecSelector(aRk);
        if (this.route.aTT().aRn() == null) {
            if (!aRk.contains(l.dWq)) {
                throw new RouteException(new UnknownServiceException("CLEARTEXT communication not enabled for client"));
            }
            String aSK = this.route.aTT().aRf().aSK();
            if (!Platform.get().isCleartextTrafficPermitted(aSK)) {
                throw new RouteException(new UnknownServiceException("CLEARTEXT communication to " + aSK + " not permitted by network security policy"));
            }
        } else if (this.route.aTT().aRj().contains(Protocol.H2_PRIOR_KNOWLEDGE)) {
            throw new RouteException(new UnknownServiceException("H2_PRIOR_KNOWLEDGE cannot be used with HTTPS"));
        }
        RouteException routeException = null;
        do {
            try {
            } catch (IOException e) {
                e = e;
            }
            try {
                if (this.route.aTV()) {
                    connectTunnel(i, i2, i3, eVar, rVar);
                    if (this.rawSocket == null) {
                        if (!this.route.aTV() && this.rawSocket == null) {
                            throw new RouteException(new ProtocolException("Too many tunnel connections attempted: 21"));
                        }
                        if (this.http2Connection == null) {
                            synchronized (this.connectionPool) {
                                this.allocationLimit = this.http2Connection.maxConcurrentStreams();
                            }
                            return;
                        }
                        return;
                    }
                } else {
                    try {
                        connectSocket(i, i2, eVar, rVar);
                    } catch (IOException e2) {
                        e = e2;
                        Util.closeQuietly(this.socket);
                        Util.closeQuietly(this.rawSocket);
                        this.socket = null;
                        this.rawSocket = null;
                        this.source = null;
                        this.sink = null;
                        this.handshake = null;
                        this.protocol = null;
                        this.http2Connection = null;
                        rVar.a(eVar, this.route.aTU(), this.route.aRm(), null, e);
                        if (routeException != null) {
                            routeException = new RouteException(e);
                        } else {
                            routeException.addConnectException(e);
                        }
                        if (z) {
                            throw routeException;
                        }
                    }
                }
                establishProtocol(connectionSpecSelector, i4, eVar, rVar);
                rVar.a(eVar, this.route.aTU(), this.route.aRm(), this.protocol);
                if (!this.route.aTV()) {
                }
                if (this.http2Connection == null) {
                }
            } catch (IOException e3) {
                e = e3;
                Util.closeQuietly(this.socket);
                Util.closeQuietly(this.rawSocket);
                this.socket = null;
                this.rawSocket = null;
                this.source = null;
                this.sink = null;
                this.handshake = null;
                this.protocol = null;
                this.http2Connection = null;
                rVar.a(eVar, this.route.aTU(), this.route.aRm(), null, e);
                if (routeException != null) {
                }
                if (z) {
                }
            }
        } while (connectionSpecSelector.connectionFailed(e));
        throw routeException;
    }

    private void connectTunnel(int i, int i2, int i3, e eVar, r rVar) throws IOException {
        ab createTunnelRequest = createTunnelRequest();
        v aRf = createTunnelRequest.aRf();
        for (int i4 = 0; i4 < 21; i4++) {
            connectSocket(i, i2, eVar, rVar);
            createTunnelRequest = createTunnel(i2, i3, createTunnelRequest, aRf);
            if (createTunnelRequest == null) {
                return;
            }
            Util.closeQuietly(this.rawSocket);
            this.rawSocket = null;
            this.sink = null;
            this.source = null;
            rVar.a(eVar, this.route.aTU(), this.route.aRm(), null);
        }
    }

    private void connectSocket(int i, int i2, e eVar, r rVar) throws IOException {
        Socket createSocket;
        Proxy aRm = this.route.aRm();
        a aTT = this.route.aTT();
        if (aRm.type() == Proxy.Type.DIRECT || aRm.type() == Proxy.Type.HTTP) {
            createSocket = aTT.aRh().createSocket();
        } else {
            createSocket = new Socket(aRm);
        }
        this.rawSocket = createSocket;
        rVar.a(eVar, this.route.aTU(), aRm);
        this.rawSocket.setSoTimeout(i2);
        try {
            Platform.get().connectSocket(this.rawSocket, this.route.aTU(), i);
            try {
                this.source = cds.e(cds.i(this.rawSocket));
                this.sink = cds.f(cds.h(this.rawSocket));
            } catch (NullPointerException e) {
                if (NPE_THROW_WITH_NULL.equals(e.getMessage())) {
                    throw new IOException(e);
                }
            }
        } catch (ConnectException e2) {
            ConnectException connectException = new ConnectException("Failed to connect to " + this.route.aTU());
            connectException.initCause(e2);
            throw connectException;
        }
    }

    private void establishProtocol(ConnectionSpecSelector connectionSpecSelector, int i, e eVar, r rVar) throws IOException {
        if (this.route.aTT().aRn() == null) {
            if (this.route.aTT().aRj().contains(Protocol.H2_PRIOR_KNOWLEDGE)) {
                this.socket = this.rawSocket;
                this.protocol = Protocol.H2_PRIOR_KNOWLEDGE;
                startHttp2(i);
                return;
            } else {
                this.socket = this.rawSocket;
                this.protocol = Protocol.HTTP_1_1;
                return;
            }
        }
        rVar.b(eVar);
        connectTls(connectionSpecSelector);
        rVar.a(eVar, this.handshake);
        if (this.protocol == Protocol.HTTP_2) {
            startHttp2(i);
        }
    }

    private void startHttp2(int i) throws IOException {
        this.socket.setSoTimeout(0);
        this.http2Connection = new Http2Connection.Builder(true).socket(this.socket, this.route.aTT().aRf().aSK(), this.source, this.sink).listener(this).pingIntervalMillis(i).build();
        this.http2Connection.start();
    }

    private void connectTls(ConnectionSpecSelector connectionSpecSelector) throws IOException {
        SSLSocket sSLSocket;
        Protocol protocol;
        a aTT = this.route.aTT();
        try {
            try {
                sSLSocket = (SSLSocket) aTT.aRn().createSocket(this.rawSocket, aTT.aRf().aSK(), aTT.aRf().aSL(), true);
            } catch (AssertionError e) {
                e = e;
            }
        } catch (Throwable th) {
            th = th;
            sSLSocket = null;
        }
        try {
            l configureSecureSocket = connectionSpecSelector.configureSecureSocket(sSLSocket);
            if (configureSecureSocket.aRX()) {
                Platform.get().configureTlsExtensions(sSLSocket, aTT.aRf().aSK(), aTT.aRj());
            }
            sSLSocket.startHandshake();
            SSLSession session = sSLSocket.getSession();
            t a = t.a(session);
            if (!aTT.aRo().verify(aTT.aRf().aSK(), session)) {
                X509Certificate x509Certificate = (X509Certificate) a.aSv().get(0);
                throw new SSLPeerUnverifiedException("Hostname " + aTT.aRf().aSK() + " not verified:\n    certificate: " + g.a((Certificate) x509Certificate) + "\n    DN: " + x509Certificate.getSubjectDN().getName() + "\n    subjectAltNames: " + OkHostnameVerifier.allSubjectAltNames(x509Certificate));
            }
            aTT.aRp().d(aTT.aRf().aSK(), a.aSv());
            String selectedProtocol = configureSecureSocket.aRX() ? Platform.get().getSelectedProtocol(sSLSocket) : null;
            this.socket = sSLSocket;
            this.source = cds.e(cds.i(this.socket));
            this.sink = cds.f(cds.h(this.socket));
            this.handshake = a;
            if (selectedProtocol != null) {
                protocol = Protocol.get(selectedProtocol);
            } else {
                protocol = Protocol.HTTP_1_1;
            }
            this.protocol = protocol;
            if (sSLSocket != null) {
                Platform.get().afterHandshake(sSLSocket);
            }
        } catch (AssertionError e2) {
            e = e2;
            if (!Util.isAndroidGetsocknameError(e)) {
                throw e;
            }
            throw new IOException(e);
        } catch (Throwable th2) {
            th = th2;
            if (sSLSocket != null) {
                Platform.get().afterHandshake(sSLSocket);
            }
            Util.closeQuietly((Socket) sSLSocket);
            throw th;
        }
    }

    private ab createTunnel(int i, int i2, ab abVar, v vVar) throws IOException {
        String str = "CONNECT " + Util.hostHeader(vVar, true) + " HTTP/1.1";
        while (true) {
            Http1Codec http1Codec = new Http1Codec(null, null, this.source, this.sink);
            this.source.timeout().timeout(i, TimeUnit.MILLISECONDS);
            this.sink.timeout().timeout(i2, TimeUnit.MILLISECONDS);
            http1Codec.writeRequest(abVar.headers(), str);
            http1Codec.finishRequest();
            ad aTS = http1Codec.readResponseHeaders(false).b(abVar).aTS();
            long contentLength = HttpHeaders.contentLength(aTS);
            if (contentLength == -1) {
                contentLength = 0;
            }
            ceb newFixedLengthSource = http1Codec.newFixedLengthSource(contentLength);
            Util.skipAll(newFixedLengthSource, Integer.MAX_VALUE, TimeUnit.MILLISECONDS);
            newFixedLengthSource.close();
            int code = aTS.code();
            if (code == 200) {
                if (this.source.aTW().aUa() && this.sink.aTW().aUa()) {
                    return null;
                }
                throw new IOException("TLS tunnel buffered too many bytes!");
            }
            if (code == 407) {
                ab a = this.route.aTT().aRi().a(this.route, aTS);
                if (a == null) {
                    throw new IOException("Failed to authenticate with proxy");
                }
                if ("close".equalsIgnoreCase(aTS.oO("Connection"))) {
                    return a;
                }
                abVar = a;
            } else {
                throw new IOException("Unexpected response code for CONNECT: " + aTS.code());
            }
        }
    }

    private ab createTunnelRequest() {
        return new ab.a().d(this.route.aTT().aRf()).aP(com.alibaba.sdk.android.oss.common.utils.HttpHeaders.HOST, Util.hostHeader(this.route.aTT().aRf(), true)).aP("Proxy-Connection", "Keep-Alive").aP("User-Agent", Version.userAgent()).build();
    }

    public boolean isEligible(a aVar, @Nullable af afVar) {
        if (this.allocations.size() >= this.allocationLimit || this.noNewStreams || !Internal.instance.equalsNonHost(this.route.aTT(), aVar)) {
            return false;
        }
        if (aVar.aRf().aSK().equals(route().aTT().aRf().aSK())) {
            return true;
        }
        if (this.http2Connection == null || afVar == null || afVar.aRm().type() != Proxy.Type.DIRECT || this.route.aRm().type() != Proxy.Type.DIRECT || !this.route.aTU().equals(afVar.aTU()) || afVar.aTT().aRo() != OkHostnameVerifier.INSTANCE || !supportsUrl(aVar.aRf())) {
            return false;
        }
        try {
            aVar.aRp().d(aVar.aRf().aSK(), handshake().aSv());
            return true;
        } catch (SSLPeerUnverifiedException unused) {
            return false;
        }
    }

    public boolean supportsUrl(v vVar) {
        if (vVar.aSL() != this.route.aTT().aRf().aSL()) {
            return false;
        }
        if (vVar.aSK().equals(this.route.aTT().aRf().aSK())) {
            return true;
        }
        return this.handshake != null && OkHostnameVerifier.INSTANCE.verify(vVar.aSK(), (X509Certificate) this.handshake.aSv().get(0));
    }

    public HttpCodec newCodec(z zVar, w.a aVar, StreamAllocation streamAllocation) throws SocketException {
        if (this.http2Connection != null) {
            return new Http2Codec(zVar, aVar, streamAllocation, this.http2Connection);
        }
        this.socket.setSoTimeout(aVar.readTimeoutMillis());
        this.source.timeout().timeout(aVar.readTimeoutMillis(), TimeUnit.MILLISECONDS);
        this.sink.timeout().timeout(aVar.writeTimeoutMillis(), TimeUnit.MILLISECONDS);
        return new Http1Codec(zVar, streamAllocation, this.source, this.sink);
    }

    public RealWebSocket.Streams newWebSocketStreams(final StreamAllocation streamAllocation) {
        return new RealWebSocket.Streams(true, this.source, this.sink) { // from class: okhttp3.internal.connection.RealConnection.1
            @Override // java.io.Closeable, java.lang.AutoCloseable
            public void close() throws IOException {
                streamAllocation.streamFinished(true, streamAllocation.codec(), -1L, null);
            }
        };
    }

    @Override // okhttp3.j
    public af route() {
        return this.route;
    }

    public void cancel() {
        Util.closeQuietly(this.rawSocket);
    }

    @Override // okhttp3.j
    public Socket socket() {
        return this.socket;
    }

    public boolean isHealthy(boolean z) {
        if (this.socket.isClosed() || this.socket.isInputShutdown() || this.socket.isOutputShutdown()) {
            return false;
        }
        if (this.http2Connection != null) {
            return !this.http2Connection.isShutdown();
        }
        if (z) {
            try {
                int soTimeout = this.socket.getSoTimeout();
                try {
                    this.socket.setSoTimeout(1);
                    return !this.source.aUa();
                } finally {
                    this.socket.setSoTimeout(soTimeout);
                }
            } catch (SocketTimeoutException unused) {
            } catch (IOException unused2) {
                return false;
            }
        }
        return true;
    }

    @Override // okhttp3.internal.http2.Http2Connection.Listener
    public void onStream(Http2Stream http2Stream) throws IOException {
        http2Stream.close(ErrorCode.REFUSED_STREAM);
    }

    @Override // okhttp3.internal.http2.Http2Connection.Listener
    public void onSettings(Http2Connection http2Connection) {
        synchronized (this.connectionPool) {
            this.allocationLimit = http2Connection.maxConcurrentStreams();
        }
    }

    @Override // okhttp3.j
    public t handshake() {
        return this.handshake;
    }

    public boolean isMultiplexed() {
        return this.http2Connection != null;
    }

    @Override // okhttp3.j
    public Protocol protocol() {
        return this.protocol;
    }

    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("Connection{");
        sb.append(this.route.aTT().aRf().aSK());
        sb.append(":");
        sb.append(this.route.aTT().aRf().aSL());
        sb.append(", proxy=");
        sb.append(this.route.aRm());
        sb.append(" hostAddress=");
        sb.append(this.route.aTU());
        sb.append(" cipherSuite=");
        sb.append(this.handshake != null ? this.handshake.aSu() : SchedulerSupport.NONE);
        sb.append(" protocol=");
        sb.append(this.protocol);
        sb.append('}');
        return sb.toString();
    }
}
