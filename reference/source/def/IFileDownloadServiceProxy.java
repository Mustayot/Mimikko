/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ank
 * 原始类名 : IFileDownloadServiceProxy
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ank.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Notification;
import android.content.Context;
import com.liulishuo.filedownloader.model.FileDownloadHeader;

/* compiled from: IFileDownloadServiceProxy.java */
/* loaded from: classes3.dex */
public interface IFileDownloadServiceProxy {
    boolean I(String str, String str2);

    void SS();

    void ST();

    boolean SU();

    boolean a(String str, String str2, boolean z, int i, int i2, int i3, boolean z2, FileDownloadHeader fileDownloadHeader, boolean z3);

    void b(Context context, Runnable runnable);

    void bB(Context context);

    void bC(Context context);

    long hQ(int i);

    boolean hZ(int i);

    long ia(int i);

    byte ib(int i);

    boolean ic(int i);

    boolean id(int i);

    boolean isConnected();

    boolean isIdle();

    void startForeground(int i, Notification notification);

    void stopForeground(boolean z);
}
