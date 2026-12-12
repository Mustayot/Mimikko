/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.qj
 * 原始类名 : AppWidgetTarget
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/qj.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.appwidget.AppWidgetManager;
import android.content.ComponentName;
import android.content.Context;
import android.graphics.Bitmap;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.widget.RemoteViews;

/* compiled from: AppWidgetTarget.java */
/* loaded from: classes.dex */
public class AppWidgetTarget extends SimpleTarget<Bitmap> {
    private final int[] aIL;
    private final RemoteViews aIM;
    private final int aIN;
    private final ComponentName componentName;
    private final Context context;

    @Override // def.qw
    public /* bridge */ /* synthetic */ void a(@NonNull Object obj, @Nullable re reVar) {
        a((Bitmap) obj, (re<? super Bitmap>) reVar);
    }

    public qj(Context context, int i, int i2, int i3, RemoteViews remoteViews, int... iArr) {
        super(i, i2);
        if (iArr.length == 0) {
            throw new IllegalArgumentException("WidgetIds must have length > 0");
        }
        this.context = (Context) rx.checkNotNull(context, "Context can not be null!");
        this.aIM = (RemoteViews) rx.checkNotNull(remoteViews, "RemoteViews object can not be null!");
        this.aIL = (int[]) rx.checkNotNull(iArr, "WidgetIds can not be null!");
        this.aIN = i3;
        this.componentName = null;
    }

    public qj(Context context, int i, RemoteViews remoteViews, int... iArr) {
        this(context, Integer.MIN_VALUE, Integer.MIN_VALUE, i, remoteViews, iArr);
    }

    public qj(Context context, int i, int i2, int i3, RemoteViews remoteViews, ComponentName componentName) {
        super(i, i2);
        this.context = (Context) rx.checkNotNull(context, "Context can not be null!");
        this.aIM = (RemoteViews) rx.checkNotNull(remoteViews, "RemoteViews object can not be null!");
        this.componentName = (ComponentName) rx.checkNotNull(componentName, "ComponentName can not be null!");
        this.aIN = i3;
        this.aIL = null;
    }

    public qj(Context context, int i, RemoteViews remoteViews, ComponentName componentName) {
        this(context, Integer.MIN_VALUE, Integer.MIN_VALUE, i, remoteViews, componentName);
    }

    private void update() {
        AppWidgetManager appWidgetManager = AppWidgetManager.getInstance(this.context);
        if (this.componentName != null) {
            appWidgetManager.updateAppWidget(this.componentName, this.aIM);
        } else {
            appWidgetManager.updateAppWidget(this.aIL, this.aIM);
        }
    }

    public void a(@NonNull Bitmap bitmap, @Nullable re<? super Bitmap> reVar) {
        this.aIM.setImageViewBitmap(this.aIN, bitmap);
        update();
    }
}
