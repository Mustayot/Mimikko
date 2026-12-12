/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.afz
 * 原始类名 : FontTableBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/afz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;
import java.nio.ByteBuffer;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

/* compiled from: FontTableBox.java */
/* loaded from: classes3.dex */
public class FontTableBox extends AbstractBox {
    public static final String TYPE = "ftab";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    List<a> aDZ;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("FontTableBox.java", afz.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getEntries", "com.googlecode.mp4parser.boxes.threegpp26245.FontTableBox", "", "", "", "java.util.List"), 52);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setEntries", "com.googlecode.mp4parser.boxes.threegpp26245.FontTableBox", "java.util.List", "entries", "", "void"), 56);
    }

    public afz() {
        super(TYPE);
        this.aDZ = new LinkedList();
    }

    @Override // def.aal
    protected long BS() {
        Iterator<a> it = this.aDZ.iterator();
        int i = 2;
        while (it.hasNext()) {
            i += it.next().getSize();
        }
        return i;
    }

    @Override // def.aal
    public void A(ByteBuffer byteBuffer) {
        int p = sm.p(byteBuffer);
        for (int i = 0; i < p; i++) {
            a aVar = new R();
            aVar.H(byteBuffer);
            this.aDZ.add(aVar);
        }
    }

    @Override // def.aal
    protected void B(ByteBuffer byteBuffer) {
        so.d(byteBuffer, this.aDZ.size());
        Iterator<a> it = this.aDZ.iterator();
        while (it.hasNext()) {
            it.next().B(byteBuffer);
        }
    }

    public List<a> Cg() {
        aau.JG().a(chf.a(aKo, this, this));
        return this.aDZ;
    }

    public void D(List<a> list) {
        aau.JG().a(chf.a(aKp, this, this, list));
        this.aDZ = list;
    }

    /* compiled from: FontTableBox.java */
    public static class R {
        int aOs;
        String bmo;

        public a() {
        }

        public a(int i, String str) {
            this.aOs = i;
            this.bmo = str;
        }

        public void H(ByteBuffer byteBuffer) {
            this.aOs = sm.p(byteBuffer);
            this.bmo = sm.a(byteBuffer, sm.r(byteBuffer));
        }

        public void B(ByteBuffer byteBuffer) {
            so.d(byteBuffer, this.aOs);
            so.f(byteBuffer, this.bmo.length());
            byteBuffer.put(sr.bi(this.bmo));
        }

        public int getSize() {
            return sr.bl(this.bmo) + 3;
        }

        public String toString() {
            return "FontRecord{fontId=" + this.aOs + ", fontname='" + this.bmo + "'}";
        }
    }
}
