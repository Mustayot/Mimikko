/* ============================================================================
 * 反混淆参考版  (deobfuscated reference - 只读参考，不参与构建 / NOT buildable)
 * ----------------------------------------------------------------------------
 * 原混淆名 : def.bkz
 * 原始类名 : ServantViewPresenter
 * 依据     : smali 的 .source 属性（ProGuard 保留了 SourceFile 属性）
 * 位置     : dex smali_classes3   ->   decoded/smali_classes3/def/bkz.smali
 * ----------------------------------------------------------------------------
 * 注意：类名是原厂真名，可信；**方法名与字段名无法还原**（仍是 auF / cWF 这类短名）。
 *       阅读请配合 01_文档/代码地图/ 下的链路说明与方法别名表。
 * ========================================================================= */
package def;

import android.content.Context;
import android.support.annotation.Nullable;
import android.util.Log;
import android.view.View;
import com.mimikko.live2d.view.Live2dView;
import com.mimikko.live2d.view.a;
import com.mimikko.mimikkoui.servant_service.IServantBindViewCallBack;

/* compiled from: ServantViewPresenter.java */
/* loaded from: classes3.dex */
public class ServantViewPresenter {
    private static final String TAG = "ServantViewPresenter";
    public static final int dhY = 1;
    public static final int dhZ = 0;
    private bkx dia;
    private Live2dView dib;
    private IServantBindViewCallBack dic;
    private boolean did = false;
    private boolean die = false;
    private a.InterfaceC0037a dif = new R.InterfaceC0037a() { // from class: def.bkz.1
        @Override // com.mimikko.live2d.view.a.InterfaceC0037a
        public void Zu() {
            if (com.mimikko.mimikkoui.servant_library.utils.c.fC(bkz.this.mContext)) {
                bkz.this.dia.aj(com.mimikko.mimikkoui.servant_library.utils.b.j(bkz.this.mContext, bep.cNu, ""), com.mimikko.mimikkoui.servant_library.utils.b.j(bkz.this.mContext, bep.cNw, ""));
                if (bkz.this.die) {
                    bkz.this.dia.onResume();
                    return;
                }
                return;
            }
            Log.e(bkz.TAG, "in connectSuccessful ;ServantUtils.getServant():" + com.mimikko.servant.utils.g.azo());
        }

        @Override // com.mimikko.live2d.view.a.InterfaceC0037a
        public void Zv() {
            Log.e(bkz.TAG, "in connectFailed");
        }
    };
    private Context mContext;

    public void setDefault() {
    }

    public bkz(Context context) {
        this.mContext = context;
    }

    public View a(@Nullable IServantBindViewCallBack iServantBindViewCallBack) {
        this.dic = iServantBindViewCallBack;
        return ayr();
    }

    public View ayr() {
        bgl.i(TAG, "in ServantUIService getOverlayView");
        ays();
        this.dia = new ServantManager(this.mContext);
        this.dib = this.dia.a(this.mContext, this.dif);
        return this.dib;
    }

    public void jI(int i) {
        if (this.dia != null) {
            this.dia.jI(i);
        }
    }

    public void onResume() {
        bjm.d(TAG, "in onResume servant ui");
        this.die = true;
        if (this.dia == null || this.dib == null) {
            return;
        }
        this.dia.b(this.dif);
    }

    public void onPause() {
        bjm.d(TAG, "in onPause servant ui");
        this.die = false;
        if (this.dia != null) {
            this.dia.onPause();
        }
    }

    public void atu() {
        ays();
    }

    public void ays() {
        if (this.dia != null) {
            this.dia.Zh();
        }
        this.dib = null;
        this.dia = null;
    }

    public void h(Boolean bool) {
        if (bool.booleanValue()) {
            if (this.did) {
                return;
            }
            this.did = true;
            if (this.dic != null) {
                this.dic.overlayTouchLock(1);
                return;
            }
            return;
        }
        this.did = false;
        if (this.dic != null) {
            this.dic.overlayTouchLock(0);
        }
    }
}
