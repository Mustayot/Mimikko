/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.pk
 * 原始类名 : GifDrawableResource
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/pk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.support.annotation.NonNull;

/* compiled from: GifDrawableResource.java */
/* loaded from: classes.dex */
public class GifDrawableResource extends DrawableResource<pi> implements com.bumptech.glide.load.engine.p {
    public pk(pi piVar) {
        super(piVar);
    }

    @Override // com.bumptech.glide.load.engine.t
    @NonNull
    public Class<pi> xV() {
        return pi.class;
    }

    @Override // com.bumptech.glide.load.engine.t
    public int getSize() {
        return ((pi) this.abq).getSize();
    }

    @Override // com.bumptech.glide.load.engine.t
    public void recycle() {
        ((pi) this.abq).stop();
        ((pi) this.abq).recycle();
    }

    @Override // def.oz, com.bumptech.glide.load.engine.p
    public void initialize() {
        ((pi) this.abq).zx().prepareToDraw();
    }
}
