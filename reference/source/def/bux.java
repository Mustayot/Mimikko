/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bux
 * 原始类名 : ** 无法还原 **（该类的 .source 不是有效 Java 类名：(empty)）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bux.smali
 * ========================================================================= */
package def;

import java.util.ArrayList;

/* loaded from: classes3.dex */
public class bux implements buv {
    static int a;
    boolean b = true;
    boolean c = false;
    bus d = null;
    ArrayList e = null;
    ArrayList f = null;

    public class a extends bui {
        float a;
        bux dMD;

        public a(bux buxVar) {
            this.dMD = buxVar;
        }

        public float aLP() {
            return this.a;
        }

        public void bA(float f) {
            this.a = f;
        }
    }

    public bux() {
        a++;
    }

    public void addBaseData(buc bucVar) {
        if (this.e == null) {
            throw new RuntimeException("baseDataList not initialized@addBaseData");
        }
        this.e.add(bucVar);
    }

    public void addDrawData(buk bukVar) {
        if (this.f == null) {
            throw new RuntimeException("drawDataList not initialized@addDrawData");
        }
        this.f.add(bukVar);
    }

    public ArrayList getBaseData() {
        return this.e;
    }

    public ArrayList getDrawData() {
        return this.f;
    }

    public bus getPartsDataID() {
        return this.d;
    }

    public bus getPartsID() {
        return this.d;
    }

    public a init(jp.live2d.b bVar) {
        a aVar = new a(this);
        aVar.bA(isVisible() ? 1.0f : 0.0f);
        return aVar;
    }

    public void initDirect() {
        this.e = new ArrayList();
        this.f = new ArrayList();
    }

    public boolean isLocked() {
        return this.c;
    }

    public boolean isVisible() {
        return this.b;
    }

    @Override // def.buv
    public void readV2(but butVar) {
        this.c = butVar.Wx();
        this.b = butVar.Wx();
        this.d = (bus) butVar.aLO();
        this.e = (ArrayList) butVar.aLO();
        this.f = (ArrayList) butVar.aLO();
    }

    public void setBaseData(ArrayList arrayList) {
        this.e = arrayList;
    }

    public void setDrawData(ArrayList arrayList) {
        this.f = arrayList;
    }

    public void setLocked(boolean z) {
        this.c = z;
    }

    public void setPartsDataID(bus busVar) {
        this.d = busVar;
    }

    public void setPartsID(bus busVar) {
        this.d = busVar;
    }

    public void setVisible(boolean z) {
        this.b = z;
    }
}
