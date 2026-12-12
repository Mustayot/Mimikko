package okhttp3.internal.http;

import com.tencent.sonic.sdk.SonicSessionConnection;
import def.cdo;
import def.cds;
import java.io.IOException;
import java.util.List;
import okhttp3.ab;
import okhttp3.ac;
import okhttp3.ad;
import okhttp3.internal.Util;
import okhttp3.internal.Version;
import okhttp3.m;
import okhttp3.n;
import okhttp3.w;
import okhttp3.x;

/* loaded from: classes2.dex */
public final class BridgeInterceptor implements w {
    private final n cookieJar;

    public BridgeInterceptor(n nVar) {
        this.cookieJar = nVar;
    }

    @Override // okhttp3.w
    public ad intercept(w.a aVar) throws IOException {
        ab request = aVar.request();
        ab.a aTF = request.aTF();
        ac aTi = request.aTi();
        if (aTi != null) {
            x contentType = aTi.contentType();
            if (contentType != null) {
                aTF.aP("Content-Type", contentType.toString());
            }
            long contentLength = aTi.contentLength();
            if (contentLength != -1) {
                aTF.aP("Content-Length", Long.toString(contentLength));
                aTF.oR("Transfer-Encoding");
            } else {
                aTF.aP("Transfer-Encoding", "chunked");
                aTF.oR("Content-Length");
            }
        }
        boolean z = false;
        if (request.oO(com.alibaba.sdk.android.oss.common.utils.HttpHeaders.HOST) == null) {
            aTF.aP(com.alibaba.sdk.android.oss.common.utils.HttpHeaders.HOST, Util.hostHeader(request.aRf(), false));
        }
        if (request.oO("Connection") == null) {
            aTF.aP("Connection", "Keep-Alive");
        }
        if (request.oO("Accept-Encoding") == null && request.oO(com.alibaba.sdk.android.oss.common.utils.HttpHeaders.RANGE) == null) {
            z = true;
            aTF.aP("Accept-Encoding", "gzip");
        }
        List<m> c = this.cookieJar.c(request.aRf());
        if (!c.isEmpty()) {
            aTF.aP(SonicSessionConnection.HTTP_HEAD_FIELD_COOKIE, cookieHeader(c));
        }
        if (request.oO("User-Agent") == null) {
            aTF.aP("User-Agent", Version.userAgent());
        }
        ad proceed = aVar.proceed(aTF.build());
        HttpHeaders.receiveHeaders(this.cookieJar, request.aRf(), proceed.headers());
        ad.a b = proceed.aTL().b(request);
        if (z && "gzip".equalsIgnoreCase(proceed.oO(com.alibaba.sdk.android.oss.common.utils.HttpHeaders.CONTENT_ENCODING)) && HttpHeaders.hasBody(proceed)) {
            cdo cdoVar = new cdo(proceed.aTK().source());
            b.d(proceed.headers().aSB().oj(com.alibaba.sdk.android.oss.common.utils.HttpHeaders.CONTENT_ENCODING).oj("Content-Length").aSD());
            b.a(new RealResponseBody(proceed.oO("Content-Type"), -1L, cds.e(cdoVar)));
        }
        return b.aTS();
    }

    private String cookieHeader(List<m> list) {
        StringBuilder sb = new StringBuilder();
        int size = list.size();
        for (int i = 0; i < size; i++) {
            if (i > 0) {
                sb.append("; ");
            }
            m mVar = list.get(i);
            sb.append(mVar.name());
            sb.append('=');
            sb.append(mVar.value());
        }
        return sb.toString();
    }
}
