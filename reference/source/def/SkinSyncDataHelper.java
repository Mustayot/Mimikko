/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bjc
 * 原始类名 : SkinSyncDataHelper
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bjc.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.RemoteException;
import com.mimikko.mimikkoui.ui_toolkit_library.skin.service.UpdateMimikkoProcessSkinDataService;
import def.IUpdateMimikkoProcessSkinDataService;

/* compiled from: SkinSyncDataHelper.java */
/* loaded from: classes3.dex */
public class SkinSyncDataHelper implements ISkinSyncData {
    private static final String TAG = "SkinSyncDataHelper";
    private static bjc cXL;
    private bib cXM;
    private boolean cXN = false;
    private ServiceConnection cXO = new ServiceConnection() { // from class: def.bjc.1
        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            bjc.this.cXM = bib.a.f(iBinder);
            bjc.this.cXN = true;
            try {
                bjc.this.cXM.aus();
            } catch (RemoteException e) {
                e.printStackTrace();
            }
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            bjc.this.cXN = false;
            bjc.this.cXM = null;
        }
    };

    private bjc() {
    }

    public static bjc avk() {
        if (cXL == null) {
            synchronized (bjc.class) {
                if (cXL == null) {
                    cXL = new SkinSyncDataHelper();
                }
            }
        }
        return cXL;
    }

    @Override // def.bjf
    public void gF(Context context) {
        gG(context);
    }

    public void gG(Context context) {
        if (!this.cXN) {
            context.getApplicationContext().bindService(new Intent(context.getApplicationContext(), (Class<?>) UpdateMimikkoProcessSkinDataService.class), this.cXO, 1);
        }
        if (!this.cXN || this.cXM == null) {
            return;
        }
        try {
            this.cXM.aus();
        } catch (RemoteException e) {
            bgl.e(TAG, "syncWallPaperSkinData: ", e);
        }
    }
}
