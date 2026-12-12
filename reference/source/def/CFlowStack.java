/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.cgr
 * 原始类名 : CFlowStack
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/cgr.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import com.tencent.sonic.sdk.SonicSession;
import java.util.Stack;

/* compiled from: CFlowStack.java */
/* loaded from: classes3.dex */
public class CFlowStack {
    private static cgx ebh;
    private cgw ebj = ebh.aXd();

    static {
        aWS();
    }

    private Stack aWU() {
        return this.ebj.aWU();
    }

    public void push(Object obj) {
        aWU().push(obj);
    }

    public void dJ(Object obj) {
        aWU().push(new CFlow(obj));
    }

    public void aj(Object[] objArr) {
        aWU().push(new CFlowPlusState(objArr));
    }

    public void aTc() {
        Stack aWU = aWU();
        aWU.pop();
        if (aWU.isEmpty()) {
            this.ebj.aXc();
        }
    }

    public Object peek() {
        Stack aWU = aWU();
        if (aWU.isEmpty()) {
            throw new NoAspectBoundException();
        }
        return aWU.peek();
    }

    public Object get(int i) {
        cgn aWW = aWW();
        if (aWW == null) {
            return null;
        }
        return aWW.get(i);
    }

    public Object aWV() {
        cgn aWW = aWW();
        if (aWW != null) {
            return aWW.aWK();
        }
        throw new NoAspectBoundException();
    }

    public cgn aWW() {
        Stack aWU = aWU();
        if (aWU.isEmpty()) {
            return null;
        }
        return (cgn) aWU.peek();
    }

    public cgn aWX() {
        Stack aWU = aWU();
        if (aWU.isEmpty()) {
            return null;
        }
        return (cgn) aWU.elementAt(0);
    }

    public boolean isValid() {
        return !aWU().isEmpty();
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
