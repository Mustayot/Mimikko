package okhttp3;

import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import com.umeng.commonsdk.proguard.ar;
import def.cdf;
import def.cdg;
import def.cdi;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import javax.annotation.Nullable;
import okhttp3.internal.Util;

/* compiled from: MultipartBody.java */
/* loaded from: classes.dex */
public final class y extends ac {
    private long contentLength = -1;
    private final x contentType;
    private final cdi dXE;
    private final x dXF;
    private final List<b> parts;
    public static final x dXw = x.oM("multipart/mixed");
    public static final x dXx = x.oM("multipart/alternative");
    public static final x dXy = x.oM("multipart/digest");
    public static final x dXz = x.oM("multipart/parallel");
    public static final x dXA = x.oM("multipart/form-data");
    private static final byte[] dXB = {58, 32};
    private static final byte[] dXC = {ar.k, 10};
    private static final byte[] dXD = {45, 45};

    y(cdi cdiVar, x xVar, List<b> list) {
        this.dXE = cdiVar;
        this.dXF = xVar;
        this.contentType = x.oM(xVar + "; boundary=" + cdiVar.utf8());
        this.parts = Util.immutableList(list);
    }

    public x aTe() {
        return this.dXF;
    }

    public String aTf() {
        return this.dXE.utf8();
    }

    public int size() {
        return this.parts.size();
    }

    public List<b> aTg() {
        return this.parts;
    }

    public b so(int i) {
        return this.parts.get(i);
    }

    @Override // okhttp3.ac
    public x contentType() {
        return this.contentType;
    }

    @Override // okhttp3.ac
    public long contentLength() throws IOException {
        long j = this.contentLength;
        if (j != -1) {
            return j;
        }
        long a2 = a(null, true);
        this.contentLength = a2;
        return a2;
    }

    @Override // okhttp3.ac
    public void writeTo(cdg cdgVar) throws IOException {
        a(cdgVar, false);
    }

    /* JADX WARN: Multi-variable type inference failed */
    private long a(@Nullable cdg cdgVar, boolean z) throws IOException {
        cdf cdfVar;
        if (z) {
            cdgVar = new cdf();
            cdfVar = cdgVar;
        } else {
            cdfVar = 0;
        }
        int size = this.parts.size();
        long j = 0;
        for (int i = 0; i < size; i++) {
            b bVar = this.parts.get(i);
            u uVar = bVar.headers;
            ac acVar = bVar.body;
            cdgVar.bk(dXD);
            cdgVar.d(this.dXE);
            cdgVar.bk(dXC);
            if (uVar != null) {
                int size2 = uVar.size();
                for (int i2 = 0; i2 < size2; i2++) {
                    cdgVar.oW(uVar.sh(i2)).bk(dXB).oW(uVar.sj(i2)).bk(dXC);
                }
            }
            x contentType = acVar.contentType();
            if (contentType != null) {
                cdgVar.oW("Content-Type: ").oW(contentType.toString()).bk(dXC);
            }
            long contentLength = acVar.contentLength();
            if (contentLength != -1) {
                cdgVar.oW("Content-Length: ").dO(contentLength).bk(dXC);
            } else if (z) {
                cdfVar.clear();
                return -1L;
            }
            cdgVar.bk(dXC);
            if (z) {
                j += contentLength;
            } else {
                acVar.writeTo(cdgVar);
            }
            cdgVar.bk(dXC);
        }
        cdgVar.bk(dXD);
        cdgVar.d(this.dXE);
        cdgVar.bk(dXD);
        cdgVar.bk(dXC);
        if (!z) {
            return j;
        }
        long size3 = j + cdfVar.size();
        cdfVar.clear();
        return size3;
    }

    static StringBuilder c(StringBuilder sb, String str) {
        sb.append(kotlin.text.aa.dRP);
        int length = str.length();
        for (int i = 0; i < length; i++) {
            char charAt = str.charAt(i);
            if (charAt == '\n') {
                sb.append("%0A");
            } else if (charAt == '\r') {
                sb.append("%0D");
            } else if (charAt == '\"') {
                sb.append("%22");
            } else {
                sb.append(charAt);
            }
        }
        sb.append(kotlin.text.aa.dRP);
        return sb;
    }

    /* compiled from: MultipartBody.java */
    public static final class b {
        final ac body;

        @Nullable
        final u headers;

        public static b i(ac acVar) {
            return b(null, acVar);
        }

        public static b b(@Nullable u uVar, ac acVar) {
            if (acVar == null) {
                throw new NullPointerException("body == null");
            }
            if (uVar != null && uVar.get("Content-Type") != null) {
                throw new IllegalArgumentException("Unexpected header: Content-Type");
            }
            if (uVar != null && uVar.get("Content-Length") != null) {
                throw new IllegalArgumentException("Unexpected header: Content-Length");
            }
            return new b(uVar, acVar);
        }

        public static b aO(String str, String str2) {
            return b(str, null, ac.create((x) null, str2));
        }

        public static b b(String str, @Nullable String str2, ac acVar) {
            if (str == null) {
                throw new NullPointerException("name == null");
            }
            StringBuilder sb = new StringBuilder("form-data; name=");
            y.c(sb, str);
            if (str2 != null) {
                sb.append("; filename=");
                y.c(sb, str2);
            }
            return b(u.B(HttpHeaders.CONTENT_DISPOSITION, sb.toString()), acVar);
        }

        private b(@Nullable u uVar, ac acVar) {
            this.headers = uVar;
            this.body = acVar;
        }

        @Nullable
        public u headers() {
            return this.headers;
        }

        public ac aTi() {
            return this.body;
        }
    }

    /* compiled from: MultipartBody.java */
    public static final class a {
        private final cdi dXE;
        private x dXG;
        private final List<b> parts;

        public a() {
            this(UUID.randomUUID().toString());
        }

        public a(String str) {
            this.dXG = y.dXw;
            this.parts = new ArrayList();
            this.dXE = cdi.encodeUtf8(str);
        }

        public a a(x xVar) {
            if (xVar == null) {
                throw new NullPointerException("type == null");
            }
            if (!xVar.type().equals("multipart")) {
                throw new IllegalArgumentException("multipart != " + xVar);
            }
            this.dXG = xVar;
            return this;
        }

        public a h(ac acVar) {
            return a(b.i(acVar));
        }

        public a a(@Nullable u uVar, ac acVar) {
            return a(b.b(uVar, acVar));
        }

        public a aN(String str, String str2) {
            return a(b.aO(str, str2));
        }

        public a a(String str, @Nullable String str2, ac acVar) {
            return a(b.b(str, str2, acVar));
        }

        public a a(b bVar) {
            if (bVar == null) {
                throw new NullPointerException("part == null");
            }
            this.parts.add(bVar);
            return this;
        }

        public y aTh() {
            if (this.parts.isEmpty()) {
                throw new IllegalStateException("Multipart body must have at least one part.");
            }
            return new y(this.dXE, this.dXG, this.parts);
        }
    }
}
