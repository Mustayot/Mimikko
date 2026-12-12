/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aqr
 * 原始类名 : BinaryRequest
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aqr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import def.AuthConfigManager;
import java.io.ByteArrayOutputStream;
import java.util.HashMap;
import java.util.Map;

/* compiled from: BinaryRequest.java */
/* loaded from: classes3.dex */
public abstract class BinaryRequest extends Request {
    protected Context a;
    protected ast bCr;

    public aqr(Context context, ast astVar) {
        if (context != null) {
            this.a = context.getApplicationContext();
        }
        this.bCr = astVar;
    }

    private static byte[] VR() {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            try {
                byteArrayOutputStream.write(asy.a("PANDORA$"));
                byteArrayOutputStream.write(new byte[]{1});
                byteArrayOutputStream.write(new byte[]{0});
                return byteArrayOutputStream.toByteArray();
            } catch (Throwable th) {
                atb.b(th, "BinaryRequest", "getBinaryHead");
                try {
                    byteArrayOutputStream.close();
                    return null;
                } catch (Throwable th2) {
                    atb.b(th2, "BinaryRequest", "getBinaryHead");
                    return null;
                }
            }
        } finally {
            try {
                byteArrayOutputStream.close();
            } catch (Throwable th3) {
                atb.b(th3, "BinaryRequest", "getBinaryHead");
            }
        }
    }

    private byte[] VS() {
        byte[] bArr;
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            try {
                byteArrayOutputStream.write(new byte[]{3});
                if (f()) {
                    bArr = ass.b.f(this.a, false);
                    byteArrayOutputStream.write(a(bArr));
                } else {
                    bArr = new byte[]{0, 0};
                }
                byteArrayOutputStream.write(bArr);
                byte[] a = asy.a(e());
                if (a == null || a.length <= 0) {
                    a = new byte[]{0, 0};
                } else {
                    byteArrayOutputStream.write(a(a));
                }
                byteArrayOutputStream.write(a);
                byte[] a2 = asy.a(g());
                if (a2 == null || a2.length <= 0) {
                    a2 = new byte[]{0, 0};
                } else {
                    byteArrayOutputStream.write(a(a2));
                }
                byteArrayOutputStream.write(a2);
                return byteArrayOutputStream.toByteArray();
            } catch (Throwable th) {
                atb.b(th, "BinaryRequest", "getPublicData");
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th2) {
                    atb.b(th2, "BinaryRequest", "getRequestEncryptData");
                }
                return new byte[]{0};
            }
        } finally {
            try {
                byteArrayOutputStream.close();
            } catch (Throwable th3) {
                atb.b(th3, "BinaryRequest", "getRequestEncryptData");
            }
        }
    }

    private byte[] VT() {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            try {
                byte[] VV = VV();
                if (VV != null && VV.length != 0) {
                    byteArrayOutputStream.write(new byte[]{1});
                    byteArrayOutputStream.write(a(VV));
                    byteArrayOutputStream.write(VV);
                    return byteArrayOutputStream.toByteArray();
                }
                byteArrayOutputStream.write(new byte[]{0});
                byte[] byteArray = byteArrayOutputStream.toByteArray();
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th) {
                    atb.b(th, "BinaryRequest", "getRequestRawData");
                }
                return byteArray;
            } catch (Throwable th2) {
                atb.b(th2, "BinaryRequest", "getRequestRawData");
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th3) {
                    atb.b(th3, "BinaryRequest", "getRequestRawData");
                }
                return new byte[]{0};
            }
        } finally {
            try {
                byteArrayOutputStream.close();
            } catch (Throwable th4) {
                atb.b(th4, "BinaryRequest", "getRequestRawData");
            }
        }
    }

    private byte[] VU() {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            try {
                byte[] VW = VW();
                if (VW != null && VW.length != 0) {
                    byteArrayOutputStream.write(new byte[]{1});
                    byte[] b = ass.b.b(this.a, VW);
                    byteArrayOutputStream.write(a(b));
                    byteArrayOutputStream.write(b);
                    return byteArrayOutputStream.toByteArray();
                }
                byteArrayOutputStream.write(new byte[]{0});
                byte[] byteArray = byteArrayOutputStream.toByteArray();
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th) {
                    atb.b(th, "BinaryRequest", "getRequestEncryptData");
                }
                return byteArray;
            } finally {
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th2) {
                    atb.b(th2, "BinaryRequest", "getRequestEncryptData");
                }
            }
        } catch (Throwable th3) {
            atb.b(th3, "BinaryRequest", "getRequestEncryptData");
            try {
                byteArrayOutputStream.close();
            } catch (Throwable th4) {
                atb.b(th4, "BinaryRequest", "getRequestEncryptData");
            }
            return new byte[]{0};
        }
    }

    protected static byte[] a(byte[] bArr) {
        int length = bArr.length;
        return new byte[]{(byte) (length / 256), (byte) (length % 256)};
    }

    public abstract byte[] VV();

    public abstract byte[] VW();

    @Override // def.aqv
    public Map<String, String> c() {
        String f = asr.f(this.a);
        String a = ass.b.a();
        String a2 = ass.b.a(this.a, a, "key=" + f);
        HashMap hashMap = new HashMap();
        hashMap.put("ts", a);
        hashMap.put("key", f);
        hashMap.put("scode", a2);
        return hashMap;
    }

    @Override // def.aqv
    public final byte[] d() {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        try {
            try {
                byteArrayOutputStream.write(VR());
                byteArrayOutputStream.write(VS());
                byteArrayOutputStream.write(VT());
                byteArrayOutputStream.write(VU());
                return byteArrayOutputStream.toByteArray();
            } finally {
                try {
                    byteArrayOutputStream.close();
                } catch (Throwable th) {
                    atb.b(th, "BinaryRequest", "getEntityBytes");
                }
            }
        } catch (Throwable th2) {
            atb.b(th2, "BinaryRequest", "getEntityBytes");
            try {
                byteArrayOutputStream.close();
                return null;
            } catch (Throwable th3) {
                atb.b(th3, "BinaryRequest", "getEntityBytes");
                return null;
            }
        }
    }

    protected String e() {
        return "2.1";
    }

    public boolean f() {
        return true;
    }

    public String g() {
        return String.format("platform=Android&sdkversion=%s&product=%s", this.bCr.c(), this.bCr.a());
    }
}
