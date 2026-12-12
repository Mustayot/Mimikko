package okhttp3.internal.http;

import com.alipay.sdk.data.a;
import java.io.IOException;
import java.util.List;
import java.util.concurrent.TimeUnit;
import okhttp3.ab;
import okhttp3.ad;
import okhttp3.e;
import okhttp3.internal.Util;
import okhttp3.internal.connection.RealConnection;
import okhttp3.internal.connection.StreamAllocation;
import okhttp3.j;
import okhttp3.r;
import okhttp3.w;

/* loaded from: classes2.dex */
public final class RealInterceptorChain implements w.a {
    private final e call;
    private int calls;
    private final int connectTimeout;
    private final RealConnection connection;
    private final r eventListener;
    private final HttpCodec httpCodec;
    private final int index;
    private final List<w> interceptors;
    private final int readTimeout;
    private final ab request;
    private final StreamAllocation streamAllocation;
    private final int writeTimeout;

    public RealInterceptorChain(List<w> list, StreamAllocation streamAllocation, HttpCodec httpCodec, RealConnection realConnection, int i, ab abVar, e eVar, r rVar, int i2, int i3, int i4) {
        this.interceptors = list;
        this.connection = realConnection;
        this.streamAllocation = streamAllocation;
        this.httpCodec = httpCodec;
        this.index = i;
        this.request = abVar;
        this.call = eVar;
        this.eventListener = rVar;
        this.connectTimeout = i2;
        this.readTimeout = i3;
        this.writeTimeout = i4;
    }

    @Override // okhttp3.w.a
    public j connection() {
        return this.connection;
    }

    @Override // okhttp3.w.a
    public int connectTimeoutMillis() {
        return this.connectTimeout;
    }

    @Override // okhttp3.w.a
    public w.a withConnectTimeout(int i, TimeUnit timeUnit) {
        return new RealInterceptorChain(this.interceptors, this.streamAllocation, this.httpCodec, this.connection, this.index, this.request, this.call, this.eventListener, Util.checkDuration(a.i, i, timeUnit), this.readTimeout, this.writeTimeout);
    }

    @Override // okhttp3.w.a
    public int readTimeoutMillis() {
        return this.readTimeout;
    }

    @Override // okhttp3.w.a
    public w.a withReadTimeout(int i, TimeUnit timeUnit) {
        return new RealInterceptorChain(this.interceptors, this.streamAllocation, this.httpCodec, this.connection, this.index, this.request, this.call, this.eventListener, this.connectTimeout, Util.checkDuration(a.i, i, timeUnit), this.writeTimeout);
    }

    @Override // okhttp3.w.a
    public int writeTimeoutMillis() {
        return this.writeTimeout;
    }

    @Override // okhttp3.w.a
    public w.a withWriteTimeout(int i, TimeUnit timeUnit) {
        return new RealInterceptorChain(this.interceptors, this.streamAllocation, this.httpCodec, this.connection, this.index, this.request, this.call, this.eventListener, this.connectTimeout, this.readTimeout, Util.checkDuration(a.i, i, timeUnit));
    }

    public StreamAllocation streamAllocation() {
        return this.streamAllocation;
    }

    public HttpCodec httpStream() {
        return this.httpCodec;
    }

    @Override // okhttp3.w.a
    public e call() {
        return this.call;
    }

    public r eventListener() {
        return this.eventListener;
    }

    @Override // okhttp3.w.a
    public ab request() {
        return this.request;
    }

    @Override // okhttp3.w.a
    public ad proceed(ab abVar) throws IOException {
        return proceed(abVar, this.streamAllocation, this.httpCodec, this.connection);
    }

    public ad proceed(ab abVar, StreamAllocation streamAllocation, HttpCodec httpCodec, RealConnection realConnection) throws IOException {
        if (this.index >= this.interceptors.size()) {
            throw new AssertionError();
        }
        this.calls++;
        if (this.httpCodec != null && !this.connection.supportsUrl(abVar.aRf())) {
            throw new IllegalStateException("network interceptor " + this.interceptors.get(this.index - 1) + " must retain the same host and port");
        }
        if (this.httpCodec != null && this.calls > 1) {
            throw new IllegalStateException("network interceptor " + this.interceptors.get(this.index - 1) + " must call proceed() exactly once");
        }
        RealInterceptorChain realInterceptorChain = new RealInterceptorChain(this.interceptors, streamAllocation, httpCodec, realConnection, this.index + 1, abVar, this.call, this.eventListener, this.connectTimeout, this.readTimeout, this.writeTimeout);
        w wVar = this.interceptors.get(this.index);
        ad intercept = wVar.intercept(realInterceptorChain);
        if (httpCodec != null && this.index + 1 < this.interceptors.size() && realInterceptorChain.calls != 1) {
            throw new IllegalStateException("network interceptor " + wVar + " must call proceed() exactly once");
        }
        if (intercept == null) {
            throw new NullPointerException("interceptor " + wVar + " returned null");
        }
        if (intercept.aTK() != null) {
            return intercept;
        }
        throw new IllegalStateException("interceptor " + wVar + " returned a response with no body");
    }
}
