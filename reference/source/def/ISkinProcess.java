/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bje
 * 原始类名 : ISkinProcess
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bje.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.graphics.Bitmap;
import android.support.annotation.NonNull;
import com.mimikko.common.bean.SkinInfo;

/* compiled from: ISkinProcess.java */
/* loaded from: classes3.dex */
public interface ISkinProcess {
    void I(Bitmap bitmap);

    Bitmap a(Context context, int i, Bitmap bitmap);

    void a(Context context, bjh bjhVar);

    void a(SkinInfo skinInfo);

    Bitmap ag(@NonNull Context context, String str);

    Bitmap auZ();

    String ava();

    int avb();

    String avc();

    boolean avd();

    SkinInfo ave();

    void avf();

    boolean avg();

    int avh();

    boolean b(int i, int i2, int i3, int i4, String str);

    Bitmap c(Context context, Bitmap bitmap);

    boolean d(Context context, Bitmap bitmap);

    String gA(Context context);

    boolean gC(Context context);

    int getSkinAlpha();

    int getSkinFuzzy();

    int getSkinThemeColor();
}
