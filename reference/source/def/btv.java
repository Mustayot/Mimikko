/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.btv
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/btv.smali
 * ========================================================================= */
package def;

import java.util.ArrayList;

/* loaded from: classes3.dex */
public class btv implements buv {
    static int d;
    bus a = null;
    ArrayList b = null;
    ArrayList c = null;

    public btv() {
        d++;
    }

    public ArrayList a() {
        return this.b;
    }

    public void a(bux buxVar) {
        buxVar.setBaseData(this.b);
        buxVar.setDrawData(this.c);
        this.b = null;
        this.c = null;
    }

    public ArrayList b() {
        return this.c;
    }

    @Override // def.buv
    public void readV2(but butVar) {
        this.a = (bus) butVar.aLO();
        this.c = (ArrayList) butVar.aLO();
        this.b = (ArrayList) butVar.aLO();
    }
}
