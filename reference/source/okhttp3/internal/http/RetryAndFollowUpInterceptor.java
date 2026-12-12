package okhttp3.internal.http;

import com.tencent.bugly.beta.tinker.TinkerReport;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.net.HttpRetryException;
import java.net.ProtocolException;
import java.net.Proxy;
import java.net.SocketTimeoutException;
import java.security.cert.CertificateException;
import javax.net.ssl.HostnameVerifier;
import javax.net.ssl.SSLHandshakeException;
import javax.net.ssl.SSLPeerUnverifiedException;
import javax.net.ssl.SSLSocketFactory;
import okhttp3.a;
import okhttp3.ab;
import okhttp3.ad;
import okhttp3.ae;
import okhttp3.af;
import okhttp3.e;
import okhttp3.g;
import okhttp3.internal.Util;
import okhttp3.internal.connection.RouteException;
import okhttp3.internal.connection.StreamAllocation;
import okhttp3.internal.http2.ConnectionShutdownException;
import okhttp3.r;
import okhttp3.v;
import okhttp3.w;
import okhttp3.z;

/* loaded from: classes2.dex */
public final class RetryAndFollowUpInterceptor implements w {
    private static final int MAX_FOLLOW_UPS = 20;
    private Object callStackTrace;
    private volatile boolean canceled;
    private final z client;
    private final boolean forWebSocket;
    private volatile StreamAllocation streamAllocation;

    public RetryAndFollowUpInterceptor(z zVar, boolean z) {
        this.client = zVar;
        this.forWebSocket = z;
    }

    public void cancel() {
        this.canceled = true;
        StreamAllocation streamAllocation = this.streamAllocation;
        if (streamAllocation != null) {
            streamAllocation.cancel();
        }
    }

    public boolean isCanceled() {
        return this.canceled;
    }

    public void setCallStackTrace(Object obj) {
        this.callStackTrace = obj;
    }

    public StreamAllocation streamAllocation() {
        return this.streamAllocation;
    }

    @Override // okhttp3.w
    public ad intercept(w.a aVar) throws IOException {
        ad aTS;
        ab request = aVar.request();
        RealInterceptorChain realInterceptorChain = (RealInterceptorChain) aVar;
        e call = realInterceptorChain.call();
        r eventListener = realInterceptorChain.eventListener();
        StreamAllocation streamAllocation = new StreamAllocation(this.client.aTo(), createAddress(request.aRf()), call, eventListener, this.callStackTrace);
        this.streamAllocation = streamAllocation;
        ad adVar = null;
        int i = 0;
        while (!this.canceled) {
            try {
                try {
                    try {
                        ad proceed = realInterceptorChain.proceed(request, streamAllocation, null, null);
                        aTS = adVar != null ? proceed.aTL().c(adVar.aTL().a((ae) null).aTS()).aTS() : proceed;
                    } catch (IOException e) {
                        if (!recover(e, streamAllocation, !(e instanceof ConnectionShutdownException), request)) {
                            throw e;
                        }
                    }
                } catch (RouteException e2) {
                    if (!recover(e2.getLastConnectException(), streamAllocation, false, request)) {
                        throw e2.getFirstConnectException();
                    }
                }
                try {
                    ab followUpRequest = followUpRequest(aTS, streamAllocation.route());
                    if (followUpRequest == null) {
                        if (!this.forWebSocket) {
                            streamAllocation.release();
                        }
                        return aTS;
                    }
                    Util.closeQuietly(aTS.aTK());
                    int i2 = i + 1;
                    if (i2 > 20) {
                        streamAllocation.release();
                        throw new ProtocolException("Too many follow-up requests: " + i2);
                    }
                    if (followUpRequest.aTi() instanceof UnrepeatableRequestBody) {
                        streamAllocation.release();
                        throw new HttpRetryException("Cannot retry streamed HTTP body", aTS.code());
                    }
                    if (!sameConnection(aTS, followUpRequest.aRf())) {
                        streamAllocation.release();
                        streamAllocation = new StreamAllocation(this.client.aTo(), createAddress(followUpRequest.aRf()), call, eventListener, this.callStackTrace);
                        this.streamAllocation = streamAllocation;
                    } else if (streamAllocation.codec() != null) {
                        throw new IllegalStateException("Closing the body of " + aTS + " didn't close its backing stream. Bad interceptor?");
                    }
                    adVar = aTS;
                    request = followUpRequest;
                    i = i2;
                } catch (IOException e3) {
                    streamAllocation.release();
                    throw e3;
                }
            } catch (Throwable th) {
                streamAllocation.streamFailed(null);
                streamAllocation.release();
                throw th;
            }
        }
        streamAllocation.release();
        throw new IOException("Canceled");
    }

    private a createAddress(v vVar) {
        SSLSocketFactory sSLSocketFactory;
        HostnameVerifier hostnameVerifier;
        g gVar;
        if (vVar.aRv()) {
            SSLSocketFactory aRn = this.client.aRn();
            hostnameVerifier = this.client.aRo();
            sSLSocketFactory = aRn;
            gVar = this.client.aRp();
        } else {
            sSLSocketFactory = null;
            hostnameVerifier = null;
            gVar = null;
        }
        return new a(vVar.aSK(), vVar.aSL(), this.client.aRg(), this.client.aRh(), sSLSocketFactory, hostnameVerifier, gVar, this.client.aRi(), this.client.aRm(), this.client.aRj(), this.client.aRk(), this.client.aRl());
    }

    private boolean recover(IOException iOException, StreamAllocation streamAllocation, boolean z, ab abVar) {
        streamAllocation.streamFailed(iOException);
        if (this.client.aTr()) {
            return !(z && (abVar.aTi() instanceof UnrepeatableRequestBody)) && isRecoverable(iOException, z) && streamAllocation.hasMoreRoutes();
        }
        return false;
    }

    private boolean isRecoverable(IOException iOException, boolean z) {
        if (iOException instanceof ProtocolException) {
            return false;
        }
        return iOException instanceof InterruptedIOException ? (iOException instanceof SocketTimeoutException) && !z : (((iOException instanceof SSLHandshakeException) && (iOException.getCause() instanceof CertificateException)) || (iOException instanceof SSLPeerUnverifiedException)) ? false : true;
    }

    private ab followUpRequest(ad adVar, af afVar) throws IOException {
        String oO;
        v oo;
        Proxy aRm;
        if (adVar == null) {
            throw new IllegalStateException();
        }
        int code = adVar.code();
        String method = adVar.request().method();
        switch (code) {
            case 300:
            case TinkerReport.KEY_LOADED_MISMATCH_LIB /* 301 */:
            case TinkerReport.KEY_LOADED_MISMATCH_RESOURCE /* 302 */:
            case TinkerReport.KEY_LOADED_MISSING_DEX /* 303 */:
                break;
            case 307:
            case 308:
                if (!method.equals("GET") && !method.equals("HEAD")) {
                    return null;
                }
                break;
            case TinkerReport.KEY_LOADED_SUCC_COST_1000_LESS /* 401 */:
                return this.client.aTn().a(afVar, adVar);
            case 407:
                if (afVar != null) {
                    aRm = afVar.aRm();
                } else {
                    aRm = this.client.aRm();
                }
                if (aRm.type() != Proxy.Type.HTTP) {
                    throw new ProtocolException("Received HTTP_PROXY_AUTH (407) code while not using proxy");
                }
                return this.client.aRi().a(afVar, adVar);
            case 408:
                if (!this.client.aTr() || (adVar.request().aTi() instanceof UnrepeatableRequestBody)) {
                    return null;
                }
                if ((adVar.aTO() == null || adVar.aTO().code() != 408) && retryAfter(adVar, 0) <= 0) {
                    return adVar.request();
                }
                return null;
            case 503:
                if ((adVar.aTO() == null || adVar.aTO().code() != 503) && retryAfter(adVar, Integer.MAX_VALUE) == 0) {
                    return adVar.request();
                }
                return null;
            default:
                return null;
        }
        if (!this.client.aTq() || (oO = adVar.oO(com.alibaba.sdk.android.oss.common.utils.HttpHeaders.LOCATION)) == null || (oo = adVar.request().aRf().oo(oO)) == null) {
            return null;
        }
        if (!oo.aRQ().equals(adVar.request().aRf().aRQ()) && !this.client.aTp()) {
            return null;
        }
        ab.a aTF = adVar.request().aTF();
        if (HttpMethod.permitsRequestBody(method)) {
            boolean redirectsWithBody = HttpMethod.redirectsWithBody(method);
            if (HttpMethod.redirectsToGet(method)) {
                aTF.a("GET", null);
            } else {
                aTF.a(method, redirectsWithBody ? adVar.request().aTi() : null);
            }
            if (!redirectsWithBody) {
                aTF.oR("Transfer-Encoding");
                aTF.oR("Content-Length");
                aTF.oR("Content-Type");
            }
        }
        if (!sameConnection(adVar, oo)) {
            aTF.oR(com.alibaba.sdk.android.oss.common.utils.HttpHeaders.AUTHORIZATION);
        }
        return aTF.d(oo).build();
    }

    private int retryAfter(ad adVar, int i) {
        String oO = adVar.oO("Retry-After");
        if (oO == null) {
            return i;
        }
        if (oO.matches("\\d+")) {
            return Integer.valueOf(oO).intValue();
        }
        return Integer.MAX_VALUE;
    }

    private boolean sameConnection(ad adVar, v vVar) {
        v aRf = adVar.request().aRf();
        return aRf.aSK().equals(vVar.aSK()) && aRf.aSL() == vVar.aSL() && aRf.aRQ().equals(vVar.aRQ());
    }
}
