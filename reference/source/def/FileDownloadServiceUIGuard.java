/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.anf
 * 原始类名 : FileDownloadServiceUIGuard
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/anf.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Notification;
import android.os.IBinder;
import android.os.RemoteException;
import com.liulishuo.filedownloader.message.MessageSnapshot;
import com.liulishuo.filedownloader.model.FileDownloadHeader;
import com.liulishuo.filedownloader.services.FileDownloadService;
import def.IFileDownloadIPCCallback;
import def.IFileDownloadIPCService;

/* compiled from: FileDownloadServiceUIGuard.java */
/* loaded from: classes3.dex */
class FileDownloadServiceUIGuard extends com.liulishuo.filedownloader.services.a<a, aos> {
    anf() {
        super(FileDownloadService.SeparateProcessService.class);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.liulishuo.filedownloader.services.a
    /* renamed from: SW, reason: merged with bridge method [inline-methods] */
    public a SX() {
        return new R();
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.liulishuo.filedownloader.services.a
    /* renamed from: b, reason: merged with bridge method [inline-methods] */
    public aos c(IBinder iBinder) {
        return aos.a.b(iBinder);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.liulishuo.filedownloader.services.a
    /* renamed from: a, reason: avoid collision after fix types in other method and merged with bridge method [inline-methods] */
    public void b(aos aosVar, a aVar) throws RemoteException {
        aosVar.a(aVar);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.liulishuo.filedownloader.services.a
    /* renamed from: b, reason: avoid collision after fix types in other method and merged with bridge method [inline-methods] */
    public void a(aos aosVar, a aVar) throws RemoteException {
        aosVar.b(aVar);
    }

    /* compiled from: FileDownloadServiceUIGuard.java */
    protected static class R extends IFileDownloadIPCCallback.a {
        protected a() {
        }

        @Override // def.aor
        public void q(MessageSnapshot messageSnapshot) throws RemoteException {
            com.liulishuo.filedownloader.message.c.UF().s(messageSnapshot);
        }
    }

    @Override // def.ank
    public boolean a(String str, String str2, boolean z, int i, int i2, int i3, boolean z2, FileDownloadHeader fileDownloadHeader, boolean z3) {
        if (!isConnected()) {
            return aoy.c(str, str2, z);
        }
        try {
            UX().b(str, str2, z, i, i2, i3, z2, fileDownloadHeader, z3);
            return true;
        } catch (RemoteException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override // def.ank
    public boolean hZ(int i) {
        if (!isConnected()) {
            return aoy.hZ(i);
        }
        try {
            return UX().hZ(i);
        } catch (RemoteException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override // def.ank
    public boolean I(String str, String str2) {
        if (!isConnected()) {
            return aoy.I(str, str2);
        }
        try {
            return UX().K(str, str2);
        } catch (RemoteException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override // def.ank
    public long ia(int i) {
        if (!isConnected()) {
            return aoy.ia(i);
        }
        try {
            return UX().ia(i);
        } catch (RemoteException e) {
            e.printStackTrace();
            return 0L;
        }
    }

    @Override // def.ank
    public long hQ(int i) {
        if (!isConnected()) {
            return aoy.hQ(i);
        }
        try {
            return UX().hQ(i);
        } catch (RemoteException e) {
            e.printStackTrace();
            return 0L;
        }
    }

    @Override // def.ank
    public byte ib(int i) {
        if (!isConnected()) {
            return aoy.ib(i);
        }
        try {
            return UX().ib(i);
        } catch (RemoteException e) {
            e.printStackTrace();
            return (byte) 0;
        }
    }

    @Override // def.ank
    public void SS() {
        if (!isConnected()) {
            aoy.SS();
            return;
        }
        try {
            UX().SS();
        } catch (RemoteException e) {
            e.printStackTrace();
        }
    }

    @Override // def.ank
    public boolean isIdle() {
        if (!isConnected()) {
            return aoy.isIdle();
        }
        try {
            UX().isIdle();
            return true;
        } catch (RemoteException e) {
            e.printStackTrace();
            return true;
        }
    }

    @Override // def.ank
    public void startForeground(int i, Notification notification) {
        if (!isConnected()) {
            aoy.startForeground(i, notification);
            return;
        }
        try {
            UX().startForeground(i, notification);
        } catch (RemoteException e) {
            e.printStackTrace();
        }
    }

    @Override // def.ank
    public void stopForeground(boolean z) {
        if (!isConnected()) {
            aoy.stopForeground(z);
            return;
        }
        try {
            try {
                UX().stopForeground(z);
            } catch (RemoteException e) {
                e.printStackTrace();
            }
        } finally {
            this.bwp = false;
        }
    }

    @Override // def.ank
    public boolean ic(int i) {
        if (!isConnected()) {
            return aoy.ic(i);
        }
        try {
            return UX().ic(i);
        } catch (RemoteException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override // def.ank
    public boolean id(int i) {
        if (!isConnected()) {
            return aoy.id(i);
        }
        try {
            return UX().id(i);
        } catch (RemoteException e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override // def.ank
    public void ST() {
        if (!isConnected()) {
            aoy.Vv();
            return;
        }
        try {
            UX().ST();
        } catch (RemoteException e) {
            e.printStackTrace();
        }
    }
}
