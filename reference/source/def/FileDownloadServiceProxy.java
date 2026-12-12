/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.and
 * 原始类名 : FileDownloadServiceProxy
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/and.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Notification;
import android.content.Context;
import com.liulishuo.filedownloader.model.FileDownloadHeader;
import com.liulishuo.filedownloader.services.e;

/* compiled from: FileDownloadServiceProxy.java */
/* loaded from: classes3.dex */
public class FileDownloadServiceProxy implements IFileDownloadServiceProxy {
    private final ank bwm;

    /* compiled from: FileDownloadServiceProxy.java */
    private static final class R {
        private static final and bwn = new FileDownloadServiceProxy();

        private a() {
        }
    }

    public static and SQ() {
        return a.bwn;
    }

    public static e.a SR() {
        if (SQ().bwm instanceof FileDownloadServiceSharedTransmit) {
            return (e.a) SQ().bwm;
        }
        return null;
    }

    private and() {
        this.bwm = apd.Vw().bBA ? new FileDownloadServiceSharedTransmit() : new FileDownloadServiceUIGuard();
    }

    @Override // def.ank
    public boolean a(String str, String str2, boolean z, int i, int i2, int i3, boolean z2, FileDownloadHeader fileDownloadHeader, boolean z3) {
        return this.bwm.a(str, str2, z, i, i2, i3, z2, fileDownloadHeader, z3);
    }

    @Override // def.ank
    public boolean hZ(int i) {
        return this.bwm.hZ(i);
    }

    @Override // def.ank
    public boolean I(String str, String str2) {
        return this.bwm.I(str, str2);
    }

    @Override // def.ank
    public long ia(int i) {
        return this.bwm.ia(i);
    }

    @Override // def.ank
    public long hQ(int i) {
        return this.bwm.hQ(i);
    }

    @Override // def.ank
    public byte ib(int i) {
        return this.bwm.ib(i);
    }

    @Override // def.ank
    public void SS() {
        this.bwm.SS();
    }

    @Override // def.ank
    public boolean isIdle() {
        return this.bwm.isIdle();
    }

    @Override // def.ank
    public boolean isConnected() {
        return this.bwm.isConnected();
    }

    @Override // def.ank
    public void bB(Context context) {
        this.bwm.bB(context);
    }

    @Override // def.ank
    public void b(Context context, Runnable runnable) {
        this.bwm.b(context, runnable);
    }

    @Override // def.ank
    public void bC(Context context) {
        this.bwm.bC(context);
    }

    @Override // def.ank
    public void startForeground(int i, Notification notification) {
        this.bwm.startForeground(i, notification);
    }

    @Override // def.ank
    public void stopForeground(boolean z) {
        this.bwm.stopForeground(z);
    }

    @Override // def.ank
    public boolean ic(int i) {
        return this.bwm.ic(i);
    }

    @Override // def.ank
    public boolean id(int i) {
        return this.bwm.id(i);
    }

    @Override // def.ank
    public void ST() {
        this.bwm.ST();
    }

    @Override // def.ank
    public boolean SU() {
        return this.bwm.SU();
    }
}
