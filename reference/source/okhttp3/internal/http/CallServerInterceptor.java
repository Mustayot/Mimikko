package okhttp3.internal.http;

import def.cdf;
import def.cdg;
import def.cdk;
import def.cds;
import def.cea;
import java.io.IOException;
import java.net.ProtocolException;
import okhttp3.ab;
import okhttp3.ad;
import okhttp3.internal.Util;
import okhttp3.internal.connection.RealConnection;
import okhttp3.internal.connection.StreamAllocation;
import okhttp3.w;

/* loaded from: classes2.dex */
public final class CallServerInterceptor implements w {
    private final boolean forWebSocket;

    public CallServerInterceptor(boolean z) {
        this.forWebSocket = z;
    }

    @Override // okhttp3.w
    public ad intercept(w.a aVar) throws IOException {
        ad aTS;
        RealInterceptorChain realInterceptorChain = (RealInterceptorChain) aVar;
        HttpCodec httpStream = realInterceptorChain.httpStream();
        StreamAllocation streamAllocation = realInterceptorChain.streamAllocation();
        RealConnection realConnection = (RealConnection) realInterceptorChain.connection();
        ab request = realInterceptorChain.request();
        long currentTimeMillis = System.currentTimeMillis();
        realInterceptorChain.eventListener().c(realInterceptorChain.call());
        httpStream.writeRequestHeaders(request);
        realInterceptorChain.eventListener().a(realInterceptorChain.call(), request);
        ad.a aVar2 = null;
        if (HttpMethod.permitsRequestBody(request.method()) && request.aTi() != null) {
            if ("100-continue".equalsIgnoreCase(request.oO("Expect"))) {
                httpStream.flushRequest();
                realInterceptorChain.eventListener().e(realInterceptorChain.call());
                aVar2 = httpStream.readResponseHeaders(true);
            }
            if (aVar2 == null) {
                realInterceptorChain.eventListener().d(realInterceptorChain.call());
                CountingSink countingSink = new CountingSink(httpStream.createRequestBody(request, request.aTi().contentLength()));
                cdg f = cds.f(countingSink);
                request.aTi().writeTo(f);
                f.close();
                realInterceptorChain.eventListener().a(realInterceptorChain.call(), countingSink.successfulCount);
            } else if (!realConnection.isMultiplexed()) {
                streamAllocation.noNewStreams();
            }
        }
        httpStream.finishRequest();
        if (aVar2 == null) {
            realInterceptorChain.eventListener().e(realInterceptorChain.call());
            aVar2 = httpStream.readResponseHeaders(false);
        }
        ad aTS2 = aVar2.b(request).a(streamAllocation.connection().handshake()).dy(currentTimeMillis).dz(System.currentTimeMillis()).aTS();
        int code = aTS2.code();
        if (code == 100) {
            aTS2 = httpStream.readResponseHeaders(false).b(request).a(streamAllocation.connection().handshake()).dy(currentTimeMillis).dz(System.currentTimeMillis()).aTS();
            code = aTS2.code();
        }
        realInterceptorChain.eventListener().a(realInterceptorChain.call(), aTS2);
        if (this.forWebSocket && code == 101) {
            aTS = aTS2.aTL().a(Util.EMPTY_RESPONSE).aTS();
        } else {
            aTS = aTS2.aTL().a(httpStream.openResponseBody(aTS2)).aTS();
        }
        if ("close".equalsIgnoreCase(aTS.request().oO("Connection")) || "close".equalsIgnoreCase(aTS.oO("Connection"))) {
            streamAllocation.noNewStreams();
        }
        if ((code != 204 && code != 205) || aTS.aTK().contentLength() <= 0) {
            return aTS;
        }
        throw new ProtocolException("HTTP " + code + " had non-zero Content-Length: " + aTS.aTK().contentLength());
    }

    static final class CountingSink extends cdk {
        long successfulCount;

        CountingSink(cea ceaVar) {
            super(ceaVar);
        }

        @Override // def.cdk, def.cea
        public void write(cdf cdfVar, long j) throws IOException {
            super.write(cdfVar, j);
            this.successfulCount += j;
        }
    }
}
