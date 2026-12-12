/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aue
 * 原始类名 : PlatformManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aue.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.io.InputStream;
import javax.microedition.khronos.opengles.GL10;
import ObjIntConsumer.live2d.ALive2DModel;

/* compiled from: PlatformManager.java */
/* loaded from: classes3.dex */
public class PlatformManager implements com.mimikko.live2d.framework.b {
    public static final String TAG = "Live2D App";
    private GL10 bPu;

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0 */
    /* JADX WARN: Type inference failed for: r0v1, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r0v3 */
    /* JADX WARN: Type inference failed for: r4v2 */
    /* JADX WARN: Type inference failed for: r4v6, types: [java.io.Closeable] */
    /* JADX WARN: Type inference failed for: r4v9, types: [java.io.Closeable, java.io.InputStream] */
    @Override // com.mimikko.live2d.framework.b
    public byte[] eJ(String str) {
        ?? r4;
        ?? r0 = null;
        byte[] bArr = null;
        try {
            try {
                r4 = auc.Yt().D(auh.open(str));
                try {
                    byte[] w = aum.w(r4);
                    aum.b(r4);
                    bArr = w;
                    str = r4;
                } catch (Exception e) {
                    e = e;
                    e.printStackTrace();
                    aum.b(r4);
                    str = r4;
                    return bArr;
                }
            } catch (Throwable th) {
                r0 = str;
                th = th;
                aum.b(r0);
                throw th;
            }
        } catch (Exception e2) {
            e = e2;
            r4 = 0;
        } catch (Throwable th2) {
            th = th2;
            aum.b(r0);
            throw th;
        }
        return bArr;
    }

    @Override // com.mimikko.live2d.framework.b
    public String eK(String str) {
        Throwable th;
        InputStream inputStream;
        try {
            inputStream = auh.open(str);
            try {
                try {
                    String obj = inputStream.toString();
                    aum.b(inputStream);
                    return obj;
                } catch (IOException e) {
                    e = e;
                    e.printStackTrace();
                    aum.b(inputStream);
                    return null;
                }
            } catch (Throwable th2) {
                th = th2;
                aum.b(inputStream);
                throw th;
            }
        } catch (IOException e2) {
            e = e2;
            inputStream = null;
        } catch (Throwable th3) {
            th = th3;
            inputStream = null;
            aum.b(inputStream);
            throw th;
        }
    }

    @Override // com.mimikko.live2d.framework.b
    public void a(ALive2DModel aLive2DModel, int i, String str) {
        try {
            InputStream open = auh.open(str);
            ((btw) aLive2DModel).co(i, aui.a(this.bPu, open, true));
            open.close();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    @Override // com.mimikko.live2d.framework.b
    public void log(String str) {
        bgl.i(TAG, str);
    }

    public void d(GL10 gl10) {
        this.bPu = gl10;
    }

    @Override // com.mimikko.live2d.framework.b
    public ALive2DModel eL(String str) {
        return btw.ag(eJ(str));
    }
}
