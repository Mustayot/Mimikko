/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.atd
 * 原始类名 : LogUpdateRequest
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/atd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.AuthConfigManager;
import java.util.HashMap;
import java.util.Map;

/* compiled from: LogUpdateRequest.java */
/* loaded from: classes3.dex */
public final class LogUpdateRequest extends Request {
    private byte[] a;
    private String b;

    public atd(byte[] bArr) {
        this.b = "1";
        this.a = (byte[]) bArr.clone();
    }

    public atd(byte[] bArr, String str) {
        this.b = "1";
        this.a = (byte[]) bArr.clone();
        this.b = str;
    }

    @Override // def.aqv
    public final Map<String, String> a() {
        HashMap hashMap = new HashMap();
        hashMap.put("Content-Type", "application/zip");
        hashMap.put("Content-Length", String.valueOf(this.a.length));
        return hashMap;
    }

    @Override // def.aqv
    public final String b() {
        String str = asz.b;
        byte[] a = asy.a(asz.a);
        byte[] bArr = new byte[a.length + 50];
        System.arraycopy(this.a, 0, bArr, 0, 50);
        System.arraycopy(a, 0, bArr, 50, a.length);
        return String.format(str, "1", this.b, "1", "open", ass.b.a(bArr));
    }

    @Override // def.aqv
    public final Map<String, String> c() {
        return null;
    }

    @Override // def.aqv
    public final byte[] d() {
        return this.a;
    }
}
