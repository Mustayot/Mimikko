/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.al
 * 原始类名 : MaskKeyframeAnimation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/al.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.Path;
import com.airbnb.lottie.model.content.Mask;
import java.util.ArrayList;
import java.util.List;

/* compiled from: MaskKeyframeAnimation.java */
/* loaded from: classes3.dex */
public class MaskKeyframeAnimation {
    private final List<af<com.airbnb.lottie.model.content.h, Path>> hA;
    private final List<af<Integer, Integer>> hB;
    private final List<Mask> hC;

    public al(List<Mask> list) {
        this.hC = list;
        this.hA = new ArrayList(list.size());
        this.hB = new ArrayList(list.size());
        for (int i = 0; i < list.size(); i++) {
            this.hA.add(list.get(i).db().cB());
            this.hB.add(list.get(i).cH().cB());
        }
    }

    public List<Mask> ci() {
        return this.hC;
    }

    public List<af<com.airbnb.lottie.model.content.h, Path>> cj() {
        return this.hA;
    }

    public List<af<Integer, Integer>> ck() {
        return this.hB;
    }
}
