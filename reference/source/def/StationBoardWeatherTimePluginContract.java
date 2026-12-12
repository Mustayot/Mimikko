/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bkf
 * 原始类名 : StationBoardWeatherTimePluginContract
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bkf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.graphics.drawable.Drawable;
import android.support.annotation.Nullable;
import com.mimikko.mimikkoui.weather_widget_feature.plugins.base.a;

/* compiled from: StationBoardWeatherTimePluginContract.java */
/* loaded from: classes3.dex */
public interface StationBoardWeatherTimePluginContract {

    /* compiled from: StationBoardWeatherTimePluginContract.java */
    public interface R extends R.b {
        void D(String str, int i);

        void E(String str, int i);

        void H(@Nullable Drawable drawable);

        void a(String str, String str2, String str3, int i);

        void avH();

        void d(String str, String str2, String str3);

        void e(long j, String str);

        void eQ(boolean z);

        void eR(boolean z);

        void eS(boolean z);

        void g(com.airbnb.lottie.f fVar);

        void h(com.airbnb.lottie.f fVar);

        void iG(String str);
    }

    /* compiled from: StationBoardWeatherTimePluginContract.java */
    /* loaded from: classes.dex */
    public interface ArchTaskExecutor extends R.InterfaceC0078a<a> {
        void awe();

        void awf();

        void awg();

        void awh();

        boolean awi();

        boolean awj();

        void iM(String str);
    }
}
