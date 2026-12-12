/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.qs
 * 原始类名 : NotificationTarget
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/qs.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Notification;
import android.app.NotificationManager;
import android.content.Context;
import android.graphics.Bitmap;
import android.support.annotation.NonNull;
import android.support.annotation.Nullable;
import android.widget.RemoteViews;

/* compiled from: NotificationTarget.java */
/* loaded from: classes.dex */
public class NotificationTarget extends SimpleTarget<Bitmap> {
    private final RemoteViews aIM;
    private final int aIN;
    private final int aIU;
    private final String aIV;
    private final Notification aIW;
    private final Context context;

    @Override // def.qw
    public /* bridge */ /* synthetic */ void a(@NonNull Object obj, @Nullable re reVar) {
        a((Bitmap) obj, (re<? super Bitmap>) reVar);
    }

    public qs(Context context, int i, RemoteViews remoteViews, Notification notification, int i2) {
        this(context, i, remoteViews, notification, i2, null);
    }

    public qs(Context context, int i, RemoteViews remoteViews, Notification notification, int i2, String str) {
        this(context, Integer.MIN_VALUE, Integer.MIN_VALUE, i, remoteViews, notification, i2, str);
    }

    public qs(Context context, int i, int i2, int i3, RemoteViews remoteViews, Notification notification, int i4, String str) {
        super(i, i2);
        this.context = (Context) rx.checkNotNull(context, "Context must not be null!");
        this.aIW = (Notification) rx.checkNotNull(notification, "Notification object can not be null!");
        this.aIM = (RemoteViews) rx.checkNotNull(remoteViews, "RemoteViews object can not be null!");
        this.aIN = i3;
        this.aIU = i4;
        this.aIV = str;
    }

    private void update() {
        ((NotificationManager) rx.checkNotNull((NotificationManager) this.context.getSystemService("notification"))).notify(this.aIV, this.aIU, this.aIW);
    }

    public void a(@NonNull Bitmap bitmap, @Nullable re<? super Bitmap> reVar) {
        this.aIM.setImageViewBitmap(this.aIN, bitmap);
        update();
    }
}
