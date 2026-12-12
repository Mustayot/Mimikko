/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.amv
 * 原始类名 : FileDownloadLineAsync
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/amv.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Notification;

/* compiled from: FileDownloadLineAsync.java */
/* loaded from: classes3.dex */
public class FileDownloadLineAsync {
    public boolean a(final int i, final Notification notification) {
        if (anh.Tc().Tk()) {
            anh.Tc().startForeground(i, notification);
            return true;
        }
        anh.Tc().s(new Runnable() { // from class: def.amv.1
            @Override // java.lang.Runnable
            public void run() {
                anh.Tc().startForeground(i, notification);
            }
        });
        return false;
    }
}
