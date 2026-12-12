/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.af
 * 原始类名 : BaseKeyframeAnimation
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/af.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.FloatRange;
import android.support.annotation.Nullable;
import java.util.ArrayList;
import java.util.List;

/* compiled from: BaseKeyframeAnimation.java */
/* loaded from: classes3.dex */
public abstract class BaseKeyframeAnimation<K, A> {
    private final List<? extends Keyframe<K>> hw;

    @Nullable
    protected dy<A> hx;

    @Nullable
    private dp<K> hy;
    final List<a> listeners = new ArrayList();
    private boolean hv = false;
    private float eD = 0.0f;

    /* compiled from: BaseKeyframeAnimation.java */
    public interface R {
        void bP();
    }

    abstract A a(dp<K> dpVar, float f);

    af(List<? extends Keyframe<K>> list) {
        this.hw = list;
    }

    public void cc() {
        this.hv = true;
    }

    public void b(a aVar) {
        this.listeners.add(aVar);
    }

    public void setProgress(@FloatRange(from = 0.0d, to = 1.0d) float f) {
        if (f < cg()) {
            f = cg();
        } else if (f > ch()) {
            f = ch();
        }
        if (f == this.eD) {
            return;
        }
        this.eD = f;
        bH();
    }

    public void bH() {
        for (int i = 0; i < this.listeners.size(); i++) {
            this.listeners.get(i).bP();
        }
    }

    private dp<K> cd() {
        if (this.hy != null && this.hy.h(this.eD)) {
            return this.hy;
        }
        dp<K> dpVar = this.hw.get(this.hw.size() - 1);
        if (this.eD < dpVar.dz()) {
            for (int size = this.hw.size() - 1; size >= 0; size--) {
                dpVar = this.hw.get(size);
                if (dpVar.h(this.eD)) {
                    break;
                }
            }
        }
        this.hy = dpVar;
        return dpVar;
    }

    float ce() {
        if (this.hv) {
            return 0.0f;
        }
        dp<K> cd = cd();
        if (cd.ec()) {
            return 0.0f;
        }
        return (this.eD - cd.dz()) / (cd.ch() - cd.dz());
    }

    private float cf() {
        dp<K> cd = cd();
        if (cd.ec()) {
            return 0.0f;
        }
        return cd.lp.getInterpolation(ce());
    }

    @FloatRange(from = 0.0d, to = 1.0d)
    private float cg() {
        if (this.hw.isEmpty()) {
            return 0.0f;
        }
        return this.hw.get(0).dz();
    }

    @FloatRange(from = 0.0d, to = 1.0d)
    float ch() {
        if (this.hw.isEmpty()) {
            return 1.0f;
        }
        return this.hw.get(this.hw.size() - 1).ch();
    }

    public A getValue() {
        return a(cd(), cf());
    }

    public float getProgress() {
        return this.eD;
    }

    public void a(@Nullable dy<A> dyVar) {
        if (this.hx != null) {
            this.hx.b(null);
        }
        this.hx = dyVar;
        if (dyVar != null) {
            dyVar.b(this);
        }
    }
}
