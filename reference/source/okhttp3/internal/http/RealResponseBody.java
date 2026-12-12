package okhttp3.internal.http;

import def.cdh;
import javax.annotation.Nullable;
import okhttp3.ae;
import okhttp3.x;

/* loaded from: classes.dex */
public final class RealResponseBody extends ae {
    private final long contentLength;

    @Nullable
    private final String contentTypeString;
    private final cdh source;

    public RealResponseBody(@Nullable String str, long j, cdh cdhVar) {
        this.contentTypeString = str;
        this.contentLength = j;
        this.source = cdhVar;
    }

    @Override // okhttp3.ae
    public x contentType() {
        if (this.contentTypeString != null) {
            return x.oN(this.contentTypeString);
        }
        return null;
    }

    @Override // okhttp3.ae
    public long contentLength() {
        return this.contentLength;
    }

    @Override // okhttp3.ae
    public cdh source() {
        return this.source;
    }
}
