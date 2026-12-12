/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.gn
 * 原始类名 : PropertyListBuilder
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/gn.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.animation.PropertyValuesHolder;
import android.util.Property;
import android.view.View;
import java.util.ArrayList;

/* compiled from: PropertyListBuilder.java */
/* loaded from: classes3.dex */
public class PropertyListBuilder {
    private final ArrayList<PropertyValuesHolder> Re = new ArrayList<>();

    public gn L(float f) {
        this.Re.add(PropertyValuesHolder.ofFloat((Property<?, Float>) View.TRANSLATION_X, f));
        return this;
    }

    public gn M(float f) {
        this.Re.add(PropertyValuesHolder.ofFloat((Property<?, Float>) View.TRANSLATION_Y, f));
        return this;
    }

    public gn N(float f) {
        this.Re.add(PropertyValuesHolder.ofFloat((Property<?, Float>) View.SCALE_X, f));
        return this;
    }

    public gn O(float f) {
        this.Re.add(PropertyValuesHolder.ofFloat((Property<?, Float>) View.SCALE_Y, f));
        return this;
    }

    public gn P(float f) {
        return N(f).O(f);
    }

    public gn Q(float f) {
        this.Re.add(PropertyValuesHolder.ofFloat((Property<?, Float>) View.ALPHA, f));
        return this;
    }

    public PropertyValuesHolder[] oC() {
        return (PropertyValuesHolder[]) this.Re.toArray(new PropertyValuesHolder[this.Re.size()]);
    }
}
