/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bkk
 * 原始类名 : StationWeatherTask
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bkk.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Activity;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.support.annotation.NonNull;
import android.view.View;
import com.mimikko.mimikkoui.task.TaskEvent;
import com.mimikko.mimikkoui.task.TaskType;
import com.mimikko.mimikkoui.weather_widget_feature.b;

/* compiled from: StationWeatherTask.java */
/* loaded from: classes3.dex */
public class StationWeatherTask {
    public static void cm(@NonNull final View view) {
        TaskEvent c;
        if (!com.mimikko.mimikkoui.task.b.asG().a(TaskType.STATION_WEATHER_PLUGIN, 1) || (c = com.mimikko.mimikkoui.task.b.asG().c(TaskType.STATION_WEATHER_PLUGIN)) == null) {
            return;
        }
        bgl.d("StationWeatherTask", "checkAndTipStationWeather: ");
        Drawable cb = bhv.cb(view);
        View findViewById = view.findViewById(b.i.iv_weather_voice_switch);
        Rect rect = new Rect();
        findViewById.getGlobalVisibleRect(rect);
        int dip2px = rect.left - bgt.dip2px(view.getContext(), 10.0f);
        int dip2px2 = bgt.dip2px(view.getContext(), 10.0f);
        view.getGlobalVisibleRect(rect);
        new com.mimikko.mimikkoui.task.ui.b(view.getContext(), c).nB(1).eB(false).eC(true).asW().a(cb, 5, rect.left, rect.top).s(b.n.guide_station_weather_plugin, 129, dip2px, dip2px2).a((Activity) view.getContext(), new com.mimikko.mimikkoui.task.ui.d() { // from class: def.-$$Lambda$bkk$hOwIqjDskcloXBdu4OXUUZNWsxE
            @Override // com.mimikko.mimikkoui.task.ui.d
            public final void onNextStep(com.mimikko.mimikkoui.task.ui.b bVar, int i) {
                bkk.a(view, bVar, i);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void a(View view, com.mimikko.mimikkoui.task.ui.b bVar, int i) {
        com.mimikko.mimikkoui.task.b.asG().a(TaskType.STATION_WEATHER_PLUGIN, view.getContext());
    }
}
