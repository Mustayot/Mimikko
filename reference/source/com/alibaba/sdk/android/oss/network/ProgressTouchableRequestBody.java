package com.alibaba.sdk.android.oss.network;

import com.alibaba.sdk.android.oss.callback.OSSProgressCallback;
import com.alibaba.sdk.android.oss.model.OSSRequest;
import def.cdg;
import def.cds;
import def.ceb;
import java.io.IOException;
import java.io.InputStream;
import okhttp3.ac;
import okhttp3.x;

/* loaded from: classes.dex */
public class ProgressTouchableRequestBody<T extends OSSRequest> extends ac {
    private static final int SEGMENT_SIZE = 2048;
    private OSSProgressCallback callback;
    private long contentLength;
    private String contentType;
    private InputStream inputStream;
    private T request;

    public ProgressTouchableRequestBody(InputStream inputStream, long j, String str, ExecutionContext executionContext) {
        this.inputStream = inputStream;
        this.contentType = str;
        this.contentLength = j;
        this.callback = executionContext.getProgressCallback();
        this.request = (T) executionContext.getRequest();
    }

    @Override // okhttp3.ac
    public x contentType() {
        return x.oN(this.contentType);
    }

    @Override // okhttp3.ac
    public long contentLength() throws IOException {
        return this.contentLength;
    }

    @Override // okhttp3.ac
    public void writeTo(cdg cdgVar) throws IOException {
        ceb K = cds.K(this.inputStream);
        long j = 0;
        while (j < this.contentLength) {
            long read = K.read(cdgVar.aTW(), Math.min(this.contentLength - j, 2048L));
            if (read == -1) {
                break;
            }
            j += read;
            cdgVar.flush();
            if (this.callback != null && j != 0) {
                this.callback.onProgress(this.request, j, this.contentLength);
            }
        }
        if (K != null) {
            K.close();
        }
    }
}
