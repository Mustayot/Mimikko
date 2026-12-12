/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.axi
 * 原始类名 : LauncherSettingPresenter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/axi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.ComponentName;
import android.content.ServiceConnection;
import android.os.IBinder;
import com.mimikko.mimikkoui.feature_launcher_settings.b;
import com.mimikko.mimikkoui.feature_launcher_settings.service.HomeWifiService;
import com.mimikko.mimikkoui.launcher_core_service.IClearIconCacheCallback;
import com.mimikko.mimikkoui.launcher_core_service.ILauncherCoreService;

/* compiled from: LauncherSettingPresenter.java */
/* loaded from: classes3.dex */
public class LauncherSettingPresenter {
    private static final String TAG = "LauncherSettingPresente";
    private axh cdD;
    private bft cdE;
    private boolean cdF = false;
    private Runnable cdG = new Runnable() { // from class: def.-$$Lambda$axi$Qslq4ZnRu5PPU89fAVoVi1fUWTQ
        @Override // java.lang.Runnable
        public final void run() {
            axi.afE();
        }
    };
    private ServiceConnection cdH = new ServiceConnection() { // from class: def.axi.2
        @Override // android.content.ServiceConnection
        public void onServiceConnected(ComponentName componentName, IBinder iBinder) {
            axi.this.cdF = true;
            ILauncherCoreService asInterface = ILauncherCoreService.Stub.asInterface(iBinder);
            try {
                axi.this.cdD.acz();
                asInterface.clearIconCache(axi.this.cdJ);
            } catch (Exception e) {
                e.printStackTrace();
                axi.this.cdD.dismissDialog();
            }
        }

        @Override // android.content.ServiceConnection
        public void onServiceDisconnected(ComponentName componentName) {
            axi.this.cdF = false;
            axi.this.cdH = null;
        }
    };
    public Runnable cdI = new Runnable() { // from class: def.axi.3
        @Override // java.lang.Runnable
        public void run() {
            axi.this.cdD.dismissDialog();
            bht.a(axi.this.cdD.auM(), "缓存更新成功~");
            axi.this.cdD.onFinish();
        }
    };
    private IClearIconCacheCallback cdJ = new IClearIconCacheCallback.Stub() { // from class: def.axi.4
        @Override // com.mimikko.mimikkoui.launcher_core_service.IClearIconCacheCallback
        public void onFinish() {
            axi.this.afD();
            bhp.F(axi.this.cdI);
        }
    };

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void afE() {
        bgl.d(TAG, "checkUpgrade...");
        bfq.atz().jL(2);
    }

    public axi(axh axhVar) {
        this.cdD = axhVar;
    }

    public void onResume() {
        this.cdD.fH(HomeWifiService.getCurrentHomeWifi(this.cdD.getContext()));
    }

    public void afB() {
        afC();
        bfq.atz().a(this.cdE);
        bhp.d(this.cdG, 200L);
    }

    public void onDestroy() {
        bhp.G(this.cdI);
        bhp.G(this.cdG);
        bfq.atz().a((bft) null);
        afD();
    }

    private void afC() {
        this.cdE = new UpgradeListener() { // from class: def.axi.1
            @Override // def.bft
            public void afG() {
            }

            @Override // def.bft
            public void afI() {
            }

            @Override // def.bft
            public void afF() {
                axi.this.cdD.c(true, b.m.settings_has_new_version, true);
            }

            @Override // def.bft
            public void afH() {
                axi.this.cdD.c(false, b.m.settings_has_new_version_checking, false);
            }

            @Override // def.bft
            public void afJ() {
                axi.this.cdD.c(false, b.m.settings_already_new_version, false);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void afD() {
        if (!this.cdF || this.cdH == null) {
            return;
        }
        try {
            this.cdD.a(this.cdH);
            this.cdH = null;
            this.cdF = false;
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void aft() {
        if (this.cdF) {
            return;
        }
        try {
            this.cdD.getActivity().bindService(bhj.b(this.cdD.auM(), ILauncherCoreService.class), this.cdH, 1);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
