/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.gl
 * 原始类名 : AnimationLayerSet
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/gl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.util.ArrayMap;
import android.view.View;
import java.util.Map;

/* compiled from: AnimationLayerSet.java */
/* loaded from: classes3.dex */
public class AnimationLayerSet extends AnimatorListenerAdapter {
    private final ArrayMap<View, Integer> QZ;

    public gl() {
        this.QZ = new ArrayMap<>();
    }

    public gl(View view) {
        this.QZ = new ArrayMap<>(1);
        addView(view);
    }

    public void addView(View view) {
        this.QZ.put(view, Integer.valueOf(view.getLayerType()));
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public void onAnimationStart(Animator animator) {
        for (Map.Entry<View, Integer> entry : this.QZ.entrySet()) {
            View key = entry.getKey();
            entry.setValue(Integer.valueOf(key.getLayerType()));
            key.setLayerType(2, null);
            if (key.isAttachedToWindow() && key.getVisibility() == 0) {
                key.buildLayer();
            }
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public void onAnimationEnd(Animator animator) {
        for (Map.Entry<View, Integer> entry : this.QZ.entrySet()) {
            entry.getKey().setLayerType(entry.getValue().intValue(), null);
        }
    }
}
