/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.aer
 * 原始类名 : ESDescriptorBox
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/aer.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import def.JoinPoint;

/* compiled from: ESDescriptorBox.java */
/* loaded from: classes3.dex */
public class ESDescriptorBox extends AbstractDescriptorBox {
    public static final String TYPE = "esds";
    private static final /* synthetic */ cfr.b aKo = null;
    private static final /* synthetic */ cfr.b aKp = null;
    private static final /* synthetic */ cfr.b aKq = null;
    private static final /* synthetic */ cfr.b aKr = null;

    static {
        BT();
    }

    private static /* synthetic */ void BT() {
        chf chfVar = new Factory("ESDescriptorBox.java", aer.class);
        aKo = chfVar.a(cfr.eaL, chfVar.b("1", "getEsDescriptor", "com.googlecode.mp4parser.boxes.mp4.ESDescriptorBox", "", "", "", "com.googlecode.mp4parser.boxes.mp4.objectdescriptors.ESDescriptor"), 33);
        aKp = chfVar.a(cfr.eaL, chfVar.b("1", "setEsDescriptor", "com.googlecode.mp4parser.boxes.mp4.ESDescriptorBox", "com.googlecode.mp4parser.boxes.mp4.objectdescriptors.ESDescriptor", "esDescriptor", "", "void"), 37);
        aKq = chfVar.a(cfr.eaL, chfVar.b("1", "equals", "com.googlecode.mp4parser.boxes.mp4.ESDescriptorBox", "java.lang.Object", "o", "", "boolean"), 42);
        aKr = chfVar.a(cfr.eaL, chfVar.b("1", "hashCode", "com.googlecode.mp4parser.boxes.mp4.ESDescriptorBox", "", "", "", "int"), 53);
    }

    public aer() {
        super(TYPE);
    }

    public afa MJ() {
        aau.JG().a(chf.a(aKo, this, this));
        return (afa) super.MH();
    }

    public void a(afa afaVar) {
        aau.JG().a(chf.a(aKp, this, this, afaVar));
        super.a((aeu) afaVar);
    }

    public boolean equals(Object obj) {
        aau.JG().a(chf.a(aKq, this, this, obj));
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        aer aerVar = (aer) obj;
        return this.aET == null ? aerVar.aET == null : this.aET.equals(aerVar.aET);
    }

    public int hashCode() {
        aau.JG().a(chf.a(aKr, this, this));
        if (this.aET != null) {
            return this.aET.hashCode();
        }
        return 0;
    }
}
