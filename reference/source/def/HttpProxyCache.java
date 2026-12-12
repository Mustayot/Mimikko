/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.xi
 * 原始类名 : HttpProxyCache
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/xi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.text.TextUtils;
import java.io.BufferedOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.net.Socket;
import java.util.Locale;

/* compiled from: HttpProxyCache.java */
/* loaded from: classes.dex */
class HttpProxyCache extends ProxyCache {
    private static final float aPY = 0.2f;
    private final xl aPZ;
    private final xy aQa;
    private xf aQb;

    public xi(xl xlVar, xy xyVar) {
        super(xlVar, xyVar);
        this.aQa = xyVar;
        this.aPZ = xlVar;
    }

    public void a(xf xfVar) {
        this.aQb = xfVar;
    }

    public void a(xh xhVar, Socket socket) throws IOException, xr {
        BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(socket.getOutputStream());
        bufferedOutputStream.write(b(xhVar).getBytes("UTF-8"));
        long j = xhVar.aPW;
        if (a(xhVar)) {
            a(bufferedOutputStream, j);
        } else {
            b(bufferedOutputStream, j);
        }
    }

    private boolean a(xh xhVar) throws ProxyCacheException {
        long length = this.aPZ.length();
        return (((length > 0L ? 1 : (length == 0L ? 0 : -1)) > 0) && xhVar.aPX && ((float) xhVar.aPW) > ((float) this.aQa.Gg()) + (((float) length) * 0.2f)) ? false : true;
    }

    private String b(xh xhVar) throws IOException, xr {
        String Gq = this.aPZ.Gq();
        boolean z = !TextUtils.isEmpty(Gq);
        long Gg = this.aQa.isCompleted() ? this.aQa.Gg() : this.aPZ.length();
        boolean z2 = Gg >= 0;
        long j = xhVar.aPX ? Gg - xhVar.aPW : Gg;
        boolean z3 = z2 && xhVar.aPX;
        StringBuilder sb = new StringBuilder();
        sb.append(xhVar.aPX ? "HTTP/1.1 206 PARTIAL CONTENT\n" : "HTTP/1.1 200 OK\n");
        sb.append("Accept-Ranges: bytes\n");
        sb.append(z2 ? format("Content-Length: %d\n", Long.valueOf(j)) : "");
        sb.append(z3 ? format("Content-Range: bytes %d-%d/%d\n", Long.valueOf(xhVar.aPW), Long.valueOf(Gg - 1), Long.valueOf(Gg)) : "");
        sb.append(z ? format("Content-Type: %s\n", Gq) : "");
        sb.append("\n");
        return sb.toString();
    }

    private void a(OutputStream outputStream, long j) throws ProxyCacheException, IOException {
        byte[] bArr = new byte[8192];
        while (true) {
            int a = a(bArr, j, bArr.length);
            if (a != -1) {
                outputStream.write(bArr, 0, a);
                j += a;
            } else {
                outputStream.flush();
                return;
            }
        }
    }

    private void b(OutputStream outputStream, long j) throws ProxyCacheException, IOException {
        xl xlVar = new HttpUrlSource(this.aPZ);
        try {
            xlVar.aP((int) j);
            byte[] bArr = new byte[8192];
            while (true) {
                int read = xlVar.read(bArr);
                if (read != -1) {
                    outputStream.write(bArr, 0, read);
                } else {
                    outputStream.flush();
                    return;
                }
            }
        } finally {
            xlVar.close();
        }
    }

    private String format(String str, Object... objArr) {
        return String.format(Locale.US, str, objArr);
    }

    @Override // def.xq
    protected void ey(int i) {
        if (this.aQb != null) {
            this.aQb.a(this.aQa.file, this.aPZ.getUrl(), i);
        }
    }
}
