/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cgp
 * 原始类名 : CFlowCounter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cgp.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.tencent.sonic.sdk.SonicSession;

/* compiled from: CFlowCounter.java */
/* loaded from: classes3.dex */
public class CFlowCounter {
    private static cgx ebh;
    private cgu ebi = ebh.aXe();

    static {
        aWS();
    }

    public void aWO() {
        this.ebi.aWO();
    }

    public void aWP() {
        this.ebi.aWP();
        if (this.ebi.aWZ()) {
            return;
        }
        this.ebi.aXa();
    }

    public boolean isValid() {
        return this.ebi.aWZ();
    }

    private static cgx aWQ() {
        return new ThreadStackFactoryImpl();
    }

    private static cgx aWR() {
        return new ThreadStackFactoryImpl11();
    }

    private static void aWS() {
        String aU = aU("aspectj.runtime.cflowstack.usethreadlocal", "unspecified");
        boolean z = false;
        if (!aU.equals("unspecified") ? aU.equals(beo.cMu) || aU.equals(SonicSession.OFFLINE_MODE_TRUE) : System.getProperty("java.class.version", "0.0").compareTo("46.0") >= 0) {
            z = true;
        }
        if (z) {
            ebh = aWQ();
        } else {
            ebh = aWR();
        }
    }

    private static String aU(String str, String str2) {
        try {
            return System.getProperty(str, str2);
        } catch (SecurityException unused) {
            return str2;
        }
    }

    public static String aWT() {
        return ebh.getClass().getName();
    }
}
