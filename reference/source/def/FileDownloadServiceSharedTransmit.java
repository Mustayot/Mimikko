/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.ane
 * 原始类名 : FileDownloadServiceSharedTransmit
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/ane.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.app.Notification;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import com.liulishuo.filedownloader.event.DownloadServiceConnectChangedEvent;
import com.liulishuo.filedownloader.model.FileDownloadHeader;
import com.liulishuo.filedownloader.services.FileDownloadService;
import com.liulishuo.filedownloader.services.e;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* compiled from: FileDownloadServiceSharedTransmit.java */
/* loaded from: classes3.dex */
class FileDownloadServiceSharedTransmit implements FastSafeIterableMap.a, ank {
    private static final Class<?> bwo = FileDownloadService.SharedMainProcessService.class;
    private boolean bwp = false;
    private final ArrayList<Runnable> bwq = new ArrayList<>();
    private com.liulishuo.filedownloader.services.e bwr;

    ane() {
    }

    @Override // def.ank
    public boolean a(String str, String str2, boolean z, int i, int i2, int i3, boolean z2, FileDownloadHeader fileDownloadHeader, boolean z3) {
        if (!isConnected()) {
            return aoy.c(str, str2, z);
        }
        this.bwr.b(str, str2, z, i, i2, i3, z2, fileDownloadHeader, z3);
        return true;
    }

    @Override // def.ank
    public boolean hZ(int i) {
        if (!isConnected()) {
            return aoy.hZ(i);
        }
        return this.bwr.hZ(i);
    }

    @Override // def.ank
    public boolean I(String str, String str2) {
        if (!isConnected()) {
            return aoy.I(str, str2);
        }
        return this.bwr.K(str, str2);
    }

    @Override // def.ank
    public long ia(int i) {
        if (!isConnected()) {
            return aoy.ia(i);
        }
        return this.bwr.ia(i);
    }

    @Override // def.ank
    public long hQ(int i) {
        if (!isConnected()) {
            return aoy.hQ(i);
        }
        return this.bwr.hQ(i);
    }

    @Override // def.ank
    public byte ib(int i) {
        if (!isConnected()) {
            return aoy.ib(i);
        }
        return this.bwr.ib(i);
    }

    @Override // def.ank
    public void SS() {
        if (!isConnected()) {
            aoy.SS();
        } else {
            this.bwr.SS();
        }
    }

    @Override // def.ank
    public boolean isIdle() {
        if (!isConnected()) {
            return aoy.isIdle();
        }
        return this.bwr.isIdle();
    }

    @Override // def.ank
    public boolean isConnected() {
        return this.bwr != null;
    }

    @Override // def.ank
    public void bB(Context context) {
        b(context, null);
    }

    @Override // def.ank
    public void b(Context context, Runnable runnable) {
        if (runnable != null && !this.bwq.contains(runnable)) {
            this.bwq.add(runnable);
        }
        Intent intent = new Intent(context, bwo);
        this.bwp = apf.bM(context);
        intent.putExtra(aoz.bBk, this.bwp);
        if (this.bwp) {
            if (apc.bBo) {
                apc.c(this, "start foreground service", new Object[0]);
            }
            if (Build.VERSION.SDK_INT >= 26) {
                context.startForegroundService(intent);
                return;
            }
            return;
        }
        context.startService(intent);
    }

    @Override // def.ank
    public void bC(Context context) {
        context.stopService(new Intent(context, bwo));
        this.bwr = null;
    }

    @Override // def.ank
    public void startForeground(int i, Notification notification) {
        if (!isConnected()) {
            aoy.startForeground(i, notification);
        } else {
            this.bwr.startForeground(i, notification);
        }
    }

    @Override // def.ank
    public void stopForeground(boolean z) {
        if (!isConnected()) {
            aoy.stopForeground(z);
        } else {
            this.bwr.stopForeground(z);
            this.bwp = false;
        }
    }

    @Override // def.ank
    public boolean ic(int i) {
        if (!isConnected()) {
            return aoy.ic(i);
        }
        return this.bwr.ic(i);
    }

    @Override // def.ank
    public boolean id(int i) {
        if (!isConnected()) {
            return aoy.id(i);
        }
        return this.bwr.id(i);
    }

    @Override // def.ank
    public void ST() {
        if (!isConnected()) {
            aoy.Vv();
        } else {
            this.bwr.ST();
        }
    }

    @Override // def.ank
    public boolean SU() {
        return this.bwp;
    }

    @Override // com.liulishuo.filedownloader.services.e.a
    public void a(com.liulishuo.filedownloader.services.e eVar) {
        this.bwr = eVar;
        List list = (List) this.bwq.clone();
        this.bwq.clear();
        Iterator it = list.iterator();
        while (it.hasNext()) {
            ((Runnable) it.next()).run();
        }
        ams.Sy().c(new DownloadServiceConnectChangedEvent(DownloadServiceConnectChangedEvent.ConnectStatus.connected, bwo));
    }

    @Override // com.liulishuo.filedownloader.services.e.a
    public void onDisconnected() {
        this.bwr = null;
        ams.Sy().c(new DownloadServiceConnectChangedEvent(DownloadServiceConnectChangedEvent.ConnectStatus.disconnected, bwo));
    }
}
