/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aqz
 * 原始类名 : StatisticsEntity
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aqz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.text.TextUtils;
import java.io.ByteArrayOutputStream;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;

/* compiled from: StatisticsEntity.java */
/* loaded from: classes3.dex */
public final class StatisticsEntity {
    private Context a;
    private String b;
    private String c;
    private String d;
    private String e;

    public aqz(Context context, String str, String str2, String str3) throws AMapCoreException {
        if (TextUtils.isEmpty(str3) || str3.length() > 256) {
            throw new AMapCoreException("无效的参数 - IllegalArgumentException");
        }
        this.a = context.getApplicationContext();
        this.c = str;
        this.d = str2;
        this.b = str3;
    }

    public final void a(String str) throws AMapCoreException {
        if (TextUtils.isEmpty(str) || str.length() > 65536) {
            throw new AMapCoreException("无效的参数 - IllegalArgumentException");
        }
        this.e = str;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v0 */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v15, types: [java.lang.CharSequence, java.lang.String] */
    /* JADX WARN: Type inference failed for: r2v23 */
    /* JADX WARN: Type inference failed for: r2v24 */
    /* JADX WARN: Type inference failed for: r2v25 */
    /* JADX WARN: Type inference failed for: r2v3 */
    public final byte[] a() {
        ByteArrayOutputStream byteArrayOutputStream;
        byte[] bArr;
        byte[] bArr2;
        byte b;
        byte[] bArr3 = new byte[0];
        ?? r2 = 0;
        ByteArrayOutputStream byteArrayOutputStream2 = null;
        try {
            try {
                byteArrayOutputStream = new ByteArrayOutputStream();
            } catch (Throwable th) {
                th = th;
                byteArrayOutputStream = r2;
            }
        } catch (Throwable th2) {
            th = th2;
        }
        try {
            asy.a(byteArrayOutputStream, this.c);
            asy.a(byteArrayOutputStream, this.d);
            asy.a(byteArrayOutputStream, this.b);
            asy.a(byteArrayOutputStream, String.valueOf(asv.cd(this.a)));
            new SimpleDateFormat("SSS").format(new Date());
            int i = Calendar.getInstance().get(14);
            byteArrayOutputStream.write(new byte[]{(byte) (i >>> 24), (byte) (i >> 16), (byte) (i >> 8), (byte) i});
            ?? r22 = this.e;
            if (TextUtils.isEmpty(r22)) {
                bArr2 = new byte[]{0, 0};
                b = r22;
            } else {
                int length = r22.length();
                byte b2 = (byte) (length / 256);
                byte b3 = (byte) (length % 256);
                bArr2 = new byte[]{b2, b3};
                b = b3;
            }
            byteArrayOutputStream.write(bArr2);
            byteArrayOutputStream.write(asy.a(this.e));
            bArr = byteArrayOutputStream.toByteArray();
            try {
                byteArrayOutputStream.close();
                r2 = b;
            } catch (Throwable th3) {
                th3.printStackTrace();
                r2 = b;
            }
        } catch (Throwable th4) {
            th = th4;
            byteArrayOutputStream2 = byteArrayOutputStream;
            atb.b(th, "StatisticsEntity", "toDatas");
            if (byteArrayOutputStream2 != null) {
                try {
                    byteArrayOutputStream2.close();
                } catch (Throwable th5) {
                    th5.printStackTrace();
                }
            }
            bArr = bArr3;
            r2 = byteArrayOutputStream2;
            return bArr;
        }
        return bArr;
    }
}
