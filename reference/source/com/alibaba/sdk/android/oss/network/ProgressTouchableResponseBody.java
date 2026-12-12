package com.alibaba.sdk.android.oss.network;

import com.alibaba.sdk.android.oss.callback.OSSProgressCallback;
import com.alibaba.sdk.android.oss.model.OSSRequest;
import def.cdf;
import def.cdh;
import def.cdl;
import def.cds;
import def.ceb;
import java.io.IOException;
import okhttp3.ae;
import okhttp3.x;

/* loaded from: classes.dex */
public class ProgressTouchableResponseBody<T extends OSSRequest> extends ae {
    private cdh mBufferedSource;
    private OSSProgressCallback mProgressListener;
    private final ae mResponseBody;
    private T request;

    public ProgressTouchableResponseBody(ae aeVar, ExecutionContext executionContext) {
        this.mResponseBody = aeVar;
        this.mProgressListener = executionContext.getProgressCallback();
        this.request = (T) executionContext.getRequest();
    }

    @Override // okhttp3.ae
    public x contentType() {
        return this.mResponseBody.contentType();
    }

    @Override // okhttp3.ae
    public long contentLength() {
        return this.mResponseBody.contentLength();
    }

    @Override // okhttp3.ae
    public cdh source() {
        if (this.mBufferedSource == null) {
            this.mBufferedSource = cds.e(source(this.mResponseBody.source()));
        }
        return this.mBufferedSource;
    }

    private ceb source(ceb cebVar) {
        return new cdl(cebVar) { // from class: com.alibaba.sdk.android.oss.network.ProgressTouchableResponseBody.1
            private long totalBytesRead = 0;

            @Override // def.cdl, def.ceb
            public long read(cdf cdfVar, long j) throws IOException {
                long read = super.read(cdfVar, j);
                this.totalBytesRead += read != -1 ? read : 0L;
                if (ProgressTouchableResponseBody.this.mProgressListener != null && read != -1 && this.totalBytesRead != 0) {
                    ProgressTouchableResponseBody.this.mProgressListener.onProgress(ProgressTouchableResponseBody.this.request, this.totalBytesRead, ProgressTouchableResponseBody.this.mResponseBody.contentLength());
                }
                return read;
            }
        };
    }
}
