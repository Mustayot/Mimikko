/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.anw
 * 原始类名 : FileDownloadUrlConnection
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/anw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.FileDownloadHelper;
import java.io.IOException;
import java.io.InputStream;
import java.net.HttpURLConnection;
import java.net.ProtocolException;
import java.net.Proxy;
import java.net.URL;
import java.net.URLConnection;
import java.util.List;
import java.util.Map;

/* compiled from: FileDownloadUrlConnection.java */
/* loaded from: classes3.dex */
public class FileDownloadUrlConnection implements FileDownloadConnection {
    protected URLConnection bxa;

    @Override // def.anv
    public boolean e(String str, long j) {
        return false;
    }

    public anw(String str, a aVar) throws IOException {
        this(new URL(str), aVar);
    }

    public anw(URL url, a aVar) throws IOException {
        if (aVar == null || aVar.bxb == null) {
            this.bxa = url.openConnection();
        } else {
            this.bxa = url.openConnection(aVar.bxb);
        }
        if (aVar != null) {
            if (aVar.bxc != null) {
                this.bxa.setReadTimeout(aVar.bxc.intValue());
            }
            if (aVar.bxd != null) {
                this.bxa.setConnectTimeout(aVar.bxd.intValue());
            }
        }
    }

    public anw(String str) throws IOException {
        this(str, (a) null);
    }

    @Override // def.anv
    public void addHeader(String str, String str2) {
        this.bxa.addRequestProperty(str, str2);
    }

    @Override // def.anv
    public InputStream getInputStream() throws IOException {
        return this.bxa.getInputStream();
    }

    @Override // def.anv
    public Map<String, List<String>> Tz() {
        return this.bxa.getRequestProperties();
    }

    @Override // def.anv
    public Map<String, List<String>> getResponseHeaderFields() {
        return this.bxa.getHeaderFields();
    }

    @Override // def.anv
    public String getResponseHeaderField(String str) {
        return this.bxa.getHeaderField(str);
    }

    @Override // def.anv
    public boolean du(String str) throws ProtocolException {
        if (!(this.bxa instanceof HttpURLConnection)) {
            return false;
        }
        ((HttpURLConnection) this.bxa).setRequestMethod(str);
        return true;
    }

    @Override // def.anv
    public void execute() throws IOException {
        this.bxa.connect();
    }

    @Override // def.anv
    public int getResponseCode() throws IOException {
        if (this.bxa instanceof HttpURLConnection) {
            return ((HttpURLConnection) this.bxa).getResponseCode();
        }
        return 0;
    }

    @Override // def.anv
    public void TA() {
        try {
            this.bxa.getInputStream().close();
        } catch (IOException unused) {
        }
    }

    /* compiled from: FileDownloadUrlConnection.java */
    public static class ArchTaskExecutor implements FileDownloadHelper.b {
        private final a bxe;

        public b() {
            this(null);
        }

        public b(a aVar) {
            this.bxe = aVar;
        }

        anv e(URL url) throws IOException {
            return new FileDownloadUrlConnection(url, this.bxe);
        }

        @Override // def.apb.b
        public anv dv(String str) throws IOException {
            return new FileDownloadUrlConnection(str, this.bxe);
        }
    }

    /* compiled from: FileDownloadUrlConnection.java */
    public static class R {
        private Proxy bxb;
        private Integer bxc;
        private Integer bxd;

        public a a(Proxy proxy) {
            this.bxb = proxy;
            return this;
        }

        public a il(int i) {
            this.bxc = Integer.valueOf(i);
            return this;
        }

        public a im(int i) {
            this.bxd = Integer.valueOf(i);
            return this;
        }
    }
}
