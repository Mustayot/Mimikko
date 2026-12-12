/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.lx
 * 原始类名 : HttpUrlFetcher
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/lx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;
import android.support.annotation.VisibleForTesting;
import android.text.TextUtils;
import android.util.Log;
import com.alibaba.sdk.android.oss.common.utils.HttpHeaders;
import com.bumptech.glide.Priority;
import com.bumptech.glide.load.DataSource;
import def.DataFetcher;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.URISyntaxException;
import java.net.URL;
import java.util.Map;

/* compiled from: HttpUrlFetcher.java */
/* loaded from: classes.dex */
public class HttpUrlFetcher implements DataFetcher<InputStream> {
    private static final String TAG = "HttpUrlFetcher";
    private static final int axS = 5;

    @VisibleForTesting
    static final b axT = new R();
    private static final int axU = -1;
    private final nw axV;
    private final b axW;
    private HttpURLConnection axX;
    private InputStream axY;
    private volatile boolean isCancelled;
    private final int mD;

    /* compiled from: HttpUrlFetcher.java */
    interface ArchTaskExecutor {
        HttpURLConnection c(URL url) throws IOException;
    }

    public lx(nw nwVar, int i) {
        this(nwVar, i, axT);
    }

    @VisibleForTesting
    lx(nw nwVar, int i, b bVar) {
        this.axV = nwVar;
        this.mD = i;
        this.axW = bVar;
    }

    @Override // def.lr
    public void a(@NonNull Priority priority, @NonNull lr.a<? super InputStream> aVar) {
        String str;
        StringBuilder sb;
        long BE = rt.BE();
        try {
            try {
                aVar.G(a(this.axV.toURL(), 0, null, this.axV.getHeaders()));
            } catch (IOException e) {
                if (Log.isLoggable(TAG, 3)) {
                    Log.d(TAG, "Failed to load data for url", e);
                }
                aVar.d(e);
                if (!Log.isLoggable(TAG, 2)) {
                    return;
                }
                str = TAG;
                sb = new StringBuilder();
            }
            if (Log.isLoggable(TAG, 2)) {
                str = TAG;
                sb = new StringBuilder();
                sb.append("Finished http url fetcher fetch in ");
                sb.append(rt.ab(BE));
                Log.v(str, sb.toString());
            }
        } catch (Throwable th) {
            if (Log.isLoggable(TAG, 2)) {
                Log.v(TAG, "Finished http url fetcher fetch in " + rt.ab(BE));
            }
            throw th;
        }
    }

    private InputStream a(URL url, int i, URL url2, Map<String, String> map) throws IOException {
        if (i >= 5) {
            throw new com.bumptech.glide.load.b("Too many (> 5) redirects!");
        }
        if (url2 != null) {
            try {
                if (url.toURI().equals(url2.toURI())) {
                    throw new com.bumptech.glide.load.b("In re-direct loop");
                }
            } catch (URISyntaxException unused) {
            }
        }
        this.axX = this.axW.c(url);
        for (Map.Entry<String, String> entry : map.entrySet()) {
            this.axX.addRequestProperty(entry.getKey(), entry.getValue());
        }
        this.axX.setConnectTimeout(this.mD);
        this.axX.setReadTimeout(this.mD);
        this.axX.setUseCaches(false);
        this.axX.setDoInput(true);
        this.axX.setInstanceFollowRedirects(false);
        this.axX.connect();
        this.axY = this.axX.getInputStream();
        if (this.isCancelled) {
            return null;
        }
        int responseCode = this.axX.getResponseCode();
        if (ct(responseCode)) {
            return c(this.axX);
        }
        if (!cu(responseCode)) {
            if (responseCode == -1) {
                throw new com.bumptech.glide.load.b(responseCode);
            }
            throw new com.bumptech.glide.load.b(this.axX.getResponseMessage(), responseCode);
        }
        String headerField = this.axX.getHeaderField(HttpHeaders.LOCATION);
        if (TextUtils.isEmpty(headerField)) {
            throw new com.bumptech.glide.load.b("Received empty or null redirect url");
        }
        URL url3 = new URL(url, headerField);
        cleanup();
        return a(url3, i + 1, url, map);
    }

    private static boolean ct(int i) {
        return i / 100 == 2;
    }

    private static boolean cu(int i) {
        return i / 100 == 3;
    }

    private InputStream c(HttpURLConnection httpURLConnection) throws IOException {
        if (TextUtils.isEmpty(httpURLConnection.getContentEncoding())) {
            this.axY = rq.a(httpURLConnection.getInputStream(), httpURLConnection.getContentLength());
        } else {
            if (Log.isLoggable(TAG, 3)) {
                Log.d(TAG, "Got non empty content encoding: " + httpURLConnection.getContentEncoding());
            }
            this.axY = httpURLConnection.getInputStream();
        }
        return this.axY;
    }

    @Override // def.lr
    public void cleanup() {
        if (this.axY != null) {
            try {
                this.axY.close();
            } catch (IOException unused) {
            }
        }
        if (this.axX != null) {
            this.axX.disconnect();
        }
        this.axX = null;
    }

    @Override // def.lr
    public void cancel() {
        this.isCancelled = true;
    }

    @Override // def.lr
    @NonNull
    public Class<InputStream> wW() {
        return InputStream.class;
    }

    @Override // def.lr
    @NonNull
    public DataSource wX() {
        return DataSource.REMOTE;
    }

    /* compiled from: HttpUrlFetcher.java */
    private static class R implements ArchTaskExecutor {
        a() {
        }

        @Override // def.lx.b
        public HttpURLConnection c(URL url) throws IOException {
            return (HttpURLConnection) url.openConnection();
        }
    }
}
