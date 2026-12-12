/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.azi
 * 原始类名 : ServantViewProxy
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali   ->   decoded/smali/def/azi.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.view.View;
import android.widget.RelativeLayout;
import com.android.launcher3.CellLayout;
import com.mimikko.common.utils.eventbus.EventThread;
import com.mimikko.mimikkoui.launcher3.customization.shadowlayer.ShadowLayerView;
import com.mimikko.mimikkoui.launcher3.customization.workspace.MimikkoWorkspace;
import com.mimikko.mimikkoui.servant_service.IServantBindViewCallBack;
import com.mimikko.mimikkoui.servant_service.IServantBindViewService;

/* compiled from: ServantViewProxy.java */
/* loaded from: classes.dex */
public class ServantViewProxy extends BaseBindViewProxy {
    private static final String TAG = "ServantViewProxy";
    private static final int ctA = 300;
    private static final int ctB = 300;
    private static final long ctz = 500;
    private com.mimikko.mimikkoui.launcher3.customization.a ckN;
    private Runnable ctC;
    private Runnable ctD;
    private Runnable ctE;
    private IServantBindViewCallBack ctF;
    private CellLayout ctg;
    private IServantBindViewService ctt;
    private boolean ctu;
    private boolean ctv;
    private View ctw;
    private ShadowLayerView ctx;
    private boolean cty;

    @Override // def.azg
    public void D(float f, float f2) {
    }

    @Override // def.azg
    public void onAttachedToWindow() {
    }

    @Override // def.azg
    public void onDetachedFromWindow() {
    }

    @Override // def.azg
    public void onStart() {
    }

    @Override // def.azg
    public void onStop() {
    }

    public azi(com.mimikko.mimikkoui.launcher3.customization.a aVar) {
        super(aVar);
        this.ctu = true;
        this.ctv = false;
        this.ctC = new Runnable() { // from class: def.azi.1
            @Override // java.lang.Runnable
            public void run() {
                if (azi.this.ctt != null) {
                    azi.this.ctt.onResume();
                }
            }
        };
        this.ctD = new Runnable() { // from class: def.azi.2
            @Override // java.lang.Runnable
            public void run() {
                if (azi.this.ctt != null) {
                    azi.this.ctt.onPause();
                }
            }
        };
        this.ctF = new IServantBindViewCallBack() { // from class: def.azi.3
            @Override // com.mimikko.mimikkoui.servant_service.IServantBindViewCallBack
            public void overlayTouchLock(int i) {
                if (azi.this.ckN == null || azi.this.ctg == null) {
                    return;
                }
                ((MimikkoWorkspace) azi.this.ckN.jt()).setNeedFreeTouch(i == 1);
                if (i == 1) {
                    azi.this.ctg.setOnLongClickListener(null);
                } else {
                    azi.this.ctg.setOnLongClickListener(((MimikkoWorkspace) azi.this.ckN.jt()).getOnLongClickListener());
                }
            }
        };
        this.ckN = aVar;
        this.ctt = (IServantBindViewService) bhj.ac(IServantBindViewService.class);
    }

    @Override // def.azg
    public void j(CellLayout cellLayout) {
        this.ctg = cellLayout;
        if (this.ctt == null) {
            return;
        }
        this.ctw = this.ctt.getServantView(this.mContext, this.ctF);
        if (this.ctw == null) {
            bjm.e(TAG, "can't create servant widget view by invoke.");
            return;
        }
        cellLayout.getFullScreenWidgetLayer().removeAllViews();
        cellLayout.getFullScreenWidgetLayer().addView(this.ctw, new RelativeLayout.LayoutParams(-1, -1));
        this.ctx = new ShadowLayerView(this.mContext);
        this.cty = eC(this.mContext);
        refresh();
        cellLayout.requestLayout();
        cellLayout.invalidate();
        com.mimikko.common.utils.eventbus.a.XT().ap(this);
    }

    private boolean eC(Context context) {
        return com.mimikko.mimikkoui.servant_library.utils.b.fw(context).getBoolean(bep.cNO, true);
    }

    @Override // def.azg
    public void onResume() {
        boolean eC = eC(this.mContext);
        if (eC != this.cty) {
            this.cty = eC;
            refresh();
        } else if (this.cty && this.ctu && !this.ctv) {
            this.ctC.run();
        }
    }

    @Override // def.azg
    public void onPause() {
        if (this.ctu) {
            this.ctD.run();
        }
    }

    @Override // def.azg
    public void onDestroy() {
        amk();
        if (this.ctt != null) {
            this.ctt.onDestroy();
        }
        com.mimikko.common.utils.eventbus.a.XT().aq(this);
    }

    @Override // def.azg
    public void setDefault() {
        super.setDefault();
        if (this.ctt != null) {
            this.ctt.setDefault();
        }
    }

    public void refresh() {
        if (this.ctw == null) {
            return;
        }
        if (this.cty) {
            if (this.ctu) {
                this.ctw.setVisibility(0);
            }
            onResume();
            amk();
            aml();
            return;
        }
        onPause();
        this.ctw.setVisibility(4);
        amk();
    }

    private void amk() {
        if (this.ctg == null) {
            return;
        }
        this.ctg.getFullScreenWidgetLayer().removeView(this.ctx);
    }

    private void aml() {
        if (this.ctg == null) {
            return;
        }
        this.ctg.getFullScreenWidgetLayer().addView(this.ctx, new RelativeLayout.LayoutParams(-1, -1));
    }

    private void d(View view, boolean z) {
        if (view == null || this.mContext == null) {
            return;
        }
        if (view.animate() != null) {
            view.animate().cancel();
        }
        view.setVisibility(0);
        if (z) {
            view.animate().translationY(0.0f).setDuration(300L).start();
        } else {
            view.setTranslationY(0.0f);
        }
        this.ctC.run();
    }

    private void e(final View view, boolean z) {
        if (view == null || this.mContext == null) {
            return;
        }
        if (view.animate() != null) {
            view.animate().cancel();
        }
        if (z) {
            view.animate().translationY(bhk.gm(this.mContext)).setDuration(300L).withEndAction(new Runnable() { // from class: def.-$$Lambda$azi$nbbWMkopsvLNQiieZ1rnJ6WdZvM
                @Override // java.lang.Runnable
                public final void run() {
                    azi.this.br(view);
                }
            });
            return;
        }
        view.setVisibility(4);
        view.setTranslationY(bhk.gm(this.mContext));
        this.ctD.run();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void br(View view) {
        view.setVisibility(4);
        this.ctD.run();
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIp, XW = EventThread.MAIN_THREAD)
    public void dY(boolean z) {
        bjm.d(TAG, "hideServantView HIDE_SERVANT_VIEW animate=" + z + ", isNormalStatus=" + this.ctu);
        if (this.ctu && this.cty) {
            this.ctu = false;
            this.ctv = false;
            if (this.ctE != null) {
                bhp.G(this.ctE);
                this.ctE = null;
            }
            e(this.ctw, z);
        }
    }

    @com.mimikko.common.utils.eventbus.b(XV = atf.bIo, XW = EventThread.MAIN_THREAD)
    public void dZ(final boolean z) {
        bjm.d(TAG, "showServantView SHOW_SERVANT_VIEW animate=" + z + ", isNormalStatus=" + this.ctu);
        if (this.ctu || !this.cty) {
            return;
        }
        this.ctu = true;
        this.ctv = true;
        this.ctE = new Runnable() { // from class: def.-$$Lambda$azi$OfJsm34HVCKJ-CZQSUU-sHWw1bM
            @Override // java.lang.Runnable
            public final void run() {
                azi.this.ea(z);
            }
        };
        bhp.d(this.ctE, 500L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void ea(boolean z) {
        d(this.ctw, z);
        this.ctE = null;
        this.ctv = false;
    }
}
