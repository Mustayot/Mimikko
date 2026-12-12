package okhttp3.internal.http;

import java.net.Proxy;
import okhttp3.ab;
import okhttp3.v;

/* loaded from: classes2.dex */
public final class RequestLine {
    private RequestLine() {
    }

    public static String get(ab abVar, Proxy.Type type) {
        StringBuilder sb = new StringBuilder();
        sb.append(abVar.method());
        sb.append(' ');
        if (includeAuthorityInRequestLine(abVar, type)) {
            sb.append(abVar.aRf());
        } else {
            sb.append(requestPath(abVar.aRf()));
        }
        sb.append(" HTTP/1.1");
        return sb.toString();
    }

    private static boolean includeAuthorityInRequestLine(ab abVar, Proxy.Type type) {
        return !abVar.aRv() && type == Proxy.Type.HTTP;
    }

    public static String requestPath(v vVar) {
        String aSN = vVar.aSN();
        String aSQ = vVar.aSQ();
        if (aSQ == null) {
            return aSN;
        }
        return aSN + '?' + aSQ;
    }
}
