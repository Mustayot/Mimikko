package com.alibaba.sdk.android.oss.network;

import java.io.IOException;
import java.io.InputStream;
import okhttp3.ad;
import okhttp3.w;
import okhttp3.z;

/* loaded from: classes.dex */
public class NetworkProgressHelper {
    public static z addProgressResponseListener(z zVar, final ExecutionContext executionContext) {
        return zVar.aTw().b(new w() { // from class: com.alibaba.sdk.android.oss.network.NetworkProgressHelper.1
            @Override // okhttp3.w
            public ad intercept(w.a aVar) throws IOException {
                ad proceed = aVar.proceed(aVar.request());
                return proceed.aTL().a(new ProgressTouchableResponseBody(proceed.aTK(), ExecutionContext.this)).aTS();
            }
        }).aTx();
    }

    public static ProgressTouchableRequestBody addProgressRequestBody(InputStream inputStream, long j, String str, ExecutionContext executionContext) {
        return new ProgressTouchableRequestBody(inputStream, j, str, executionContext);
    }
}
