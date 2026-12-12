/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aod
 * 原始类名 : ConnectTask
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aod.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.text.TextUtils;
import com.liulishuo.filedownloader.model.FileDownloadHeader;
import def.ConnectionProfile;
import java.io.IOException;
import java.net.ProtocolException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* compiled from: ConnectTask.java */
/* loaded from: classes3.dex */
public class ConnectTask {
    final int bxC;
    final FileDownloadHeader bxD;
    private aoe bxE;
    private Map<String, List<String>> bxF;
    private List<String> bxG;
    private String etag;
    final String url;

    private aod(aoe aoeVar, int i, String str, String str2, FileDownloadHeader fileDownloadHeader) {
        this.bxC = i;
        this.url = str;
        this.etag = str2;
        this.bxD = fileDownloadHeader;
        this.bxE = aoeVar;
    }

    void bH(long j) {
        if (j == this.bxE.bxL) {
            apc.d(this, "no data download, no need to update", new Object[0]);
            return;
        }
        this.bxE = aoe.a.a(this.bxE.bxK, j, this.bxE.bxM, this.bxE.contentLength - (j - this.bxE.bxL));
        if (apc.bBo) {
            apc.b(this, "after update profile:%s", this.bxE);
        }
    }

    anv TH() throws IOException, IllegalAccessException {
        anv dy = aof.TO().dy(this.url);
        a(dy);
        b(dy);
        c(dy);
        this.bxF = dy.Tz();
        if (apc.bBo) {
            apc.c(this, "<---- %s request header %s", Integer.valueOf(this.bxC), this.bxF);
        }
        dy.execute();
        this.bxG = new ArrayList();
        anv a2 = anx.a(this.bxF, dy, this.bxG);
        if (apc.bBo) {
            apc.c(this, "----> %s response header %s", Integer.valueOf(this.bxC), a2.getResponseHeaderFields());
        }
        return a2;
    }

    private void a(anv anvVar) {
        HashMap<String, List<String>> headers;
        if (this.bxD == null || (headers = this.bxD.getHeaders()) == null) {
            return;
        }
        if (apc.bBo) {
            apc.e(this, "%d add outside header: %s", Integer.valueOf(this.bxC), headers);
        }
        for (Map.Entry<String, List<String>> entry : headers.entrySet()) {
            String key = entry.getKey();
            List<String> value = entry.getValue();
            if (value != null) {
                Iterator<String> it = value.iterator();
                while (it.hasNext()) {
                    anvVar.addHeader(key, it.next());
                }
            }
        }
    }

    private void b(anv anvVar) throws ProtocolException {
        if (anvVar.e(this.etag, this.bxE.bxK)) {
            return;
        }
        if (!TextUtils.isEmpty(this.etag)) {
            anvVar.addHeader("If-Match", this.etag);
        }
        this.bxE.d(anvVar);
    }

    private void c(anv anvVar) {
        if (this.bxD == null || this.bxD.getHeaders().get("User-Agent") == null) {
            anvVar.addHeader("User-Agent", apf.VH());
        }
    }

    boolean TI() {
        return this.bxE.bxL > 0;
    }

    String TJ() {
        if (this.bxG == null || this.bxG.isEmpty()) {
            return null;
        }
        return this.bxG.get(this.bxG.size() - 1);
    }

    public Map<String, List<String>> getRequestHeader() {
        return this.bxF;
    }

    public aoe TK() {
        return this.bxE;
    }

    public void a(aoe aoeVar, String str) throws ArchTaskExecutor {
        if (aoeVar == null) {
            throw new IllegalArgumentException();
        }
        this.bxE = aoeVar;
        this.etag = str;
        throw new ArchTaskExecutor();
    }

    /* compiled from: ConnectTask.java */
    class ArchTaskExecutor extends Throwable {
        b() {
        }
    }

    /* compiled from: ConnectTask.java */
    static class R {
        private FileDownloadHeader bxD;
        private Integer bxH;
        private aoe bxI;
        private String etag;
        private String url;

        a() {
        }

        public a iw(int i) {
            this.bxH = Integer.valueOf(i);
            return this;
        }

        public a dw(String str) {
            this.url = str;
            return this;
        }

        public a dx(String str) {
            this.etag = str;
            return this;
        }

        public a a(FileDownloadHeader fileDownloadHeader) {
            this.bxD = fileDownloadHeader;
            return this;
        }

        public a a(aoe aoeVar) {
            this.bxI = aoeVar;
            return this;
        }

        aod TL() {
            if (this.bxH == null || this.bxI == null || this.url == null) {
                throw new IllegalArgumentException();
            }
            return new ConnectTask(this.bxI, this.bxH.intValue(), this.url, this.etag, this.bxD);
        }
    }
}
