/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bkx
 * 原始类名 : ServantManager
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bkx.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ComponentName;
import android.content.Context;
import android.content.ServiceConnection;
import android.os.IBinder;
import android.os.RemoteException;
import android.support.annotation.NonNull;
import android.widget.Toast;
import com.mimikko.live2d.view.Live2dView;
import com.mimikko.live2d.view.a;
import com.mimikko.mimikkoui.float_ball.ball.FloatBallView;
import com.mimikko.mimikkoui.servant_service.IServantControllerService;
import com.mimikko.mimikkoui.servant_service.IUpdateServantEvent;
import com.mimikko.mimikkoui.servant_service.ServantOrder;
import com.mimikko.servant.b;

/* compiled from: ServantManager.java */
/* loaded from: classes3.dex */
public class ServantManager extends com.mimikko.live2d.view.a {
    public static final String TAG = "ServantManager";
    private ServiceConnection bYn;
    private a.InterfaceC0037a dhS;
    private IServantControllerService dhT;
    private IUpdateServantEvent dhU;
    private boolean dhV;
    private Runnable dhW;
    private int mId;

    public bkx(Context context) {
        super(context);
        this.bYn = new ServiceConnection() { // from class: def.bkx.1
            @Override // android.content.ServiceConnection
            public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
                bgl.i(bkx.TAG, "in onServiceConnected");
                bkx.this.cI(true);
                bkx.this.dhT = IServantControllerService.Stub.asInterface(iBinder);
                try {
                    bkx.this.dhT.registerUpdateServantEvent(bkx.this.dhU, bkx.this.mId);
                } catch (RemoteException e) {
                    e.printStackTrace();
                }
                if (bkx.this.dhS != null) {
                    bkx.this.dhS.Zu();
                }
            }

            @Override // android.content.ServiceConnection
            public void onServiceDisconnected(ComponentName componentName) {
                bgl.i(bkx.TAG, "in onServiceDisconnected");
                try {
                    bkx.this.dhT.unregisterUpdateServantEvent(bkx.this.dhU, bkx.this.mId);
                } catch (RemoteException e) {
                    e.printStackTrace();
                }
                bkx.this.dhT = null;
                bkx.this.cI(false);
                if (!bkx.this.dhV || bkx.this.bQv == null) {
                    return;
                }
                bgl.d(bkx.this.mTag, "onServiceDisconnected: TryBindService delay 2000ms");
                bkx.this.bQv.postDelayed(bkx.this.dhW, FloatBallView.cfW);
            }
        };
        this.dhU = new IUpdateServantEvent.Stub() { // from class: def.bkx.2
            @Override // com.mimikko.mimikkoui.servant_service.IUpdateServantEvent
            public void onUpdateNextOrder(ServantOrder servantOrder) throws RemoteException {
                bkx.this.a(servantOrder);
                bgl.d(bkx.this.mTag, "onUpdateNextOrder mNextOrder=" + servantOrder.getActionName());
            }

            @Override // com.mimikko.mimikkoui.servant_service.IUpdateServantEvent
            @NonNull
            public void onForceUpdateNextOrder(ServantOrder servantOrder) {
                if (servantOrder == null || bkx.this.bQv == null || bkx.this.bQu == null || bkx.this.mContext == null) {
                    return;
                }
                bgl.d(bkx.this.mTag, "onForceUpdateNextOrder mNextOrder=" + servantOrder.getActionName());
                bkx.this.a(servantOrder, bkx.this.bQt);
            }

            @Override // com.mimikko.mimikkoui.servant_service.IUpdateServantEvent
            public void onResetPos() throws RemoteException {
                bkx.this.ayo();
            }

            @Override // com.mimikko.mimikkoui.servant_service.IUpdateServantEvent
            public void onReload(String str, String str2) throws RemoteException {
                bkx.this.aj(str, str2);
            }
        };
        this.dhV = false;
        this.dhW = new Runnable() { // from class: def.bkx.3
            @Override // java.lang.Runnable
            public void run() {
                if (bkx.this.dhV) {
                    bgl.d(bkx.this.mTag, "run: TryBindService");
                    bkx.this.a(bkx.this.dhS);
                }
            }
        };
        this.mId = com.mimikko.mimikkoui.servant_library.utils.c.fD(context);
        this.mTag = "ServantManager#" + this.mId;
    }

    @Override // com.mimikko.live2d.view.a
    public synchronized Live2dView a(Context context, a.InterfaceC0037a interfaceC0037a) {
        this.dhV = true;
        return super.a(context, interfaceC0037a);
    }

    @Override // com.mimikko.live2d.view.a
    public void a(a.InterfaceC0037a interfaceC0037a) {
        bgl.i(this.mTag, "in bindControllerService");
        if (!com.mimikko.mimikkoui.servant_library.utils.c.fC(this.mContext)) {
            bgl.e(TAG, "bindControllerService not has servant");
            return;
        }
        if (Zf() || this.mContext == null) {
            return;
        }
        cI(true);
        try {
            bgl.d(this.mTag, "in bindControllerService start bind");
            this.mContext.bindService(bhj.b(this.mContext, IServantControllerService.class), this.bYn, 1);
            this.dhS = interfaceC0037a;
        } catch (Exception e) {
            bgl.e(TAG, "bindControllerService", e);
            if (interfaceC0037a != null) {
                interfaceC0037a.Zv();
            }
            cI(false);
        }
    }

    public synchronized void aj(String str, String str2) {
        String e = com.mimikko.servant.utils.g.e(com.mimikko.mimikkoui.servant_library.utils.b.fy(this.mContext), str, str2);
        bgl.d(this.mTag, e + ";FileUtils.isFileExist(path):" + auh.eT(e) + ";appearanceId:" + str + ";colorId:" + str2);
        if (auh.eT(e)) {
            eW(e);
        } else {
            Toast.makeText(this.mContext, b.n.servant_change_failed, 0).show();
        }
    }

    @Override // com.mimikko.live2d.view.a
    public synchronized void Zh() {
        this.dhV = false;
        if (this.bQv != null) {
            this.bQv.removeCallbacks(this.dhW);
        }
        super.Zh();
        if (Zf() && this.mContext != null) {
            cI(false);
            try {
                bgl.d(this.mTag, "releaseView... unbindService");
                if (this.dhT != null) {
                    this.dhT.unregisterUpdateServantEvent(this.dhU, this.mId);
                }
                this.dhS = null;
                this.mContext.unbindService(this.bYn);
            } catch (Exception e) {
                bgl.e(this.mTag, "releaseView", e);
            }
        }
    }

    @Override // com.mimikko.live2d.view.a
    public void onResume() {
        super.onResume();
        if (bgp.afV() && this.bQv != null) {
            this.bQv.setShakeValue(com.mimikko.mimikkoui.servant_library.utils.b.fw(this.mContext).getFloat(bep.cNS, 2.0f));
        }
        if (this.dhT != null) {
            this.bQt = true;
            com.mimikko.servant.utils.g.d(this.mContext, 0L);
            try {
                this.dhT.sendClientResumedNotification(this.mId);
            } catch (RemoteException e) {
                bgl.e(this.mTag, "RemoteException", e);
            }
        }
    }

    @Override // com.mimikko.live2d.view.a
    public void onPause() {
        super.onPause();
        if (this.dhT == null) {
            return;
        }
        try {
            this.dhT.sendClientPausedNotification(this.mId);
        } catch (RemoteException e) {
            e.printStackTrace();
        }
    }

    @Override // com.mimikko.live2d.view.a
    protected boolean Zt() {
        return this.dhT != null;
    }

    @Override // com.mimikko.live2d.view.a
    protected float[] Zk() {
        return com.mimikko.mimikkoui.servant_library.utils.c.B(this.mContext, Zl());
    }

    @Override // com.mimikko.live2d.view.a
    public void playSound(ServantOrder servantOrder) {
        if (this.dhT == null) {
            bgl.e(this.mTag, "playSound mControllerService has lost");
            return;
        }
        try {
            this.dhT.playSound(servantOrder);
        } catch (RemoteException unused) {
            bgl.e(this.mTag, "playSound...");
            com.mimikko.servant.utils.g.a(this.mContext, servantOrder);
        }
    }

    public void ayo() {
        float[] ka = com.mimikko.servant.utils.g.ka(com.mimikko.mimikkoui.servant_library.utils.b.fy(this.mContext));
        if (this.bQv != null) {
            this.bQv.getViewMatrix().e(ka);
        }
        Zq();
    }

    @Override // com.mimikko.live2d.view.a
    protected boolean isTouchable() {
        return com.mimikko.mimikkoui.servant_library.utils.b.e(this.mContext, bep.cNQ, true);
    }

    @Override // com.mimikko.live2d.view.a
    protected boolean Zp() {
        return com.mimikko.mimikkoui.servant_library.utils.b.e(this.mContext, bep.cNH, true);
    }

    @Override // com.mimikko.live2d.view.a
    public void Zq() {
        com.mimikko.live2d.framework.n viewMatrix;
        if (this.bQv == null || (viewMatrix = getViewMatrix()) == null || viewMatrix.getArray() == null) {
            return;
        }
        bgl.d(TAG, "saveViewMatrix...type=" + getViewType());
        com.mimikko.mimikkoui.servant_library.utils.c.a(this.mContext, Zl(), viewMatrix.getArray());
    }

    @Override // com.mimikko.live2d.view.a
    public boolean isLocked() {
        return com.mimikko.mimikkoui.servant_library.utils.b.e(this.mContext, bep.cNR, false);
    }

    @Override // com.mimikko.live2d.view.a
    public void Zr() {
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bIq, (Object) true);
    }

    @Override // com.mimikko.live2d.view.a
    public void Zs() {
        com.mimikko.common.utils.eventbus.a.XT().h(atf.bIq, (Object) false);
    }
}
