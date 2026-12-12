/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.nw
 * 原始类名 : GlideUrl
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/nw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.net.Uri;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.text.TextUtils;
import java.net.MalformedURLException;
import java.net.URL;
import java.security.MessageDigest;
import java.util.Map;

/* compiled from: GlideUrl.java */
/* loaded from: classes.dex */
public class GlideUrl implements com.bumptech.glide.load.d {
    private static final String aDw = "@#&=*+-_.,:!?()/~'%;$";

    @Nullable
    private URL aDA;

    @Nullable
    private volatile byte[] aDB;
    private final nx aDx;

    @Nullable
    private final String aDy;

    @Nullable
    private String aDz;
    private int hashCode;

    @Nullable
    private final URL url;

    public nw(URL url) {
        this(url, nx.aDD);
    }

    public nw(String str) {
        this(str, nx.aDD);
    }

    public nw(URL url, nx nxVar) {
        this.url = (URL) rx.checkNotNull(url);
        this.aDy = null;
        this.aDx = (nx) rx.checkNotNull(nxVar);
    }

    public nw(String str, nx nxVar) {
        this.url = null;
        this.aDy = rx.bg(str);
        this.aDx = (nx) rx.checkNotNull(nxVar);
    }

    public URL toURL() throws MalformedURLException {
        return yN();
    }

    private URL yN() throws MalformedURLException {
        if (this.aDA == null) {
            this.aDA = new URL(yP());
        }
        return this.aDA;
    }

    public String yO() {
        return yP();
    }

    private String yP() {
        if (TextUtils.isEmpty(this.aDz)) {
            String str = this.aDy;
            if (TextUtils.isEmpty(str)) {
                str = ((URL) rx.checkNotNull(this.url)).toString();
            }
            this.aDz = Uri.encode(str, aDw);
        }
        return this.aDz;
    }

    public Map<String, String> getHeaders() {
        return this.aDx.getHeaders();
    }

    public String yQ() {
        return this.aDy != null ? this.aDy : ((URL) rx.checkNotNull(this.url)).toString();
    }

    public String toString() {
        return yQ();
    }

    @Override // com.bumptech.glide.load.d
    public void a(@NonNull MessageDigest messageDigest) {
        messageDigest.update(yR());
    }

    private byte[] yR() {
        if (this.aDB == null) {
            this.aDB = yQ().getBytes(axE);
        }
        return this.aDB;
    }

    @Override // com.bumptech.glide.load.d
    public boolean equals(Object obj) {
        if (!(obj instanceof GlideUrl)) {
            return false;
        }
        nw nwVar = (nw) obj;
        return yQ().equals(nwVar.yQ()) && this.aDx.equals(nwVar.aDx);
    }

    @Override // com.bumptech.glide.load.d
    public int hashCode() {
        if (this.hashCode == 0) {
            this.hashCode = yQ().hashCode();
            this.hashCode = (this.hashCode * 31) + this.aDx.hashCode();
        }
        return this.hashCode;
    }
}
