/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.afd
 * 原始类名 : InitialObjectDescriptor
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/afd.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.List;

/* compiled from: InitialObjectDescriptor.java */
/* loaded from: classes3.dex */
public class InitialObjectDescriptor extends ObjectDescriptorBase {
    private int blp;
    int blq;
    int blr;
    int bls;
    String blt;
    int blu;
    int blv;
    int blw;
    int blx;
    int bly;
    List<afa> blz = new ArrayList();
    List<afb> blA = new ArrayList();
    List<aeu> blB = new ArrayList();

    @Override // def.aeu
    public void V(ByteBuffer byteBuffer) throws IOException {
        int i;
        int p = sm.p(byteBuffer);
        this.blp = (65472 & p) >> 6;
        this.blq = (p & 63) >> 5;
        this.blr = (p & 31) >> 4;
        int size = getSize() - 2;
        if (this.blq == 1) {
            this.bls = sm.r(byteBuffer);
            this.blt = sm.a(byteBuffer, this.bls);
            i = size - (this.bls + 1);
        } else {
            this.blu = sm.r(byteBuffer);
            this.blv = sm.r(byteBuffer);
            this.blw = sm.r(byteBuffer);
            this.blx = sm.r(byteBuffer);
            this.bly = sm.r(byteBuffer);
            i = size - 5;
            if (i > 2) {
                aeu f = aff.f(-1, byteBuffer);
                i -= f.getSize();
                if (f instanceof ESDescriptor) {
                    this.blz.add((afa) f);
                } else {
                    this.blB.add(f);
                }
            }
        }
        if (i > 2) {
            aeu f2 = aff.f(-1, byteBuffer);
            if (f2 instanceof ExtensionDescriptor) {
                this.blA.add((afb) f2);
            } else {
                this.blB.add(f2);
            }
        }
    }

    @Override // def.aeu
    public String toString() {
        return "InitialObjectDescriptor{objectDescriptorId=" + this.blp + ", urlFlag=" + this.blq + ", includeInlineProfileLevelFlag=" + this.blr + ", urlLength=" + this.bls + ", urlString='" + this.blt + "', oDProfileLevelIndication=" + this.blu + ", sceneProfileLevelIndication=" + this.blv + ", audioProfileLevelIndication=" + this.blw + ", visualProfileLevelIndication=" + this.blx + ", graphicsProfileLevelIndication=" + this.bly + ", esDescriptors=" + this.blz + ", extensionDescriptors=" + this.blA + ", unknownDescriptors=" + this.blB + '}';
    }
}
