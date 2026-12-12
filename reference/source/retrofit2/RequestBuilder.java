package retrofit2;

import com.alipay.sdk.util.i;
import com.liulishuo.filedownloader.model.b;
import def.cdf;
import def.cdg;
import java.io.IOException;
import javax.annotation.Nullable;
import okhttp3.ab;
import okhttp3.ac;
import okhttp3.s;
import okhttp3.u;
import okhttp3.v;
import okhttp3.x;
import okhttp3.y;

/* loaded from: classes.dex */
final class RequestBuilder {
    private static final char[] HEX_DIGITS = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'A', 'B', 'C', 'D', 'E', 'F'};
    private static final String PATH_SEGMENT_ALWAYS_ENCODE_SET = " \"<>^`{}|\\?#";
    private final v baseUrl;

    @Nullable
    private ac body;

    @Nullable
    private x contentType;

    @Nullable
    private s.a formBuilder;
    private final boolean hasBody;
    private final String method;

    @Nullable
    private y.a multipartBuilder;

    @Nullable
    private String relativeUrl;
    private final ab.a requestBuilder = new ab.a();

    @Nullable
    private v.a urlBuilder;

    RequestBuilder(String str, v vVar, @Nullable String str2, @Nullable u uVar, @Nullable x xVar, boolean z, boolean z2, boolean z3) {
        this.method = str;
        this.baseUrl = vVar;
        this.relativeUrl = str2;
        this.contentType = xVar;
        this.hasBody = z;
        if (uVar != null) {
            this.requestBuilder.c(uVar);
        }
        if (z2) {
            this.formBuilder = new s.a();
        } else if (z3) {
            this.multipartBuilder = new y.a();
            this.multipartBuilder.a(y.dXA);
        }
    }

    void setRelativeUrl(Object obj) {
        this.relativeUrl = obj.toString();
    }

    void addHeader(String str, String str2) {
        if ("Content-Type".equalsIgnoreCase(str)) {
            x oN = x.oN(str2);
            if (oN == null) {
                throw new IllegalArgumentException("Malformed content type: " + str2);
            }
            this.contentType = oN;
            return;
        }
        this.requestBuilder.aQ(str, str2);
    }

    void addPathParam(String str, String str2, boolean z) {
        if (this.relativeUrl == null) {
            throw new AssertionError();
        }
        this.relativeUrl = this.relativeUrl.replace("{" + str + i.d, canonicalizeForPath(str2, z));
    }

    private static String canonicalizeForPath(String str, boolean z) {
        int length = str.length();
        int i = 0;
        while (i < length) {
            int codePointAt = str.codePointAt(i);
            if (codePointAt >= 32 && codePointAt < 127 && PATH_SEGMENT_ALWAYS_ENCODE_SET.indexOf(codePointAt) == -1 && (z || (codePointAt != 47 && codePointAt != 37))) {
                i += Character.charCount(codePointAt);
            } else {
                cdf cdfVar = new cdf();
                cdfVar.z(str, 0, i);
                canonicalizeForPath(cdfVar, str, i, length, z);
                return cdfVar.aUi();
            }
        }
        return str;
    }

    private static void canonicalizeForPath(cdf cdfVar, String str, int i, int i2, boolean z) {
        cdf cdfVar2 = null;
        while (i < i2) {
            int codePointAt = str.codePointAt(i);
            if (!z || (codePointAt != 9 && codePointAt != 10 && codePointAt != 12 && codePointAt != 13)) {
                if (codePointAt < 32 || codePointAt >= 127 || PATH_SEGMENT_ALWAYS_ENCODE_SET.indexOf(codePointAt) != -1 || (!z && (codePointAt == 47 || codePointAt == 37))) {
                    if (cdfVar2 == null) {
                        cdfVar2 = new cdf();
                    }
                    cdfVar2.sD(codePointAt);
                    while (!cdfVar2.aUa()) {
                        int readByte = cdfVar2.readByte() & b.bAr;
                        cdfVar.sC(37);
                        cdfVar.sC(HEX_DIGITS[(readByte >> 4) & 15]);
                        cdfVar.sC(HEX_DIGITS[readByte & 15]);
                    }
                } else {
                    cdfVar.sD(codePointAt);
                }
            }
            i += Character.charCount(codePointAt);
        }
    }

    void addQueryParam(String str, @Nullable String str2, boolean z) {
        if (this.relativeUrl != null) {
            this.urlBuilder = this.baseUrl.op(this.relativeUrl);
            if (this.urlBuilder == null) {
                throw new IllegalArgumentException("Malformed URL. Base: " + this.baseUrl + ", Relative: " + this.relativeUrl);
            }
            this.relativeUrl = null;
        }
        if (z) {
            this.urlBuilder.aK(str, str2);
        } else {
            this.urlBuilder.aJ(str, str2);
        }
    }

    void addFormField(String str, String str2, boolean z) {
        if (z) {
            this.formBuilder.aE(str, str2);
        } else {
            this.formBuilder.aD(str, str2);
        }
    }

    void addPart(u uVar, ac acVar) {
        this.multipartBuilder.a(uVar, acVar);
    }

    void addPart(y.b bVar) {
        this.multipartBuilder.a(bVar);
    }

    void setBody(ac acVar) {
        this.body = acVar;
    }

    ab build() {
        v oo;
        v.a aVar = this.urlBuilder;
        if (aVar != null) {
            oo = aVar.aTb();
        } else {
            oo = this.baseUrl.oo(this.relativeUrl);
            if (oo == null) {
                throw new IllegalArgumentException("Malformed URL. Base: " + this.baseUrl + ", Relative: " + this.relativeUrl);
            }
        }
        ac acVar = this.body;
        if (acVar == null) {
            if (this.formBuilder != null) {
                acVar = this.formBuilder.aSs();
            } else if (this.multipartBuilder != null) {
                acVar = this.multipartBuilder.aTh();
            } else if (this.hasBody) {
                acVar = ac.create((x) null, new byte[0]);
            }
        }
        x xVar = this.contentType;
        if (xVar != null) {
            if (acVar != null) {
                acVar = new ContentTypeOverridingRequestBody(acVar, xVar);
            } else {
                this.requestBuilder.aQ("Content-Type", xVar.toString());
            }
        }
        return this.requestBuilder.d(oo).a(this.method, acVar).build();
    }

    /* loaded from: classes2.dex */
    private static class ContentTypeOverridingRequestBody extends ac {
        private final x contentType;
        private final ac delegate;

        ContentTypeOverridingRequestBody(ac acVar, x xVar) {
            this.delegate = acVar;
            this.contentType = xVar;
        }

        @Override // okhttp3.ac
        public x contentType() {
            return this.contentType;
        }

        @Override // okhttp3.ac
        public long contentLength() throws IOException {
            return this.delegate.contentLength();
        }

        @Override // okhttp3.ac
        public void writeTo(cdg cdgVar) throws IOException {
            this.delegate.writeTo(cdgVar);
        }
    }
}
