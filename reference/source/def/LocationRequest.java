/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.arw
 * 原始类名 : LocationRequest
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/arw.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.Map;

/* compiled from: LocationRequest.java */
/* loaded from: classes3.dex */
public final class LocationRequest extends BinaryRequest {
    Map<String, String> f;
    String g;
    byte[] h;
    boolean i;
    String j;
    Map<String, String> k;
    private byte[] l;

    public arw(Context context, ast astVar) {
        super(context, astVar);
        this.f = null;
        this.g = "";
        this.h = null;
        this.l = null;
        this.i = false;
        this.j = null;
        this.k = null;
    }

    @Override // def.aqr
    public final byte[] VV() {
        return this.h;
    }

    @Override // def.aqr
    public final byte[] VW() {
        return this.l;
    }

    @Override // def.aqv
    public final Map<String, String> a() {
        return this.f;
    }

    @Override // def.aqv
    public final String b() {
        return this.g;
    }

    public final void b(byte[] bArr) {
        ByteArrayOutputStream byteArrayOutputStream;
        ByteArrayOutputStream byteArrayOutputStream2 = null;
        try {
            try {
                byteArrayOutputStream = new ByteArrayOutputStream();
                if (bArr != null) {
                    try {
                        try {
                            byteArrayOutputStream.write(a(bArr));
                            byteArrayOutputStream.write(bArr);
                        } catch (IOException unused) {
                        }
                    } catch (Throwable th) {
                        th = th;
                        byteArrayOutputStream2 = byteArrayOutputStream;
                        th.printStackTrace();
                        if (byteArrayOutputStream2 != null) {
                            try {
                                byteArrayOutputStream2.close();
                                return;
                            } catch (IOException e) {
                                e.printStackTrace();
                                return;
                            }
                        }
                        return;
                    }
                }
                this.l = byteArrayOutputStream.toByteArray();
                try {
                    byteArrayOutputStream.close();
                } catch (IOException e2) {
                    e2.printStackTrace();
                }
            } catch (Throwable th2) {
                th = th2;
            }
        } catch (Throwable th3) {
            th = th3;
            byteArrayOutputStream = byteArrayOutputStream2;
        }
    }

    @Override // def.aqr, def.aqv
    public final Map<String, String> c() {
        return this.k;
    }

    @Override // def.aqr
    public final boolean f() {
        return this.i;
    }

    @Override // def.aqr
    public final String g() {
        return this.j;
    }
}
