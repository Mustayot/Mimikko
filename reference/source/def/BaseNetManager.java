/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aqq
 * 原始类名 : BaseNetManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aqq.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.text.TextUtils;
import java.util.Map;

/* compiled from: BaseNetManager.java */
/* loaded from: classes3.dex */
public final class BaseNetManager {
    private static aqq bCK;

    public static aqq VQ() {
        if (bCK == null) {
            bCK = new BaseNetManager();
        }
        return bCK;
    }

    /* JADX WARN: Removed duplicated region for block: B:27:0x0071 A[Catch: Throwable -> 0x008a, asq -> 0x0096, TryCatch #2 {asq -> 0x0096, Throwable -> 0x008a, blocks: (B:3:0x0002, B:5:0x0008, B:7:0x0014, B:10:0x001c, B:12:0x002b, B:15:0x002f, B:17:0x003a, B:18:0x0056, B:20:0x0060, B:22:0x0075, B:25:0x0063, B:27:0x0071, B:28:0x0035, B:29:0x001a, B:30:0x007a, B:31:0x0081, B:32:0x0082, B:33:0x0089), top: B:1:0x0000 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final aqw a(aqv aqvVar, boolean z) throws AMapCoreException {
        String b;
        byte[] d;
        String a;
        Map<String, String> c;
        try {
            if (aqvVar == null) {
                throw new AMapCoreException("requeust is null");
            }
            if (aqvVar.b() == null || "".equals(aqvVar.b())) {
                throw new AMapCoreException("request url is empty");
            }
            aqt aqtVar = new HttpUrlUtil(aqvVar.c, aqvVar.d, aqvVar.bDr == null ? null : aqvVar.bDr, z);
            byte[] d2 = aqvVar.d();
            if (d2 != null && d2.length != 0 && (c = aqvVar.c()) != null) {
                String a2 = aqt.a(c);
                StringBuffer stringBuffer = new StringBuffer();
                stringBuffer.append(aqvVar.b());
                stringBuffer.append("?");
                stringBuffer.append(a2);
                b = stringBuffer.toString();
                Map<String, String> a3 = aqvVar.a();
                d = aqvVar.d();
                if (d != null || d.length == 0) {
                    a = aqt.a(aqvVar.c());
                    if (!TextUtils.isEmpty(a)) {
                        d = asy.a(a);
                    }
                }
                return aqtVar.a(b, a3, d);
            }
            b = aqvVar.b();
            Map<String, String> a32 = aqvVar.a();
            d = aqvVar.d();
            if (d != null) {
            }
            a = aqt.a(aqvVar.c());
            if (!TextUtils.isEmpty(a)) {
            }
            return aqtVar.a(b, a32, d);
        } catch (asq e) {
            throw e;
        } catch (Throwable th) {
            th.printStackTrace();
            throw new AMapCoreException("未知的错误");
        }
    }

    public final byte[] a(aqv aqvVar) throws AMapCoreException {
        try {
            aqw a = a(aqvVar, false);
            if (a != null) {
                return a.a;
            }
            return null;
        } catch (asq e) {
            throw e;
        } catch (Throwable th) {
            atb.b(th, "BaseNetManager", "makeSyncPostRequest");
            throw new AMapCoreException("未知的错误");
        }
    }
}
