/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.buz
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/buz.smali
 * ========================================================================= */
package def;

import java.util.ArrayList;

/* loaded from: classes3.dex */
public class buz implements buv {
    ArrayList a = null;

    public void addParamDefFloat_TestImpl(buy buyVar) {
        this.a.add(buyVar);
    }

    public ArrayList getParamDefFloatList() {
        return this.a;
    }

    public void initDirect() {
        this.a = new ArrayList();
    }

    @Override // def.buv
    public void readV2(but butVar) {
        this.a = (ArrayList) butVar.aLO();
    }
}
