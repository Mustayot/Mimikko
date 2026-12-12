/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bfl
 * 原始类名 : ThemeAgent
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bfl.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ComponentName;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import java.util.Set;

/* compiled from: ThemeAgent.java */
/* loaded from: classes3.dex */
public final class ThemeAgent implements ITheme {
    beu cRE = new ThemeImpl();

    /* compiled from: ThemeAgent.java */
    public static final class R {
        public static final bfl cRF = new ThemeAgent();
    }

    public static bfl aty() {
        return a.cRF;
    }

    @Override // def.beu
    public boolean b(@NonNull Context context, @NonNull bfa bfaVar) {
        return this.cRE.b(context, bfaVar);
    }

    @Override // def.beu
    public Bitmap a(@NonNull Context context, @Nullable ComponentName componentName, Bitmap bitmap, int i, int i2) {
        return this.cRE.a(context, componentName, bitmap, i, i2);
    }

    @Override // def.beu
    public Bitmap a(@NonNull Context context, @Nullable ComponentName componentName, Drawable drawable, int i, int i2) {
        return this.cRE.a(context, componentName, drawable, i, i2);
    }

    @Override // def.beu
    public Bitmap a(@NonNull Context context, @NonNull bet betVar, int i, int i2, int i3) {
        return this.cRE.a(context, betVar, i, i2, i3);
    }

    @Override // def.beu
    public Bitmap fL(Context context) {
        return this.cRE.fL(context);
    }

    @Override // def.beu
    public Bitmap fM(Context context) {
        return this.cRE.fM(context);
    }

    @Override // def.beu
    public Bitmap D(Context context, int i) {
        return this.cRE.D(context, i);
    }

    @Override // def.beu
    public void E(Context context, int i) {
        this.cRE.E(context, i);
    }

    @Override // def.beu
    public Set<String> fN(@NonNull Context context) {
        return this.cRE.fN(context);
    }
}
