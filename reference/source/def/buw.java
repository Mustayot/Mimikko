/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.buw
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/buw.smali
 * ========================================================================= */
package def;

import java.util.ArrayList;

/* loaded from: classes3.dex */
public class buw implements buv {
    static int a;
    buz b = null;
    ArrayList c = null;
    int d = 400;
    int e = 400;

    public buw() {
        a++;
    }

    public void addPartsData(bux buxVar) {
        this.c.add(buxVar);
    }

    public float getCanvasHeight() {
        return this.e;
    }

    public float getCanvasWidth() {
        return this.d;
    }

    public buz getParamDefSet() {
        return this.b;
    }

    public ArrayList getPartsDataList() {
        return this.c;
    }

    public void initDirect() {
        if (this.b == null) {
            this.b = new buz();
        }
        if (this.c == null) {
            this.c = new ArrayList();
        }
    }

    @Override // def.buv
    public void readV2(but butVar) {
        this.b = (buz) butVar.aLO();
        this.c = (ArrayList) butVar.aLO();
        this.d = butVar.e();
        this.e = butVar.e();
    }
}
