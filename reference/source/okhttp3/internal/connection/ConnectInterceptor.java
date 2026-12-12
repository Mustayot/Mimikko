package okhttp3.internal.connection;

import java.io.IOException;
import okhttp3.ab;
import okhttp3.ad;
import okhttp3.internal.http.RealInterceptorChain;
import okhttp3.w;
import okhttp3.z;

/* loaded from: classes2.dex */
public final class ConnectInterceptor implements w {
    public final z client;

    public ConnectInterceptor(z zVar) {
        this.client = zVar;
    }

    @Override // okhttp3.w
    public ad intercept(w.a aVar) throws IOException {
        RealInterceptorChain realInterceptorChain = (RealInterceptorChain) aVar;
        ab request = realInterceptorChain.request();
        StreamAllocation streamAllocation = realInterceptorChain.streamAllocation();
        return realInterceptorChain.proceed(request, streamAllocation, streamAllocation.newStream(this.client, aVar, !request.method().equals("GET")), streamAllocation.connection());
    }
}
