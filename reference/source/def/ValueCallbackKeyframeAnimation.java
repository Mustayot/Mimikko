/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.au
 * 原始类名 : ValueCallbackKeyframeAnimation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/au.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import java.util.Collections;

/* compiled from: ValueCallbackKeyframeAnimation.java */
/* loaded from: classes3.dex */
public class ValueCallbackKeyframeAnimation<K, A> extends BaseKeyframeAnimation<K, A> {
    private final dq<A> hS;

    @Override // def.af
    float ch() {
        return 1.0f;
    }

    public au(dy<A> dyVar) {
        super(Collections.emptyList());
        this.hS = new LottieFrameInfo<>();
        a(dyVar);
    }

    @Override // def.af
    public void bH() {
        if (this.hx != null) {
            super.bH();
        }
    }

    @Override // def.af
    public A getValue() {
        return this.hx.b(0.0f, 0.0f, null, null, getProgress(), getProgress(), getProgress());
    }

    @Override // def.af
    A a(dp<K> dpVar, float f) {
        return getValue();
    }
}
